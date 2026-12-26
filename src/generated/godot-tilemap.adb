--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.TileData;
with Godot.TileMapPattern;
with Godot.TileSet;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Node;
with Godot.Virtuals.TileMap;

package body Godot.TileMap is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TileMap.TileMap do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TileMap'Class is
   begin
      return TileMap'Class (Runtime.Construct_Object ("TileMap", TileMap'Tag));
   end Create;

   Set_Navigation_Map_Bind : Runtime.Method_Cache;

   procedure Set_Navigation_Map
     (Self  : Godot.TileMap.TileMap;
      Layer : Integer;
      Map   : Godot.RID) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Map_Argument : aliased constant Godot.RID := Map;
   begin
      Runtime.Call (Set_Navigation_Map_Bind, "TileMap", "set_navigation_map", 4040184819,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Map_Argument'Address], System.Null_Address);
   end Set_Navigation_Map;

   Get_Navigation_Map_Bind : Runtime.Method_Cache;

   function Get_Navigation_Map (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.RID is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Navigation_Map_Bind, "TileMap", "get_navigation_map", 495598643,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], Result'Address);
      return Result;
   end Get_Navigation_Map;

   Force_Update_Bind : Runtime.Method_Cache;

   procedure Force_Update (Self : Godot.TileMap.TileMap; Layer : Integer := -1) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Force_Update_Bind, "TileMap", "force_update", 1025054187, Runtime.Not_Null (Godot.Handle (Self)),
         [Layer_Argument'Address], System.Null_Address);
   end Force_Update;

   Set_Tileset_Bind : Runtime.Method_Cache;

   procedure Set_Tileset (Self : Godot.TileMap.TileMap; Tileset_Value : Godot.TileSet.TileSet'Class) is
      Tileset_Value_Argument : aliased constant System.Address := Godot.Handle (Tileset_Value);
   begin
      Runtime.Call (Set_Tileset_Bind, "TileMap", "set_tileset", 774531446, Runtime.Not_Null (Godot.Handle (Self)),
         [Tileset_Value_Argument'Address], System.Null_Address);
   end Set_Tileset;

   Get_Tileset_Bind : Runtime.Method_Cache;

   function Get_Tileset (Self : Godot.TileMap.TileMap) return Godot.TileSet.TileSet'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Tileset_Bind, "TileMap", "get_tileset", 2678226422, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TileSet.TileSet'Class (Runtime.Wrap (Result, Godot.TileSet.TileSet'Tag, Owned => True));
   end Get_Tileset;

   Set_Rendering_Quadrant_Size_Bind : Runtime.Method_Cache;

   procedure Set_Rendering_Quadrant_Size (Self : Godot.TileMap.TileMap; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Rendering_Quadrant_Size_Bind, "TileMap", "set_rendering_quadrant_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Rendering_Quadrant_Size;

   Get_Rendering_Quadrant_Size_Bind : Runtime.Method_Cache;

   function Get_Rendering_Quadrant_Size (Self : Godot.TileMap.TileMap) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Rendering_Quadrant_Size_Bind, "TileMap", "get_rendering_quadrant_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Rendering_Quadrant_Size;

   Get_Layers_Count_Bind : Runtime.Method_Cache;

   function Get_Layers_Count (Self : Godot.TileMap.TileMap) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Layers_Count_Bind, "TileMap", "get_layers_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Layers_Count;

   Add_Layer_Bind : Runtime.Method_Cache;

   procedure Add_Layer (Self : Godot.TileMap.TileMap; To_Position : Integer) is
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Add_Layer_Bind, "TileMap", "add_layer", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [To_Position_Argument'Address], System.Null_Address);
   end Add_Layer;

   Move_Layer_Bind : Runtime.Method_Cache;

   procedure Move_Layer
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      To_Position : Integer) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Move_Layer_Bind, "TileMap", "move_layer", 3937882851, Runtime.Not_Null (Godot.Handle (Self)),
         [Layer_Argument'Address, To_Position_Argument'Address], System.Null_Address);
   end Move_Layer;

   Remove_Layer_Bind : Runtime.Method_Cache;

   procedure Remove_Layer (Self : Godot.TileMap.TileMap; Layer : Integer) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Remove_Layer_Bind, "TileMap", "remove_layer", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Layer_Argument'Address], System.Null_Address);
   end Remove_Layer;

   Set_Layer_Name_Bind : Runtime.Method_Cache;

   procedure Set_Layer_Name
     (Self  : Godot.TileMap.TileMap;
      Layer : Integer;
      Name  : Godot.GString) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Set_Layer_Name_Bind, "TileMap", "set_layer_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Set_Layer_Name;

   Get_Layer_Name_Bind : Runtime.Method_Cache;

   function Get_Layer_Name (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.GString is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Layer_Name_Bind, "TileMap", "get_layer_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Layer_Name;

   Set_Layer_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Layer_Enabled
     (Self    : Godot.TileMap.TileMap;
      Layer   : Integer;
      Enabled : Boolean) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Layer_Enabled_Bind, "TileMap", "set_layer_enabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Layer_Enabled;

   Is_Layer_Enabled_Bind : Runtime.Method_Cache;

   function Is_Layer_Enabled (Self : Godot.TileMap.TileMap; Layer : Integer) return Boolean is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Layer_Enabled_Bind, "TileMap", "is_layer_enabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Layer_Enabled;

   Set_Layer_Modulate_Bind : Runtime.Method_Cache;

   procedure Set_Layer_Modulate
     (Self     : Godot.TileMap.TileMap;
      Layer    : Integer;
      Modulate : Godot.Color) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Set_Layer_Modulate_Bind, "TileMap", "set_layer_modulate", 2878471219,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Modulate_Argument'Address],
         System.Null_Address);
   end Set_Layer_Modulate;

   Get_Layer_Modulate_Bind : Runtime.Method_Cache;

   function Get_Layer_Modulate (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.Color is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Layer_Modulate_Bind, "TileMap", "get_layer_modulate", 3457211756,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], Result'Address);
      return Result;
   end Get_Layer_Modulate;

   Set_Layer_Y_Sort_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Layer_Y_Sort_Enabled
     (Self           : Godot.TileMap.TileMap;
      Layer          : Integer;
      Y_Sort_Enabled : Boolean) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Y_Sort_Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Y_Sort_Enabled);
   begin
      Runtime.Call (Set_Layer_Y_Sort_Enabled_Bind, "TileMap", "set_layer_y_sort_enabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Y_Sort_Enabled_Argument'Address],
         System.Null_Address);
   end Set_Layer_Y_Sort_Enabled;

   Is_Layer_Y_Sort_Enabled_Bind : Runtime.Method_Cache;

   function Is_Layer_Y_Sort_Enabled (Self : Godot.TileMap.TileMap; Layer : Integer) return Boolean is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Layer_Y_Sort_Enabled_Bind, "TileMap", "is_layer_y_sort_enabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Layer_Y_Sort_Enabled;

   Set_Layer_Y_Sort_Origin_Bind : Runtime.Method_Cache;

   procedure Set_Layer_Y_Sort_Origin
     (Self          : Godot.TileMap.TileMap;
      Layer         : Integer;
      Y_Sort_Origin : Integer) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Y_Sort_Origin_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Y_Sort_Origin);
   begin
      Runtime.Call (Set_Layer_Y_Sort_Origin_Bind, "TileMap", "set_layer_y_sort_origin", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Y_Sort_Origin_Argument'Address],
         System.Null_Address);
   end Set_Layer_Y_Sort_Origin;

   Get_Layer_Y_Sort_Origin_Bind : Runtime.Method_Cache;

   function Get_Layer_Y_Sort_Origin (Self : Godot.TileMap.TileMap; Layer : Integer) return Integer is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Layer_Y_Sort_Origin_Bind, "TileMap", "get_layer_y_sort_origin", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Layer_Y_Sort_Origin;

   Set_Layer_Z_Index_Bind : Runtime.Method_Cache;

   procedure Set_Layer_Z_Index
     (Self    : Godot.TileMap.TileMap;
      Layer   : Integer;
      Z_Index : Integer) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Z_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Z_Index);
   begin
      Runtime.Call (Set_Layer_Z_Index_Bind, "TileMap", "set_layer_z_index", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Z_Index_Argument'Address],
         System.Null_Address);
   end Set_Layer_Z_Index;

   Get_Layer_Z_Index_Bind : Runtime.Method_Cache;

   function Get_Layer_Z_Index (Self : Godot.TileMap.TileMap; Layer : Integer) return Integer is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Layer_Z_Index_Bind, "TileMap", "get_layer_z_index", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Layer_Z_Index;

   Set_Layer_Navigation_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Layer_Navigation_Enabled
     (Self    : Godot.TileMap.TileMap;
      Layer   : Integer;
      Enabled : Boolean) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Layer_Navigation_Enabled_Bind, "TileMap", "set_layer_navigation_enabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Layer_Navigation_Enabled;

   Is_Layer_Navigation_Enabled_Bind : Runtime.Method_Cache;

   function Is_Layer_Navigation_Enabled (Self : Godot.TileMap.TileMap; Layer : Integer) return Boolean is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Layer_Navigation_Enabled_Bind, "TileMap", "is_layer_navigation_enabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Layer_Navigation_Enabled;

   Set_Layer_Navigation_Map_Bind : Runtime.Method_Cache;

   procedure Set_Layer_Navigation_Map
     (Self  : Godot.TileMap.TileMap;
      Layer : Integer;
      Map   : Godot.RID) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Map_Argument : aliased constant Godot.RID := Map;
   begin
      Runtime.Call (Set_Layer_Navigation_Map_Bind, "TileMap", "set_layer_navigation_map", 4040184819,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Map_Argument'Address], System.Null_Address);
   end Set_Layer_Navigation_Map;

   Get_Layer_Navigation_Map_Bind : Runtime.Method_Cache;

   function Get_Layer_Navigation_Map (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.RID is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Layer_Navigation_Map_Bind, "TileMap", "get_layer_navigation_map", 495598643,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], Result'Address);
      return Result;
   end Get_Layer_Navigation_Map;

   Set_Collision_Animatable_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Animatable (Self : Godot.TileMap.TileMap; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Collision_Animatable_Bind, "TileMap", "set_collision_animatable", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Collision_Animatable;

   Is_Collision_Animatable_Bind : Runtime.Method_Cache;

   function Is_Collision_Animatable (Self : Godot.TileMap.TileMap) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Collision_Animatable_Bind, "TileMap", "is_collision_animatable", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Collision_Animatable;

   Set_Collision_Visibility_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Visibility_Mode
     (Self                      : Godot.TileMap.TileMap;
      Collision_Visibility_Mode : Godot.TileMap.VisibilityMode) is
      Collision_Visibility_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TileMap.VisibilityMode'Enum_Rep (Collision_Visibility_Mode);
   begin
      Runtime.Call (Set_Collision_Visibility_Mode_Bind, "TileMap", "set_collision_visibility_mode", 3193440636,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Visibility_Mode_Argument'Address], System.Null_Address);
   end Set_Collision_Visibility_Mode;

   Get_Collision_Visibility_Mode_Bind : Runtime.Method_Cache;

   function Get_Collision_Visibility_Mode (Self : Godot.TileMap.TileMap) return Godot.TileMap.VisibilityMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Visibility_Mode_Bind, "TileMap", "get_collision_visibility_mode", 1697018252,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TileMap.VisibilityMode'Enum_Val (Result);
   end Get_Collision_Visibility_Mode;

   Set_Navigation_Visibility_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Navigation_Visibility_Mode
     (Self                       : Godot.TileMap.TileMap;
      Navigation_Visibility_Mode : Godot.TileMap.VisibilityMode) is
      Navigation_Visibility_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TileMap.VisibilityMode'Enum_Rep (Navigation_Visibility_Mode);
   begin
      Runtime.Call (Set_Navigation_Visibility_Mode_Bind, "TileMap", "set_navigation_visibility_mode", 3193440636,
         Runtime.Not_Null (Godot.Handle (Self)), [Navigation_Visibility_Mode_Argument'Address], System.Null_Address);
   end Set_Navigation_Visibility_Mode;

   Get_Navigation_Visibility_Mode_Bind : Runtime.Method_Cache;

   function Get_Navigation_Visibility_Mode (Self : Godot.TileMap.TileMap) return Godot.TileMap.VisibilityMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Navigation_Visibility_Mode_Bind, "TileMap", "get_navigation_visibility_mode", 1697018252,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TileMap.VisibilityMode'Enum_Val (Result);
   end Get_Navigation_Visibility_Mode;

   Set_Cell_Bind : Runtime.Method_Cache;

   procedure Set_Cell
     (Self             : Godot.TileMap.TileMap;
      Layer            : Integer;
      Coords           : Godot.Vector2i;
      Source_Id        : Integer := -1;
      Atlas_Coords     : Godot.Vector2i := Godot.Vector2i'(-1, -1);
      Alternative_Tile : Integer := 0) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Coords_Argument : aliased constant Godot.Vector2i := Coords;
      Source_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_Id);
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Alternative_Tile_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alternative_Tile);
   begin
      Runtime.Call (Set_Cell_Bind, "TileMap", "set_cell", 966713560, Runtime.Not_Null (Godot.Handle (Self)),
         [Layer_Argument'Address, Coords_Argument'Address, Source_Id_Argument'Address, Atlas_Coords_Argument'Address,
         Alternative_Tile_Argument'Address], System.Null_Address);
   end Set_Cell;

   Erase_Cell_Bind : Runtime.Method_Cache;

   procedure Erase_Cell
     (Self   : Godot.TileMap.TileMap;
      Layer  : Integer;
      Coords : Godot.Vector2i) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Coords_Argument : aliased constant Godot.Vector2i := Coords;
   begin
      Runtime.Call (Erase_Cell_Bind, "TileMap", "erase_cell", 2311374912, Runtime.Not_Null (Godot.Handle (Self)),
         [Layer_Argument'Address, Coords_Argument'Address], System.Null_Address);
   end Erase_Cell;

   Get_Cell_Source_Id_Bind : Runtime.Method_Cache;

   function Get_Cell_Source_Id
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Integer is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Coords_Argument : aliased constant Godot.Vector2i := Coords;
      Use_Proxies_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Proxies);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cell_Source_Id_Bind, "TileMap", "get_cell_source_id", 551761942,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Coords_Argument'Address,
         Use_Proxies_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Cell_Source_Id;

   Get_Cell_Atlas_Coords_Bind : Runtime.Method_Cache;

   function Get_Cell_Atlas_Coords
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Godot.Vector2i is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Coords_Argument : aliased constant Godot.Vector2i := Coords;
      Use_Proxies_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Proxies);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Cell_Atlas_Coords_Bind, "TileMap", "get_cell_atlas_coords", 1869815066,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Coords_Argument'Address,
         Use_Proxies_Argument'Address], Result'Address);
      return Result;
   end Get_Cell_Atlas_Coords;

   Get_Cell_Alternative_Tile_Bind : Runtime.Method_Cache;

   function Get_Cell_Alternative_Tile
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Integer is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Coords_Argument : aliased constant Godot.Vector2i := Coords;
      Use_Proxies_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Proxies);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cell_Alternative_Tile_Bind, "TileMap", "get_cell_alternative_tile", 551761942,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Coords_Argument'Address,
         Use_Proxies_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Cell_Alternative_Tile;

   Get_Cell_Tile_Data_Bind : Runtime.Method_Cache;

   function Get_Cell_Tile_Data
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Godot.TileData.TileData'Class is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Coords_Argument : aliased constant Godot.Vector2i := Coords;
      Use_Proxies_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Proxies);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Cell_Tile_Data_Bind, "TileMap", "get_cell_tile_data", 2849631287,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Coords_Argument'Address,
         Use_Proxies_Argument'Address], Result'Address);
      return Godot.TileData.TileData'Class (Runtime.Wrap (Result, Godot.TileData.TileData'Tag, Owned => False));
   end Get_Cell_Tile_Data;

   Is_Cell_Flipped_H_Bind : Runtime.Method_Cache;

   function Is_Cell_Flipped_H
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Boolean is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Coords_Argument : aliased constant Godot.Vector2i := Coords;
      Use_Proxies_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Proxies);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Cell_Flipped_H_Bind, "TileMap", "is_cell_flipped_h", 2908343862,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Coords_Argument'Address,
         Use_Proxies_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Cell_Flipped_H;

   Is_Cell_Flipped_V_Bind : Runtime.Method_Cache;

   function Is_Cell_Flipped_V
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Boolean is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Coords_Argument : aliased constant Godot.Vector2i := Coords;
      Use_Proxies_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Proxies);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Cell_Flipped_V_Bind, "TileMap", "is_cell_flipped_v", 2908343862,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Coords_Argument'Address,
         Use_Proxies_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Cell_Flipped_V;

   Is_Cell_Transposed_Bind : Runtime.Method_Cache;

   function Is_Cell_Transposed
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Boolean is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Coords_Argument : aliased constant Godot.Vector2i := Coords;
      Use_Proxies_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Proxies);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Cell_Transposed_Bind, "TileMap", "is_cell_transposed", 2908343862,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Coords_Argument'Address,
         Use_Proxies_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Cell_Transposed;

   Get_Coords_For_Body_Rid_Bind : Runtime.Method_Cache;

   function Get_Coords_For_Body_Rid (Self : Godot.TileMap.TileMap; Body_Value : Godot.RID) return Godot.Vector2i is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Coords_For_Body_Rid_Bind, "TileMap", "get_coords_for_body_rid", 291584212,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Result;
   end Get_Coords_For_Body_Rid;

   Get_Layer_For_Body_Rid_Bind : Runtime.Method_Cache;

   function Get_Layer_For_Body_Rid (Self : Godot.TileMap.TileMap; Body_Value : Godot.RID) return Integer is
      Body_Value_Argument : aliased constant Godot.RID := Body_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Layer_For_Body_Rid_Bind, "TileMap", "get_layer_for_body_rid", 3917799429,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Layer_For_Body_Rid;

   Get_Pattern_Bind : Runtime.Method_Cache;

   function Get_Pattern
     (Self         : Godot.TileMap.TileMap;
      Layer        : Integer;
      Coords_Array : Godot.GArray) return Godot.TileMapPattern.TileMapPattern'Class is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Pattern_Bind, "TileMap", "get_pattern", 2833570986, Runtime.Not_Null (Godot.Handle (Self)),
         [Layer_Argument'Address, Coords_Array.Value.Native'Address], Result'Address);
      return Godot.TileMapPattern.TileMapPattern'Class (Runtime.Wrap (Result, Godot.TileMapPattern.TileMapPattern'Tag,
         Owned => True));
   end Get_Pattern;

   Map_Pattern_Bind : Runtime.Method_Cache;

   function Map_Pattern
     (Self                : Godot.TileMap.TileMap;
      Position_In_Tilemap : Godot.Vector2i;
      Coords_In_Pattern   : Godot.Vector2i;
      Pattern             : Godot.TileMapPattern.TileMapPattern'Class) return Godot.Vector2i is
      Position_In_Tilemap_Argument : aliased constant Godot.Vector2i := Position_In_Tilemap;
      Coords_In_Pattern_Argument : aliased constant Godot.Vector2i := Coords_In_Pattern;
      Pattern_Argument : aliased constant System.Address := Godot.Handle (Pattern);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Map_Pattern_Bind, "TileMap", "map_pattern", 1864516957, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_In_Tilemap_Argument'Address, Coords_In_Pattern_Argument'Address, Pattern_Argument'Address],
         Result'Address);
      return Result;
   end Map_Pattern;

   Set_Pattern_Bind : Runtime.Method_Cache;

   procedure Set_Pattern
     (Self     : Godot.TileMap.TileMap;
      Layer    : Integer;
      Position : Godot.Vector2i;
      Pattern  : Godot.TileMapPattern.TileMapPattern'Class) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Position_Argument : aliased constant Godot.Vector2i := Position;
      Pattern_Argument : aliased constant System.Address := Godot.Handle (Pattern);
   begin
      Runtime.Call (Set_Pattern_Bind, "TileMap", "set_pattern", 1195853946, Runtime.Not_Null (Godot.Handle (Self)),
         [Layer_Argument'Address, Position_Argument'Address, Pattern_Argument'Address], System.Null_Address);
   end Set_Pattern;

   Set_Cells_Terrain_Connect_Bind : Runtime.Method_Cache;

   procedure Set_Cells_Terrain_Connect
     (Self                  : Godot.TileMap.TileMap;
      Layer                 : Integer;
      Cells                 : Godot.GArray;
      Terrain_Set           : Integer;
      Terrain               : Integer;
      Ignore_Empty_Terrains : Boolean := True) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      Terrain_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain);
      Ignore_Empty_Terrains_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Ignore_Empty_Terrains);
   begin
      Runtime.Call (Set_Cells_Terrain_Connect_Bind, "TileMap", "set_cells_terrain_connect", 3578627656,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Cells.Value.Native'Address,
         Terrain_Set_Argument'Address, Terrain_Argument'Address, Ignore_Empty_Terrains_Argument'Address],
         System.Null_Address);
   end Set_Cells_Terrain_Connect;

   Set_Cells_Terrain_Path_Bind : Runtime.Method_Cache;

   procedure Set_Cells_Terrain_Path
     (Self                  : Godot.TileMap.TileMap;
      Layer                 : Integer;
      Path                  : Godot.GArray;
      Terrain_Set           : Integer;
      Terrain               : Integer;
      Ignore_Empty_Terrains : Boolean := True) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
      Terrain_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain);
      Ignore_Empty_Terrains_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Ignore_Empty_Terrains);
   begin
      Runtime.Call (Set_Cells_Terrain_Path_Bind, "TileMap", "set_cells_terrain_path", 3578627656,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Path.Value.Native'Address,
         Terrain_Set_Argument'Address, Terrain_Argument'Address, Ignore_Empty_Terrains_Argument'Address],
         System.Null_Address);
   end Set_Cells_Terrain_Path;

   Fix_Invalid_Tiles_Bind : Runtime.Method_Cache;

   procedure Fix_Invalid_Tiles (Self : Godot.TileMap.TileMap) is
   begin
      Runtime.Call (Fix_Invalid_Tiles_Bind, "TileMap", "fix_invalid_tiles", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Fix_Invalid_Tiles;

   Clear_Layer_Bind : Runtime.Method_Cache;

   procedure Clear_Layer (Self : Godot.TileMap.TileMap; Layer : Integer) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Clear_Layer_Bind, "TileMap", "clear_layer", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Layer_Argument'Address], System.Null_Address);
   end Clear_Layer;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.TileMap.TileMap) is
   begin
      Runtime.Call (Clear_Bind, "TileMap", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Update_Internals_Bind : Runtime.Method_Cache;

   procedure Update_Internals (Self : Godot.TileMap.TileMap) is
   begin
      Runtime.Call (Update_Internals_Bind, "TileMap", "update_internals", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Update_Internals;

   Notify_Runtime_Tile_Data_Update_Bind : Runtime.Method_Cache;

   procedure Notify_Runtime_Tile_Data_Update (Self : Godot.TileMap.TileMap; Layer : Integer := -1) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Notify_Runtime_Tile_Data_Update_Bind, "TileMap", "notify_runtime_tile_data_update", 1025054187,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], System.Null_Address);
   end Notify_Runtime_Tile_Data_Update;

   Get_Surrounding_Cells_Bind : Runtime.Method_Cache;

   function Get_Surrounding_Cells (Self : Godot.TileMap.TileMap; Coords : Godot.Vector2i) return Godot.GArray is
      Coords_Argument : aliased constant Godot.Vector2i := Coords;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Surrounding_Cells_Bind, "TileMap", "get_surrounding_cells", 2673526557,
         Runtime.Not_Null (Godot.Handle (Self)), [Coords_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Surrounding_Cells;

   Get_Used_Cells_Bind : Runtime.Method_Cache;

   function Get_Used_Cells (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.GArray is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Used_Cells_Bind, "TileMap", "get_used_cells", 663333327,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Used_Cells;

   Get_Used_Cells_By_Id_Bind : Runtime.Method_Cache;

   function Get_Used_Cells_By_Id
     (Self             : Godot.TileMap.TileMap;
      Layer            : Integer;
      Source_Id        : Integer := -1;
      Atlas_Coords     : Godot.Vector2i := Godot.Vector2i'(-1, -1);
      Alternative_Tile : Integer := -1) return Godot.GArray is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Source_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Source_Id);
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Alternative_Tile_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alternative_Tile);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Used_Cells_By_Id_Bind, "TileMap", "get_used_cells_by_id", 2931012785,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Source_Id_Argument'Address,
         Atlas_Coords_Argument'Address, Alternative_Tile_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Used_Cells_By_Id;

   Get_Used_Rect_Bind : Runtime.Method_Cache;

   function Get_Used_Rect (Self : Godot.TileMap.TileMap) return Godot.Rect2i is
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Get_Used_Rect_Bind, "TileMap", "get_used_rect", 410525958, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Used_Rect;

   Map_To_Local_Bind : Runtime.Method_Cache;

   function Map_To_Local (Self : Godot.TileMap.TileMap; Map_Position : Godot.Vector2i) return Godot.Vector2 is
      Map_Position_Argument : aliased constant Godot.Vector2i := Map_Position;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Map_To_Local_Bind, "TileMap", "map_to_local", 108438297, Runtime.Not_Null (Godot.Handle (Self)),
         [Map_Position_Argument'Address], Result'Address);
      return Result;
   end Map_To_Local;

   Local_To_Map_Bind : Runtime.Method_Cache;

   function Local_To_Map (Self : Godot.TileMap.TileMap; Local_Position : Godot.Vector2) return Godot.Vector2i is
      Local_Position_Argument : aliased constant Godot.Vector2 := Local_Position;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Local_To_Map_Bind, "TileMap", "local_to_map", 837806996, Runtime.Not_Null (Godot.Handle (Self)),
         [Local_Position_Argument'Address], Result'Address);
      return Result;
   end Local_To_Map;

   Get_Neighbor_Cell_Bind : Runtime.Method_Cache;

   function Get_Neighbor_Cell
     (Self     : Godot.TileMap.TileMap;
      Coords   : Godot.Vector2i;
      Neighbor : Godot.TileSet.CellNeighbor) return Godot.Vector2i is
      Coords_Argument : aliased constant Godot.Vector2i := Coords;
      Neighbor_Argument : aliased constant Interfaces.Integer_64 := Godot.TileSet.CellNeighbor'Enum_Rep (Neighbor);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Neighbor_Cell_Bind, "TileMap", "get_neighbor_cell", 986575103,
         Runtime.Not_Null (Godot.Handle (Self)), [Coords_Argument'Address, Neighbor_Argument'Address], Result'Address);
      return Result;
   end Get_Neighbor_Cell;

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
      Use_Tile_Data_Runtime_Update_Callback :
        access function
          (Self   : in out Extended;
           Layer  : Integer;
           Coords : Godot.Vector2i)
          return Boolean := Use_Tile_Data_Runtime_Update;
      procedure Use_Tile_Data_Runtime_Update_Thunk
        is new Godot.Virtuals.TileMap.Use_Tile_Data_Runtime_Update
          (Extended, Use_Tile_Data_Runtime_Update_Callback);
      Tile_Data_Runtime_Update_Callback :
        access procedure
          (Self      : in out Extended;
           Layer     : Integer;
           Coords    : Godot.Vector2i;
           Tile_Data : Godot.TileData.TileData'Class) := Tile_Data_Runtime_Update;
      procedure Tile_Data_Runtime_Update_Thunk
        is new Godot.Virtuals.TileMap.Tile_Data_Runtime_Update
          (Extended, Tile_Data_Runtime_Update_Callback);
      Draw_Callback :
        access procedure
          (Self : in out Extended) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.CanvasItem.Draw
          (Extended, Draw_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "TileMap", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Use_Tile_Data_Runtime_Update /= null then
            Registry.Add_Virtual (Class, "_use_tile_data_runtime_update",
              Use_Tile_Data_Runtime_Update_Thunk'Unrestricted_Access);
         end if;
         if Tile_Data_Runtime_Update /= null then
            Registry.Add_Virtual (Class, "_tile_data_runtime_update",
              Tile_Data_Runtime_Update_Thunk'Unrestricted_Access);
         end if;
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("TileMap", Godot.TileMap.TileMap'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.TileMap;
