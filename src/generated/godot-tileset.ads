--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Interfaces;
limited with Godot.PhysicsMaterial;
limited with Godot.TileMapPattern;
limited with Godot.TileSetSource;

package Godot.TileSet is

   type TileSet is new Godot.Resource.Resource with null record;

   type TileShape is
     (TILE_SHAPE_SQUARE,
      TILE_SHAPE_ISOMETRIC,
      TILE_SHAPE_HALF_OFFSET_SQUARE,
      TILE_SHAPE_HEXAGON);
   for TileShape use
     (TILE_SHAPE_SQUARE => 0,
      TILE_SHAPE_ISOMETRIC => 1,
      TILE_SHAPE_HALF_OFFSET_SQUARE => 2,
      TILE_SHAPE_HEXAGON => 3);
   for TileShape'Size use 64;

   type TileLayout is
     (TILE_LAYOUT_STACKED,
      TILE_LAYOUT_STACKED_OFFSET,
      TILE_LAYOUT_STAIRS_RIGHT,
      TILE_LAYOUT_STAIRS_DOWN,
      TILE_LAYOUT_DIAMOND_RIGHT,
      TILE_LAYOUT_DIAMOND_DOWN);
   for TileLayout use
     (TILE_LAYOUT_STACKED => 0,
      TILE_LAYOUT_STACKED_OFFSET => 1,
      TILE_LAYOUT_STAIRS_RIGHT => 2,
      TILE_LAYOUT_STAIRS_DOWN => 3,
      TILE_LAYOUT_DIAMOND_RIGHT => 4,
      TILE_LAYOUT_DIAMOND_DOWN => 5);
   for TileLayout'Size use 64;

   type TileOffsetAxis is
     (TILE_OFFSET_AXIS_HORIZONTAL,
      TILE_OFFSET_AXIS_VERTICAL);
   for TileOffsetAxis use
     (TILE_OFFSET_AXIS_HORIZONTAL => 0,
      TILE_OFFSET_AXIS_VERTICAL => 1);
   for TileOffsetAxis'Size use 64;

   type CellNeighbor is
     (CELL_NEIGHBOR_RIGHT_SIDE,
      CELL_NEIGHBOR_RIGHT_CORNER,
      CELL_NEIGHBOR_BOTTOM_RIGHT_SIDE,
      CELL_NEIGHBOR_BOTTOM_RIGHT_CORNER,
      CELL_NEIGHBOR_BOTTOM_SIDE,
      CELL_NEIGHBOR_BOTTOM_CORNER,
      CELL_NEIGHBOR_BOTTOM_LEFT_SIDE,
      CELL_NEIGHBOR_BOTTOM_LEFT_CORNER,
      CELL_NEIGHBOR_LEFT_SIDE,
      CELL_NEIGHBOR_LEFT_CORNER,
      CELL_NEIGHBOR_TOP_LEFT_SIDE,
      CELL_NEIGHBOR_TOP_LEFT_CORNER,
      CELL_NEIGHBOR_TOP_SIDE,
      CELL_NEIGHBOR_TOP_CORNER,
      CELL_NEIGHBOR_TOP_RIGHT_SIDE,
      CELL_NEIGHBOR_TOP_RIGHT_CORNER);
   for CellNeighbor use
     (CELL_NEIGHBOR_RIGHT_SIDE => 0,
      CELL_NEIGHBOR_RIGHT_CORNER => 1,
      CELL_NEIGHBOR_BOTTOM_RIGHT_SIDE => 2,
      CELL_NEIGHBOR_BOTTOM_RIGHT_CORNER => 3,
      CELL_NEIGHBOR_BOTTOM_SIDE => 4,
      CELL_NEIGHBOR_BOTTOM_CORNER => 5,
      CELL_NEIGHBOR_BOTTOM_LEFT_SIDE => 6,
      CELL_NEIGHBOR_BOTTOM_LEFT_CORNER => 7,
      CELL_NEIGHBOR_LEFT_SIDE => 8,
      CELL_NEIGHBOR_LEFT_CORNER => 9,
      CELL_NEIGHBOR_TOP_LEFT_SIDE => 10,
      CELL_NEIGHBOR_TOP_LEFT_CORNER => 11,
      CELL_NEIGHBOR_TOP_SIDE => 12,
      CELL_NEIGHBOR_TOP_CORNER => 13,
      CELL_NEIGHBOR_TOP_RIGHT_SIDE => 14,
      CELL_NEIGHBOR_TOP_RIGHT_CORNER => 15);
   for CellNeighbor'Size use 64;

   type TerrainMode is
     (TERRAIN_MODE_MATCH_CORNERS_AND_SIDES,
      TERRAIN_MODE_MATCH_CORNERS,
      TERRAIN_MODE_MATCH_SIDES);
   for TerrainMode use
     (TERRAIN_MODE_MATCH_CORNERS_AND_SIDES => 0,
      TERRAIN_MODE_MATCH_CORNERS => 1,
      TERRAIN_MODE_MATCH_SIDES => 2);
   for TerrainMode'Size use 64;

   --  A new TileSet, like TileSet.new () in GDScript.
   function Create return TileSet'Class;

   function Get_Next_Source_Id (Self : Godot.TileSet.TileSet) return Integer;

   function Add_Source
     (Self                     : Godot.TileSet.TileSet;
      Source                   : Godot.TileSetSource.TileSetSource'Class;
      Atlas_Source_Id_Override : Integer := -1) return Integer;

   procedure Remove_Source (Self : Godot.TileSet.TileSet; Source_Id : Integer);

   procedure Set_Source_Id
     (Self          : Godot.TileSet.TileSet;
      Source_Id     : Integer;
      New_Source_Id : Integer);

   function Get_Source_Count (Self : Godot.TileSet.TileSet) return Integer;

   function Get_Source_Id (Self : Godot.TileSet.TileSet; Index : Integer) return Integer;

   function Has_Source (Self : Godot.TileSet.TileSet; Source_Id : Integer) return Boolean;

   function Get_Source
     (Self      : Godot.TileSet.TileSet;
      Source_Id : Integer) return Godot.TileSetSource.TileSetSource'Class;

   procedure Set_Tile_Shape (Self : Godot.TileSet.TileSet; Shape : Godot.TileSet.TileShape);

   function Get_Tile_Shape (Self : Godot.TileSet.TileSet) return Godot.TileSet.TileShape;

   procedure Set_Tile_Layout (Self : Godot.TileSet.TileSet; Layout : Godot.TileSet.TileLayout);

   function Get_Tile_Layout (Self : Godot.TileSet.TileSet) return Godot.TileSet.TileLayout;

   procedure Set_Tile_Offset_Axis (Self : Godot.TileSet.TileSet; Alignment : Godot.TileSet.TileOffsetAxis);

   function Get_Tile_Offset_Axis (Self : Godot.TileSet.TileSet) return Godot.TileSet.TileOffsetAxis;

   procedure Set_Tile_Size (Self : Godot.TileSet.TileSet; Size : Godot.Vector2i);

   function Get_Tile_Size (Self : Godot.TileSet.TileSet) return Godot.Vector2i;

   procedure Set_Uv_Clipping (Self : Godot.TileSet.TileSet; Uv_Clipping : Boolean);

   function Is_Uv_Clipping (Self : Godot.TileSet.TileSet) return Boolean;

   function Get_Occlusion_Layers_Count (Self : Godot.TileSet.TileSet) return Integer;

   procedure Add_Occlusion_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   procedure Move_Occlusion_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer);

   procedure Remove_Occlusion_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer);

   procedure Set_Occlusion_Layer_Light_Mask
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Light_Mask  : Integer);

   function Get_Occlusion_Layer_Light_Mask (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Integer;

   procedure Set_Occlusion_Layer_Sdf_Collision
     (Self          : Godot.TileSet.TileSet;
      Layer_Index   : Integer;
      Sdf_Collision : Boolean);

   function Get_Occlusion_Layer_Sdf_Collision (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Boolean;

   function Get_Physics_Layers_Count (Self : Godot.TileSet.TileSet) return Integer;

   procedure Add_Physics_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   procedure Move_Physics_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer);

   procedure Remove_Physics_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer);

   procedure Set_Physics_Layer_Collision_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layer       : Interfaces.Unsigned_32);

   function Get_Physics_Layer_Collision_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Interfaces.Unsigned_32;

   procedure Set_Physics_Layer_Collision_Mask
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Mask        : Interfaces.Unsigned_32);

   function Get_Physics_Layer_Collision_Mask
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Interfaces.Unsigned_32;

   procedure Set_Physics_Layer_Collision_Priority
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Priority    : Float);

   function Get_Physics_Layer_Collision_Priority (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Float;

   procedure Set_Physics_Layer_Physics_Material
     (Self             : Godot.TileSet.TileSet;
      Layer_Index      : Integer;
      Physics_Material : Godot.PhysicsMaterial.PhysicsMaterial'Class);

   function Get_Physics_Layer_Physics_Material
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Godot.PhysicsMaterial.PhysicsMaterial'Class;

   function Get_Terrain_Sets_Count (Self : Godot.TileSet.TileSet) return Integer;

   procedure Add_Terrain_Set (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   procedure Move_Terrain_Set
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer;
      To_Position : Integer);

   procedure Remove_Terrain_Set (Self : Godot.TileSet.TileSet; Terrain_Set : Integer);

   procedure Set_Terrain_Set_Mode
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer;
      Mode        : Godot.TileSet.TerrainMode);

   function Get_Terrain_Set_Mode
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer) return Godot.TileSet.TerrainMode;

   function Get_Terrains_Count (Self : Godot.TileSet.TileSet; Terrain_Set : Integer) return Integer;

   procedure Add_Terrain
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer;
      To_Position : Integer := -1);

   procedure Move_Terrain
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer;
      To_Position   : Integer);

   procedure Remove_Terrain
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer);

   procedure Clear_Terrains (Self : Godot.TileSet.TileSet; Terrain_Set : Integer);

   procedure Set_Terrain_Name
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer;
      Name          : Godot.GString);

   function Get_Terrain_Name
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer) return Godot.GString;

   procedure Set_Terrain_Color
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer;
      Color_Value   : Godot.Color);

   function Get_Terrain_Color
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer) return Godot.Color;

   function Get_Navigation_Layers_Count (Self : Godot.TileSet.TileSet) return Integer;

   procedure Add_Navigation_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   procedure Move_Navigation_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer);

   procedure Remove_Navigation_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer);

   procedure Set_Navigation_Layer_Layers
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layers      : Interfaces.Unsigned_32);

   function Get_Navigation_Layer_Layers
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Interfaces.Unsigned_32;

   procedure Set_Navigation_Layer_Layer_Value
     (Self         : Godot.TileSet.TileSet;
      Layer_Index  : Integer;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Navigation_Layer_Layer_Value
     (Self         : Godot.TileSet.TileSet;
      Layer_Index  : Integer;
      Layer_Number : Integer) return Boolean;

   function Get_Custom_Data_Layers_Count (Self : Godot.TileSet.TileSet) return Integer;

   procedure Add_Custom_Data_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   procedure Move_Custom_Data_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer);

   procedure Remove_Custom_Data_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer);

   function Get_Custom_Data_Layer_By_Name (Self : Godot.TileSet.TileSet; Layer_Name : Godot.GString) return Integer;

   procedure Set_Custom_Data_Layer_Name
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layer_Name  : Godot.GString);

   function Has_Custom_Data_Layer_By_Name (Self : Godot.TileSet.TileSet; Layer_Name : Godot.GString) return Boolean;

   function Get_Custom_Data_Layer_Name (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Godot.GString;

   procedure Set_Custom_Data_Layer_Type
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layer_Type  : Godot.Variant_Type);

   function Get_Custom_Data_Layer_Type
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Godot.Variant_Type;

   procedure Set_Source_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Source_To   : Integer);

   function Get_Source_Level_Tile_Proxy (Self : Godot.TileSet.TileSet; Source_From : Integer) return Integer;

   function Has_Source_Level_Tile_Proxy (Self : Godot.TileSet.TileSet; Source_From : Integer) return Boolean;

   procedure Remove_Source_Level_Tile_Proxy (Self : Godot.TileSet.TileSet; Source_From : Integer);

   procedure Set_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i;
      Source_To   : Integer;
      Coords_To   : Godot.Vector2i);

   function Get_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i) return Godot.GArray;

   function Has_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i) return Boolean;

   procedure Remove_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i);

   procedure Set_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer;
      Source_To        : Integer;
      Coords_To        : Godot.Vector2i;
      Alternative_To   : Integer);

   function Get_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) return Godot.GArray;

   function Has_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) return Boolean;

   procedure Remove_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer);

   function Map_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) return Godot.GArray;

   procedure Cleanup_Invalid_Tile_Proxies (Self : Godot.TileSet.TileSet);

   procedure Clear_Tile_Proxies (Self : Godot.TileSet.TileSet);

   function Add_Pattern
     (Self    : Godot.TileSet.TileSet;
      Pattern : Godot.TileMapPattern.TileMapPattern'Class;
      Index   : Integer := -1) return Integer;

   function Get_Pattern
     (Self  : Godot.TileSet.TileSet;
      Index : Integer := -1) return Godot.TileMapPattern.TileMapPattern'Class;

   procedure Remove_Pattern (Self : Godot.TileSet.TileSet; Index : Integer);

   function Get_Patterns_Count (Self : Godot.TileSet.TileSet) return Integer;

   --  Make Extended, an Ada type derived from TileSet, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileSet.TileSet with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TileSet;
