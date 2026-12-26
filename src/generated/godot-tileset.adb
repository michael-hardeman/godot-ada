--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsMaterial;
with Godot.Runtime;
with Godot.TileMapPattern;
with Godot.TileSetSource;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.TileSet is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TileSet.TileSet do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TileSet'Class is
   begin
      return TileSet'Class (Runtime.Construct_Object ("TileSet", TileSet'Tag));
   end Create;

   Get_Next_Source_Id_Bind : Runtime.Method_Cache;

   function Get_Next_Source_Id (Self : Godot.TileSet.TileSet) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Next_Source_Id_Bind, "TileSet", "get_next_source_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Next_Source_Id;

   Add_Source_Bind : Runtime.Method_Cache;

   function Add_Source
     (Self                     : Godot.TileSet.TileSet;
      Source                   : Godot.TileSetSource.TileSetSource'Class;
      Atlas_Source_Id_Override : Integer := -1) return Integer is
      Source_Argument : aliased constant System.Address := Godot.Handle (Source);
      Atlas_Source_Id_Override_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Atlas_Source_Id_Override);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Source_Bind, "TileSet", "add_source", 1059186179, Runtime.Not_Null (Godot.Handle (Self)),
         [Source_Argument'Address, Atlas_Source_Id_Override_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Source;

   Remove_Source_Bind : Runtime.Method_Cache;

   procedure Remove_Source (Self : Godot.TileSet.TileSet; Source_Id : Integer) is
      Source_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_Id);
   begin
      Runtime.Call (Remove_Source_Bind, "TileSet", "remove_source", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_Id_Argument'Address], System.Null_Address);
   end Remove_Source;

   Set_Source_Id_Bind : Runtime.Method_Cache;

   procedure Set_Source_Id
     (Self          : Godot.TileSet.TileSet;
      Source_Id     : Integer;
      New_Source_Id : Integer) is
      Source_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_Id);
      New_Source_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Source_Id);
   begin
      Runtime.Call (Set_Source_Id_Bind, "TileSet", "set_source_id", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_Id_Argument'Address, New_Source_Id_Argument'Address],
         System.Null_Address);
   end Set_Source_Id;

   Get_Source_Count_Bind : Runtime.Method_Cache;

   function Get_Source_Count (Self : Godot.TileSet.TileSet) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Source_Count_Bind, "TileSet", "get_source_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Source_Count;

   Get_Source_Id_Bind : Runtime.Method_Cache;

   function Get_Source_Id (Self : Godot.TileSet.TileSet; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Source_Id_Bind, "TileSet", "get_source_id", 923996154, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Source_Id;

   Has_Source_Bind : Runtime.Method_Cache;

   function Has_Source (Self : Godot.TileSet.TileSet; Source_Id : Integer) return Boolean is
      Source_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Source_Bind, "TileSet", "has_source", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Source_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Source;

   Get_Source_Bind : Runtime.Method_Cache;

   function Get_Source
     (Self      : Godot.TileSet.TileSet;
      Source_Id : Integer) return Godot.TileSetSource.TileSetSource'Class is
      Source_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Source_Bind, "TileSet", "get_source", 1763540252, Runtime.Not_Null (Godot.Handle (Self)),
         [Source_Id_Argument'Address], Result'Address);
      return Godot.TileSetSource.TileSetSource'Class (Runtime.Wrap (Result, Godot.TileSetSource.TileSetSource'Tag,
         Owned => True));
   end Get_Source;

   Set_Tile_Shape_Bind : Runtime.Method_Cache;

   procedure Set_Tile_Shape (Self : Godot.TileSet.TileSet; Shape : Godot.TileSet.TileShape) is
      Shape_Argument : aliased constant Interfaces.Integer_64 := Godot.TileSet.TileShape'Enum_Rep (Shape);
   begin
      Runtime.Call (Set_Tile_Shape_Bind, "TileSet", "set_tile_shape", 2131427112,
         Runtime.Not_Null (Godot.Handle (Self)), [Shape_Argument'Address], System.Null_Address);
   end Set_Tile_Shape;

   Get_Tile_Shape_Bind : Runtime.Method_Cache;

   function Get_Tile_Shape (Self : Godot.TileSet.TileSet) return Godot.TileSet.TileShape is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tile_Shape_Bind, "TileSet", "get_tile_shape", 716918169,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TileSet.TileShape'Enum_Val (Result);
   end Get_Tile_Shape;

   Set_Tile_Layout_Bind : Runtime.Method_Cache;

   procedure Set_Tile_Layout (Self : Godot.TileSet.TileSet; Layout : Godot.TileSet.TileLayout) is
      Layout_Argument : aliased constant Interfaces.Integer_64 := Godot.TileSet.TileLayout'Enum_Rep (Layout);
   begin
      Runtime.Call (Set_Tile_Layout_Bind, "TileSet", "set_tile_layout", 1071216679,
         Runtime.Not_Null (Godot.Handle (Self)), [Layout_Argument'Address], System.Null_Address);
   end Set_Tile_Layout;

   Get_Tile_Layout_Bind : Runtime.Method_Cache;

   function Get_Tile_Layout (Self : Godot.TileSet.TileSet) return Godot.TileSet.TileLayout is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tile_Layout_Bind, "TileSet", "get_tile_layout", 194628839,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TileSet.TileLayout'Enum_Val (Result);
   end Get_Tile_Layout;

   Set_Tile_Offset_Axis_Bind : Runtime.Method_Cache;

   procedure Set_Tile_Offset_Axis (Self : Godot.TileSet.TileSet; Alignment : Godot.TileSet.TileOffsetAxis) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 := Godot.TileSet.TileOffsetAxis'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Tile_Offset_Axis_Bind, "TileSet", "set_tile_offset_axis", 3300198521,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address], System.Null_Address);
   end Set_Tile_Offset_Axis;

   Get_Tile_Offset_Axis_Bind : Runtime.Method_Cache;

   function Get_Tile_Offset_Axis (Self : Godot.TileSet.TileSet) return Godot.TileSet.TileOffsetAxis is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tile_Offset_Axis_Bind, "TileSet", "get_tile_offset_axis", 762494114,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TileSet.TileOffsetAxis'Enum_Val (Result);
   end Get_Tile_Offset_Axis;

   Set_Tile_Size_Bind : Runtime.Method_Cache;

   procedure Set_Tile_Size (Self : Godot.TileSet.TileSet; Size : Godot.Vector2i) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Set_Tile_Size_Bind, "TileSet", "set_tile_size", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Tile_Size;

   Get_Tile_Size_Bind : Runtime.Method_Cache;

   function Get_Tile_Size (Self : Godot.TileSet.TileSet) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Tile_Size_Bind, "TileSet", "get_tile_size", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Tile_Size;

   Set_Uv_Clipping_Bind : Runtime.Method_Cache;

   procedure Set_Uv_Clipping (Self : Godot.TileSet.TileSet; Uv_Clipping : Boolean) is
      Uv_Clipping_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Uv_Clipping);
   begin
      Runtime.Call (Set_Uv_Clipping_Bind, "TileSet", "set_uv_clipping", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Uv_Clipping_Argument'Address], System.Null_Address);
   end Set_Uv_Clipping;

   Is_Uv_Clipping_Bind : Runtime.Method_Cache;

   function Is_Uv_Clipping (Self : Godot.TileSet.TileSet) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Uv_Clipping_Bind, "TileSet", "is_uv_clipping", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Uv_Clipping;

   Get_Occlusion_Layers_Count_Bind : Runtime.Method_Cache;

   function Get_Occlusion_Layers_Count (Self : Godot.TileSet.TileSet) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Occlusion_Layers_Count_Bind, "TileSet", "get_occlusion_layers_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Occlusion_Layers_Count;

   Add_Occlusion_Layer_Bind : Runtime.Method_Cache;

   procedure Add_Occlusion_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1) is
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Add_Occlusion_Layer_Bind, "TileSet", "add_occlusion_layer", 1025054187,
         Runtime.Not_Null (Godot.Handle (Self)), [To_Position_Argument'Address], System.Null_Address);
   end Add_Occlusion_Layer;

   Move_Occlusion_Layer_Bind : Runtime.Method_Cache;

   procedure Move_Occlusion_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Move_Occlusion_Layer_Bind, "TileSet", "move_occlusion_layer", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, To_Position_Argument'Address],
         System.Null_Address);
   end Move_Occlusion_Layer;

   Remove_Occlusion_Layer_Bind : Runtime.Method_Cache;

   procedure Remove_Occlusion_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
   begin
      Runtime.Call (Remove_Occlusion_Layer_Bind, "TileSet", "remove_occlusion_layer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], System.Null_Address);
   end Remove_Occlusion_Layer;

   Set_Occlusion_Layer_Light_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Occlusion_Layer_Light_Mask
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Light_Mask  : Integer) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Light_Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Light_Mask);
   begin
      Runtime.Call (Set_Occlusion_Layer_Light_Mask_Bind, "TileSet", "set_occlusion_layer_light_mask", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, Light_Mask_Argument'Address],
         System.Null_Address);
   end Set_Occlusion_Layer_Light_Mask;

   Get_Occlusion_Layer_Light_Mask_Bind : Runtime.Method_Cache;

   function Get_Occlusion_Layer_Light_Mask (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Integer is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Occlusion_Layer_Light_Mask_Bind, "TileSet", "get_occlusion_layer_light_mask", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Occlusion_Layer_Light_Mask;

   Set_Occlusion_Layer_Sdf_Collision_Bind : Runtime.Method_Cache;

   procedure Set_Occlusion_Layer_Sdf_Collision
     (Self          : Godot.TileSet.TileSet;
      Layer_Index   : Integer;
      Sdf_Collision : Boolean) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Sdf_Collision_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Sdf_Collision);
   begin
      Runtime.Call (Set_Occlusion_Layer_Sdf_Collision_Bind, "TileSet", "set_occlusion_layer_sdf_collision", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, Sdf_Collision_Argument'Address],
         System.Null_Address);
   end Set_Occlusion_Layer_Sdf_Collision;

   Get_Occlusion_Layer_Sdf_Collision_Bind : Runtime.Method_Cache;

   function Get_Occlusion_Layer_Sdf_Collision (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Boolean is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Occlusion_Layer_Sdf_Collision_Bind, "TileSet", "get_occlusion_layer_sdf_collision",
         1116898809, Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Occlusion_Layer_Sdf_Collision;

   Get_Physics_Layers_Count_Bind : Runtime.Method_Cache;

   function Get_Physics_Layers_Count (Self : Godot.TileSet.TileSet) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physics_Layers_Count_Bind, "TileSet", "get_physics_layers_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Physics_Layers_Count;

   Add_Physics_Layer_Bind : Runtime.Method_Cache;

   procedure Add_Physics_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1) is
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Add_Physics_Layer_Bind, "TileSet", "add_physics_layer", 1025054187,
         Runtime.Not_Null (Godot.Handle (Self)), [To_Position_Argument'Address], System.Null_Address);
   end Add_Physics_Layer;

   Move_Physics_Layer_Bind : Runtime.Method_Cache;

   procedure Move_Physics_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Move_Physics_Layer_Bind, "TileSet", "move_physics_layer", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, To_Position_Argument'Address],
         System.Null_Address);
   end Move_Physics_Layer;

   Remove_Physics_Layer_Bind : Runtime.Method_Cache;

   procedure Remove_Physics_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
   begin
      Runtime.Call (Remove_Physics_Layer_Bind, "TileSet", "remove_physics_layer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], System.Null_Address);
   end Remove_Physics_Layer;

   Set_Physics_Layer_Collision_Layer_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Layer_Collision_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layer       : Interfaces.Unsigned_32) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Set_Physics_Layer_Collision_Layer_Bind, "TileSet", "set_physics_layer_collision_layer",
         3937882851, Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, Layer_Argument'Address],
         System.Null_Address);
   end Set_Physics_Layer_Collision_Layer;

   Get_Physics_Layer_Collision_Layer_Bind : Runtime.Method_Cache;

   function Get_Physics_Layer_Collision_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Interfaces.Unsigned_32 is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physics_Layer_Collision_Layer_Bind, "TileSet", "get_physics_layer_collision_layer", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Physics_Layer_Collision_Layer;

   Set_Physics_Layer_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Layer_Collision_Mask
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Mask        : Interfaces.Unsigned_32) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Set_Physics_Layer_Collision_Mask_Bind, "TileSet", "set_physics_layer_collision_mask", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, Mask_Argument'Address],
         System.Null_Address);
   end Set_Physics_Layer_Collision_Mask;

   Get_Physics_Layer_Collision_Mask_Bind : Runtime.Method_Cache;

   function Get_Physics_Layer_Collision_Mask
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Interfaces.Unsigned_32 is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physics_Layer_Collision_Mask_Bind, "TileSet", "get_physics_layer_collision_mask", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Physics_Layer_Collision_Mask;

   Set_Physics_Layer_Collision_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Layer_Collision_Priority
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Priority    : Float) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Priority_Argument : aliased constant Long_Float := Long_Float (Priority);
   begin
      Runtime.Call (Set_Physics_Layer_Collision_Priority_Bind, "TileSet", "set_physics_layer_collision_priority",
         1602489585, Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address,
         Priority_Argument'Address], System.Null_Address);
   end Set_Physics_Layer_Collision_Priority;

   Get_Physics_Layer_Collision_Priority_Bind : Runtime.Method_Cache;

   function Get_Physics_Layer_Collision_Priority (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Float is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Physics_Layer_Collision_Priority_Bind, "TileSet", "get_physics_layer_collision_priority",
         2339986948, Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Physics_Layer_Collision_Priority;

   Set_Physics_Layer_Physics_Material_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Layer_Physics_Material
     (Self             : Godot.TileSet.TileSet;
      Layer_Index      : Integer;
      Physics_Material : Godot.PhysicsMaterial.PhysicsMaterial'Class) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Physics_Material_Argument : aliased constant System.Address := Godot.Handle (Physics_Material);
   begin
      Runtime.Call (Set_Physics_Layer_Physics_Material_Bind, "TileSet", "set_physics_layer_physics_material",
         1018687357, Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address,
         Physics_Material_Argument'Address], System.Null_Address);
   end Set_Physics_Layer_Physics_Material;

   Get_Physics_Layer_Physics_Material_Bind : Runtime.Method_Cache;

   function Get_Physics_Layer_Physics_Material
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Godot.PhysicsMaterial.PhysicsMaterial'Class is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Physics_Layer_Physics_Material_Bind, "TileSet", "get_physics_layer_physics_material",
         788318639, Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], Result'Address);
      return Godot.PhysicsMaterial.PhysicsMaterial'Class (Runtime.Wrap (Result,
         Godot.PhysicsMaterial.PhysicsMaterial'Tag, Owned => True));
   end Get_Physics_Layer_Physics_Material;

   Get_Terrain_Sets_Count_Bind : Runtime.Method_Cache;

   function Get_Terrain_Sets_Count (Self : Godot.TileSet.TileSet) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Terrain_Sets_Count_Bind, "TileSet", "get_terrain_sets_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Terrain_Sets_Count;

   Add_Terrain_Set_Bind : Runtime.Method_Cache;

   procedure Add_Terrain_Set (Self : Godot.TileSet.TileSet; To_Position : Integer := -1) is
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Add_Terrain_Set_Bind, "TileSet", "add_terrain_set", 1025054187,
         Runtime.Not_Null (Godot.Handle (Self)), [To_Position_Argument'Address], System.Null_Address);
   end Add_Terrain_Set;

   Move_Terrain_Set_Bind : Runtime.Method_Cache;

   procedure Move_Terrain_Set
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer;
      To_Position : Integer) is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Move_Terrain_Set_Bind, "TileSet", "move_terrain_set", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Terrain_Set_Argument'Address, To_Position_Argument'Address],
         System.Null_Address);
   end Move_Terrain_Set;

   Remove_Terrain_Set_Bind : Runtime.Method_Cache;

   procedure Remove_Terrain_Set (Self : Godot.TileSet.TileSet; Terrain_Set : Integer) is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
   begin
      Runtime.Call (Remove_Terrain_Set_Bind, "TileSet", "remove_terrain_set", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Terrain_Set_Argument'Address], System.Null_Address);
   end Remove_Terrain_Set;

   Set_Terrain_Set_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Terrain_Set_Mode
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer;
      Mode        : Godot.TileSet.TerrainMode) is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.TileSet.TerrainMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Terrain_Set_Mode_Bind, "TileSet", "set_terrain_set_mode", 3943003916,
         Runtime.Not_Null (Godot.Handle (Self)), [Terrain_Set_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Set_Terrain_Set_Mode;

   Get_Terrain_Set_Mode_Bind : Runtime.Method_Cache;

   function Get_Terrain_Set_Mode
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer) return Godot.TileSet.TerrainMode is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Terrain_Set_Mode_Bind, "TileSet", "get_terrain_set_mode", 2084469411,
         Runtime.Not_Null (Godot.Handle (Self)), [Terrain_Set_Argument'Address], Result'Address);
      return Godot.TileSet.TerrainMode'Enum_Val (Result);
   end Get_Terrain_Set_Mode;

   Get_Terrains_Count_Bind : Runtime.Method_Cache;

   function Get_Terrains_Count (Self : Godot.TileSet.TileSet; Terrain_Set : Integer) return Integer is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Terrains_Count_Bind, "TileSet", "get_terrains_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Terrain_Set_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Terrains_Count;

   Add_Terrain_Bind : Runtime.Method_Cache;

   procedure Add_Terrain
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer;
      To_Position : Integer := -1) is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Add_Terrain_Bind, "TileSet", "add_terrain", 1230568737, Runtime.Not_Null (Godot.Handle (Self)),
         [Terrain_Set_Argument'Address, To_Position_Argument'Address], System.Null_Address);
   end Add_Terrain;

   Move_Terrain_Bind : Runtime.Method_Cache;

   procedure Move_Terrain
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer;
      To_Position   : Integer) is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      Terrain_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Index);
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Move_Terrain_Bind, "TileSet", "move_terrain", 1649997291, Runtime.Not_Null (Godot.Handle (Self)),
         [Terrain_Set_Argument'Address, Terrain_Index_Argument'Address, To_Position_Argument'Address],
         System.Null_Address);
   end Move_Terrain;

   Remove_Terrain_Bind : Runtime.Method_Cache;

   procedure Remove_Terrain
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer) is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      Terrain_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Index);
   begin
      Runtime.Call (Remove_Terrain_Bind, "TileSet", "remove_terrain", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Terrain_Set_Argument'Address, Terrain_Index_Argument'Address],
         System.Null_Address);
   end Remove_Terrain;

   Clear_Terrains_Bind : Runtime.Method_Cache;

   procedure Clear_Terrains (Self : Godot.TileSet.TileSet; Terrain_Set : Integer) is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
   begin
      Runtime.Call (Clear_Terrains_Bind, "TileSet", "clear_terrains", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Terrain_Set_Argument'Address], System.Null_Address);
   end Clear_Terrains;

   Set_Terrain_Name_Bind : Runtime.Method_Cache;

   procedure Set_Terrain_Name
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer;
      Name          : Godot.GString) is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      Terrain_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Index);
   begin
      Runtime.Call (Set_Terrain_Name_Bind, "TileSet", "set_terrain_name", 2285447957,
         Runtime.Not_Null (Godot.Handle (Self)), [Terrain_Set_Argument'Address, Terrain_Index_Argument'Address,
         Name.Value.Native'Address], System.Null_Address);
   end Set_Terrain_Name;

   Get_Terrain_Name_Bind : Runtime.Method_Cache;

   function Get_Terrain_Name
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer) return Godot.GString is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      Terrain_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Terrain_Name_Bind, "TileSet", "get_terrain_name", 1391810591,
         Runtime.Not_Null (Godot.Handle (Self)), [Terrain_Set_Argument'Address, Terrain_Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Terrain_Name;

   Set_Terrain_Color_Bind : Runtime.Method_Cache;

   procedure Set_Terrain_Color
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer;
      Color_Value   : Godot.Color) is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      Terrain_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Index);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Terrain_Color_Bind, "TileSet", "set_terrain_color", 3733378741,
         Runtime.Not_Null (Godot.Handle (Self)), [Terrain_Set_Argument'Address, Terrain_Index_Argument'Address,
         Color_Value_Argument'Address], System.Null_Address);
   end Set_Terrain_Color;

   Get_Terrain_Color_Bind : Runtime.Method_Cache;

   function Get_Terrain_Color
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer) return Godot.Color is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      Terrain_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Index);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Terrain_Color_Bind, "TileSet", "get_terrain_color", 2165839948,
         Runtime.Not_Null (Godot.Handle (Self)), [Terrain_Set_Argument'Address, Terrain_Index_Argument'Address],
         Result'Address);
      return Result;
   end Get_Terrain_Color;

   Get_Navigation_Layers_Count_Bind : Runtime.Method_Cache;

   function Get_Navigation_Layers_Count (Self : Godot.TileSet.TileSet) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Navigation_Layers_Count_Bind, "TileSet", "get_navigation_layers_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Navigation_Layers_Count;

   Add_Navigation_Layer_Bind : Runtime.Method_Cache;

   procedure Add_Navigation_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1) is
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Add_Navigation_Layer_Bind, "TileSet", "add_navigation_layer", 1025054187,
         Runtime.Not_Null (Godot.Handle (Self)), [To_Position_Argument'Address], System.Null_Address);
   end Add_Navigation_Layer;

   Move_Navigation_Layer_Bind : Runtime.Method_Cache;

   procedure Move_Navigation_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Move_Navigation_Layer_Bind, "TileSet", "move_navigation_layer", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, To_Position_Argument'Address],
         System.Null_Address);
   end Move_Navigation_Layer;

   Remove_Navigation_Layer_Bind : Runtime.Method_Cache;

   procedure Remove_Navigation_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
   begin
      Runtime.Call (Remove_Navigation_Layer_Bind, "TileSet", "remove_navigation_layer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], System.Null_Address);
   end Remove_Navigation_Layer;

   Set_Navigation_Layer_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Navigation_Layer_Layers
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layers      : Interfaces.Unsigned_32) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
   begin
      Runtime.Call (Set_Navigation_Layer_Layers_Bind, "TileSet", "set_navigation_layer_layers", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, Layers_Argument'Address],
         System.Null_Address);
   end Set_Navigation_Layer_Layers;

   Get_Navigation_Layer_Layers_Bind : Runtime.Method_Cache;

   function Get_Navigation_Layer_Layers
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Interfaces.Unsigned_32 is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Navigation_Layer_Layers_Bind, "TileSet", "get_navigation_layer_layers", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Navigation_Layer_Layers;

   Set_Navigation_Layer_Layer_Value_Bind : Runtime.Method_Cache;

   procedure Set_Navigation_Layer_Layer_Value
     (Self         : Godot.TileSet.TileSet;
      Layer_Index  : Integer;
      Layer_Number : Integer;
      Value        : Boolean) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Navigation_Layer_Layer_Value_Bind, "TileSet", "set_navigation_layer_layer_value", 1383440665,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, Layer_Number_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Set_Navigation_Layer_Layer_Value;

   Get_Navigation_Layer_Layer_Value_Bind : Runtime.Method_Cache;

   function Get_Navigation_Layer_Layer_Value
     (Self         : Godot.TileSet.TileSet;
      Layer_Index  : Integer;
      Layer_Number : Integer) return Boolean is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Navigation_Layer_Layer_Value_Bind, "TileSet", "get_navigation_layer_layer_value", 2522259332,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, Layer_Number_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Get_Navigation_Layer_Layer_Value;

   Get_Custom_Data_Layers_Count_Bind : Runtime.Method_Cache;

   function Get_Custom_Data_Layers_Count (Self : Godot.TileSet.TileSet) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Custom_Data_Layers_Count_Bind, "TileSet", "get_custom_data_layers_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Custom_Data_Layers_Count;

   Add_Custom_Data_Layer_Bind : Runtime.Method_Cache;

   procedure Add_Custom_Data_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1) is
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Add_Custom_Data_Layer_Bind, "TileSet", "add_custom_data_layer", 1025054187,
         Runtime.Not_Null (Godot.Handle (Self)), [To_Position_Argument'Address], System.Null_Address);
   end Add_Custom_Data_Layer;

   Move_Custom_Data_Layer_Bind : Runtime.Method_Cache;

   procedure Move_Custom_Data_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Move_Custom_Data_Layer_Bind, "TileSet", "move_custom_data_layer", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, To_Position_Argument'Address],
         System.Null_Address);
   end Move_Custom_Data_Layer;

   Remove_Custom_Data_Layer_Bind : Runtime.Method_Cache;

   procedure Remove_Custom_Data_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
   begin
      Runtime.Call (Remove_Custom_Data_Layer_Bind, "TileSet", "remove_custom_data_layer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], System.Null_Address);
   end Remove_Custom_Data_Layer;

   Get_Custom_Data_Layer_By_Name_Bind : Runtime.Method_Cache;

   function Get_Custom_Data_Layer_By_Name (Self : Godot.TileSet.TileSet; Layer_Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Custom_Data_Layer_By_Name_Bind, "TileSet", "get_custom_data_layer_by_name", 1321353865,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_Custom_Data_Layer_By_Name;

   Set_Custom_Data_Layer_Name_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Data_Layer_Name
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layer_Name  : Godot.GString) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
   begin
      Runtime.Call (Set_Custom_Data_Layer_Name_Bind, "TileSet", "set_custom_data_layer_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, Layer_Name.Value.Native'Address],
         System.Null_Address);
   end Set_Custom_Data_Layer_Name;

   Has_Custom_Data_Layer_By_Name_Bind : Runtime.Method_Cache;

   function Has_Custom_Data_Layer_By_Name (Self : Godot.TileSet.TileSet; Layer_Name : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Custom_Data_Layer_By_Name_Bind, "TileSet", "has_custom_data_layer_by_name", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Custom_Data_Layer_By_Name;

   Get_Custom_Data_Layer_Name_Bind : Runtime.Method_Cache;

   function Get_Custom_Data_Layer_Name (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Godot.GString is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Custom_Data_Layer_Name_Bind, "TileSet", "get_custom_data_layer_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Custom_Data_Layer_Name;

   Set_Custom_Data_Layer_Type_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Data_Layer_Type
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layer_Type  : Godot.Variant_Type) is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Layer_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Variant_Type'Enum_Rep (Layer_Type);
   begin
      Runtime.Call (Set_Custom_Data_Layer_Type_Bind, "TileSet", "set_custom_data_layer_type", 3492912874,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address, Layer_Type_Argument'Address],
         System.Null_Address);
   end Set_Custom_Data_Layer_Type;

   Get_Custom_Data_Layer_Type_Bind : Runtime.Method_Cache;

   function Get_Custom_Data_Layer_Type
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Godot.Variant_Type is
      Layer_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Custom_Data_Layer_Type_Bind, "TileSet", "get_custom_data_layer_type", 2990820875,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Index_Argument'Address], Result'Address);
      return Godot.Variant_Type'Enum_Val (Result);
   end Get_Custom_Data_Layer_Type;

   Set_Source_Level_Tile_Proxy_Bind : Runtime.Method_Cache;

   procedure Set_Source_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Source_To   : Integer) is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
      Source_To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_To);
   begin
      Runtime.Call (Set_Source_Level_Tile_Proxy_Bind, "TileSet", "set_source_level_tile_proxy", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address, Source_To_Argument'Address],
         System.Null_Address);
   end Set_Source_Level_Tile_Proxy;

   Get_Source_Level_Tile_Proxy_Bind : Runtime.Method_Cache;

   function Get_Source_Level_Tile_Proxy (Self : Godot.TileSet.TileSet; Source_From : Integer) return Integer is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Source_Level_Tile_Proxy_Bind, "TileSet", "get_source_level_tile_proxy", 3744713108,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Source_Level_Tile_Proxy;

   Has_Source_Level_Tile_Proxy_Bind : Runtime.Method_Cache;

   function Has_Source_Level_Tile_Proxy (Self : Godot.TileSet.TileSet; Source_From : Integer) return Boolean is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Source_Level_Tile_Proxy_Bind, "TileSet", "has_source_level_tile_proxy", 3067735520,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Source_Level_Tile_Proxy;

   Remove_Source_Level_Tile_Proxy_Bind : Runtime.Method_Cache;

   procedure Remove_Source_Level_Tile_Proxy (Self : Godot.TileSet.TileSet; Source_From : Integer) is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
   begin
      Runtime.Call (Remove_Source_Level_Tile_Proxy_Bind, "TileSet", "remove_source_level_tile_proxy", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address], System.Null_Address);
   end Remove_Source_Level_Tile_Proxy;

   Set_Coords_Level_Tile_Proxy_Bind : Runtime.Method_Cache;

   procedure Set_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i;
      Source_To   : Integer;
      Coords_To   : Godot.Vector2i) is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
      Coords_From_Argument : aliased constant Godot.Vector2i := Coords_From;
      Source_To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_To);
      Coords_To_Argument : aliased constant Godot.Vector2i := Coords_To;
   begin
      Runtime.Call (Set_Coords_Level_Tile_Proxy_Bind, "TileSet", "set_coords_level_tile_proxy", 1769939278,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address, Coords_From_Argument'Address,
         Source_To_Argument'Address, Coords_To_Argument'Address], System.Null_Address);
   end Set_Coords_Level_Tile_Proxy;

   Get_Coords_Level_Tile_Proxy_Bind : Runtime.Method_Cache;

   function Get_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i) return Godot.GArray is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
      Coords_From_Argument : aliased constant Godot.Vector2i := Coords_From;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Coords_Level_Tile_Proxy_Bind, "TileSet", "get_coords_level_tile_proxy", 2856536371,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address, Coords_From_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Coords_Level_Tile_Proxy;

   Has_Coords_Level_Tile_Proxy_Bind : Runtime.Method_Cache;

   function Has_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i) return Boolean is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
      Coords_From_Argument : aliased constant Godot.Vector2i := Coords_From;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Coords_Level_Tile_Proxy_Bind, "TileSet", "has_coords_level_tile_proxy", 3957903770,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address, Coords_From_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Has_Coords_Level_Tile_Proxy;

   Remove_Coords_Level_Tile_Proxy_Bind : Runtime.Method_Cache;

   procedure Remove_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i) is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
      Coords_From_Argument : aliased constant Godot.Vector2i := Coords_From;
   begin
      Runtime.Call (Remove_Coords_Level_Tile_Proxy_Bind, "TileSet", "remove_coords_level_tile_proxy", 2311374912,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address, Coords_From_Argument'Address],
         System.Null_Address);
   end Remove_Coords_Level_Tile_Proxy;

   Set_Alternative_Level_Tile_Proxy_Bind : Runtime.Method_Cache;

   procedure Set_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer;
      Source_To        : Integer;
      Coords_To        : Godot.Vector2i;
      Alternative_To   : Integer) is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
      Coords_From_Argument : aliased constant Godot.Vector2i := Coords_From;
      Alternative_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alternative_From);
      Source_To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_To);
      Coords_To_Argument : aliased constant Godot.Vector2i := Coords_To;
      Alternative_To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alternative_To);
   begin
      Runtime.Call (Set_Alternative_Level_Tile_Proxy_Bind, "TileSet", "set_alternative_level_tile_proxy", 3862385460,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address, Coords_From_Argument'Address,
         Alternative_From_Argument'Address, Source_To_Argument'Address, Coords_To_Argument'Address,
         Alternative_To_Argument'Address], System.Null_Address);
   end Set_Alternative_Level_Tile_Proxy;

   Get_Alternative_Level_Tile_Proxy_Bind : Runtime.Method_Cache;

   function Get_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) return Godot.GArray is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
      Coords_From_Argument : aliased constant Godot.Vector2i := Coords_From;
      Alternative_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alternative_From);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Alternative_Level_Tile_Proxy_Bind, "TileSet", "get_alternative_level_tile_proxy", 2303761075,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address, Coords_From_Argument'Address,
         Alternative_From_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Alternative_Level_Tile_Proxy;

   Has_Alternative_Level_Tile_Proxy_Bind : Runtime.Method_Cache;

   function Has_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) return Boolean is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
      Coords_From_Argument : aliased constant Godot.Vector2i := Coords_From;
      Alternative_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alternative_From);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Alternative_Level_Tile_Proxy_Bind, "TileSet", "has_alternative_level_tile_proxy", 180086755,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address, Coords_From_Argument'Address,
         Alternative_From_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Alternative_Level_Tile_Proxy;

   Remove_Alternative_Level_Tile_Proxy_Bind : Runtime.Method_Cache;

   procedure Remove_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
      Coords_From_Argument : aliased constant Godot.Vector2i := Coords_From;
      Alternative_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alternative_From);
   begin
      Runtime.Call (Remove_Alternative_Level_Tile_Proxy_Bind, "TileSet", "remove_alternative_level_tile_proxy",
         2328951467, Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address,
         Coords_From_Argument'Address, Alternative_From_Argument'Address], System.Null_Address);
   end Remove_Alternative_Level_Tile_Proxy;

   Map_Tile_Proxy_Bind : Runtime.Method_Cache;

   function Map_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) return Godot.GArray is
      Source_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_From);
      Coords_From_Argument : aliased constant Godot.Vector2i := Coords_From;
      Alternative_From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alternative_From);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Map_Tile_Proxy_Bind, "TileSet", "map_tile_proxy", 4267935328,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_From_Argument'Address, Coords_From_Argument'Address,
         Alternative_From_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Map_Tile_Proxy;

   Cleanup_Invalid_Tile_Proxies_Bind : Runtime.Method_Cache;

   procedure Cleanup_Invalid_Tile_Proxies (Self : Godot.TileSet.TileSet) is
   begin
      Runtime.Call (Cleanup_Invalid_Tile_Proxies_Bind, "TileSet", "cleanup_invalid_tile_proxies", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Cleanup_Invalid_Tile_Proxies;

   Clear_Tile_Proxies_Bind : Runtime.Method_Cache;

   procedure Clear_Tile_Proxies (Self : Godot.TileSet.TileSet) is
   begin
      Runtime.Call (Clear_Tile_Proxies_Bind, "TileSet", "clear_tile_proxies", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Tile_Proxies;

   Add_Pattern_Bind : Runtime.Method_Cache;

   function Add_Pattern
     (Self    : Godot.TileSet.TileSet;
      Pattern : Godot.TileMapPattern.TileMapPattern'Class;
      Index   : Integer := -1) return Integer is
      Pattern_Argument : aliased constant System.Address := Godot.Handle (Pattern);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Pattern_Bind, "TileSet", "add_pattern", 763712015, Runtime.Not_Null (Godot.Handle (Self)),
         [Pattern_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Pattern;

   Get_Pattern_Bind : Runtime.Method_Cache;

   function Get_Pattern
     (Self  : Godot.TileSet.TileSet;
      Index : Integer := -1) return Godot.TileMapPattern.TileMapPattern'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Pattern_Bind, "TileSet", "get_pattern", 4207737510, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], Result'Address);
      return Godot.TileMapPattern.TileMapPattern'Class (Runtime.Wrap (Result, Godot.TileMapPattern.TileMapPattern'Tag,
         Owned => True));
   end Get_Pattern;

   Remove_Pattern_Bind : Runtime.Method_Cache;

   procedure Remove_Pattern (Self : Godot.TileSet.TileSet; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Remove_Pattern_Bind, "TileSet", "remove_pattern", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Remove_Pattern;

   Get_Patterns_Count_Bind : Runtime.Method_Cache;

   function Get_Patterns_Count (Self : Godot.TileSet.TileSet) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Patterns_Count_Bind, "TileSet", "get_patterns_count", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Patterns_Count;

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
         Class := Registry.New_Class (Name, "TileSet", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("TileSet", Godot.TileSet.TileSet'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.TileSet;
