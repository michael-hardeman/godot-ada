--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.PhysicsMaterial;
limited with Godot.TileMapPattern;
limited with Godot.TileSetSource;

package Godot.TileSet is

   --  Tile library for tilemaps.
   --
   --  A TileSet is a library of tiles for a TileMapLayer. A TileSet handles a list of TileSetSource, each of
   --  them storing a set of tiles.
   --  Tiles can either be from a TileSetAtlasSource, which renders tiles out of a texture with support for
   --  physics, navigation, etc., or from a TileSetScenesCollectionSource, which exposes scene-based tiles.
   --  Tiles are referenced by using three IDs: their source ID, their atlas coordinates ID, and their
   --  alternative tile ID.
   --  A TileSet can be configured so that its tiles expose more or fewer properties. To do so, the TileSet
   --  resources use property layers, which you can add or remove depending on your needs.
   --  For example, adding a physics layer allows giving collision shapes to your tiles. Each layer has dedicated
   --  properties (physics layer and mask), so you may add several TileSet physics layers for each type of
   --  collision you need.
   --  See the functions to add new layers for more information.
   type TileSet is new Godot.Resource.Resource with null record;

   type TileShape is
      --  Rectangular tile shape.
     (TILE_SHAPE_SQUARE,
      --  Diamond tile shape (for isometric look).
      --  Note: Isometric TileSet works best if all sibling TileMapLayers and their parent inheriting from
      --  Node2D have Y-sort enabled.
      TILE_SHAPE_ISOMETRIC,
      --  Rectangular tile shape with one row/column out of two offset by half a tile.
      TILE_SHAPE_HALF_OFFSET_SQUARE,
      --  Hexagonal tile shape.
      TILE_SHAPE_HEXAGON);
   for TileShape use
     (TILE_SHAPE_SQUARE => 0,
      TILE_SHAPE_ISOMETRIC => 1,
      TILE_SHAPE_HALF_OFFSET_SQUARE => 2,
      TILE_SHAPE_HEXAGON => 3);
   for TileShape'Size use 64;

   type TileLayout is
      --  Tile coordinates layout where both axis stay consistent with their respective local horizontal and
      --  vertical axis.
     (TILE_LAYOUT_STACKED,
      --  Same as TILE_LAYOUT_STACKED, but the first half-offset is negative instead of positive.
      TILE_LAYOUT_STACKED_OFFSET,
      --  Tile coordinates layout where the horizontal axis stay horizontal, and the vertical one goes
      --  down-right.
      TILE_LAYOUT_STAIRS_RIGHT,
      --  Tile coordinates layout where the vertical axis stay vertical, and the horizontal one goes
      --  down-right.
      TILE_LAYOUT_STAIRS_DOWN,
      --  Tile coordinates layout where the horizontal axis goes up-right, and the vertical one goes
      --  down-right.
      TILE_LAYOUT_DIAMOND_RIGHT,
      --  Tile coordinates layout where the horizontal axis goes down-right, and the vertical one goes
      --  down-left.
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
      --  Horizontal half-offset.
     (TILE_OFFSET_AXIS_HORIZONTAL,
      --  Vertical half-offset.
      TILE_OFFSET_AXIS_VERTICAL);
   for TileOffsetAxis use
     (TILE_OFFSET_AXIS_HORIZONTAL => 0,
      TILE_OFFSET_AXIS_VERTICAL => 1);
   for TileOffsetAxis'Size use 64;

   type CellNeighbor is
      --  Neighbor on the right side.
     (CELL_NEIGHBOR_RIGHT_SIDE,
      --  Neighbor in the right corner.
      CELL_NEIGHBOR_RIGHT_CORNER,
      --  Neighbor on the bottom right side.
      CELL_NEIGHBOR_BOTTOM_RIGHT_SIDE,
      --  Neighbor in the bottom right corner.
      CELL_NEIGHBOR_BOTTOM_RIGHT_CORNER,
      --  Neighbor on the bottom side.
      CELL_NEIGHBOR_BOTTOM_SIDE,
      --  Neighbor in the bottom corner.
      CELL_NEIGHBOR_BOTTOM_CORNER,
      --  Neighbor on the bottom left side.
      CELL_NEIGHBOR_BOTTOM_LEFT_SIDE,
      --  Neighbor in the bottom left corner.
      CELL_NEIGHBOR_BOTTOM_LEFT_CORNER,
      --  Neighbor on the left side.
      CELL_NEIGHBOR_LEFT_SIDE,
      --  Neighbor in the left corner.
      CELL_NEIGHBOR_LEFT_CORNER,
      --  Neighbor on the top left side.
      CELL_NEIGHBOR_TOP_LEFT_SIDE,
      --  Neighbor in the top left corner.
      CELL_NEIGHBOR_TOP_LEFT_CORNER,
      --  Neighbor on the top side.
      CELL_NEIGHBOR_TOP_SIDE,
      --  Neighbor in the top corner.
      CELL_NEIGHBOR_TOP_CORNER,
      --  Neighbor on the top right side.
      CELL_NEIGHBOR_TOP_RIGHT_SIDE,
      --  Neighbor in the top right corner.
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
      --  Requires both corners and side to match with neighboring tiles' terrains.
     (TERRAIN_MODE_MATCH_CORNERS_AND_SIDES,
      --  Requires corners to match with neighboring tiles' terrains.
      TERRAIN_MODE_MATCH_CORNERS,
      --  Requires sides to match with neighboring tiles' terrains.
      TERRAIN_MODE_MATCH_SIDES);
   for TerrainMode use
     (TERRAIN_MODE_MATCH_CORNERS_AND_SIDES => 0,
      TERRAIN_MODE_MATCH_CORNERS => 1,
      TERRAIN_MODE_MATCH_SIDES => 2);
   for TerrainMode'Size use 64;

   --  A new TileSet, like TileSet.new () in GDScript.
   function Create return TileSet'Class;

   --  Returns a new unused source ID. This generated ID is the same that a call to Add_Source would return.
   function Get_Next_Source_Id (Self : Godot.TileSet.TileSet) return Integer;

   --  Adds a TileSetSource to the TileSet. If Atlas_Source_Id_Override is not -1, also set its source ID.
   --  Otherwise, a unique identifier is automatically generated.
   --  The function returns the added source ID or -1 if the source could not be added.
   --  Warning: A source cannot belong to two TileSets at the same time. If the added source was attached to
   --  another TileSet, it will be removed from that one.
   function Add_Source
     (Self                     : Godot.TileSet.TileSet;
      Source                   : Godot.TileSetSource.TileSetSource'Class;
      Atlas_Source_Id_Override : Integer := -1) return Integer;

   --  Removes the source with the given source ID.
   procedure Remove_Source (Self : Godot.TileSet.TileSet; Source_Id : Integer);

   --  Changes a source's ID.
   procedure Set_Source_Id
     (Self          : Godot.TileSet.TileSet;
      Source_Id     : Integer;
      New_Source_Id : Integer);

   --  Returns the number of TileSetSource in this TileSet.
   function Get_Source_Count (Self : Godot.TileSet.TileSet) return Integer;

   --  Returns the source ID for source with index Index.
   function Get_Source_Id (Self : Godot.TileSet.TileSet; Index : Integer) return Integer;

   --  Returns if this TileSet has a source for the given source ID.
   function Has_Source (Self : Godot.TileSet.TileSet; Source_Id : Integer) return Boolean;

   --  Returns the TileSetSource with ID Source_Id.
   function Get_Source
     (Self      : Godot.TileSet.TileSet;
      Source_Id : Integer) return Godot.TileSetSource.TileSetSource'Class;

   --  The tile shape.
   procedure Set_Tile_Shape (Self : Godot.TileSet.TileSet; Shape : Godot.TileSet.TileShape);

   --  The tile shape.
   function Get_Tile_Shape (Self : Godot.TileSet.TileSet) return Godot.TileSet.TileShape;

   --  For all half-offset shapes (Isometric, Hexagonal and Half-Offset square), changes the way tiles are
   --  indexed in the TileMapLayer grid.
   procedure Set_Tile_Layout (Self : Godot.TileSet.TileSet; Layout : Godot.TileSet.TileLayout);

   --  For all half-offset shapes (Isometric, Hexagonal and Half-Offset square), changes the way tiles are
   --  indexed in the TileMapLayer grid.
   function Get_Tile_Layout (Self : Godot.TileSet.TileSet) return Godot.TileSet.TileLayout;

   --  For all half-offset shapes (Isometric, Hexagonal and Half-Offset square), determines the offset axis.
   procedure Set_Tile_Offset_Axis (Self : Godot.TileSet.TileSet; Alignment : Godot.TileSet.TileOffsetAxis);

   --  For all half-offset shapes (Isometric, Hexagonal and Half-Offset square), determines the offset axis.
   function Get_Tile_Offset_Axis (Self : Godot.TileSet.TileSet) return Godot.TileSet.TileOffsetAxis;

   --  The tile size, in pixels. For all tile shapes, this size corresponds to the encompassing rectangle of the
   --  tile shape. This is thus the minimal cell size required in an atlas.
   procedure Set_Tile_Size (Self : Godot.TileSet.TileSet; Size : Godot.Vector2i);

   --  The tile size, in pixels. For all tile shapes, this size corresponds to the encompassing rectangle of the
   --  tile shape. This is thus the minimal cell size required in an atlas.
   function Get_Tile_Size (Self : Godot.TileSet.TileSet) return Godot.Vector2i;

   --  Enables/Disable uv clipping when rendering the tiles.
   procedure Set_Uv_Clipping (Self : Godot.TileSet.TileSet; Uv_Clipping : Boolean);

   --  Enables/Disable uv clipping when rendering the tiles.
   function Is_Uv_Clipping (Self : Godot.TileSet.TileSet) return Boolean;

   --  Returns the occlusion layers count.
   function Get_Occlusion_Layers_Count (Self : Godot.TileSet.TileSet) return Integer;

   --  Adds an occlusion layer to the TileSet at the given position To_Position in the array. If To_Position is
   --  -1, adds it at the end of the array.
   --  Occlusion layers allow assigning occlusion polygons to atlas tiles.
   procedure Add_Occlusion_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   --  Moves the occlusion layer at index Layer_Index to the given position To_Position in the array. Also
   --  updates the atlas tiles accordingly.
   procedure Move_Occlusion_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer);

   --  Removes the occlusion layer at index Layer_Index. Also updates the atlas tiles accordingly.
   procedure Remove_Occlusion_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer);

   --  Sets the occlusion layer (as in the rendering server) for occluders in the given TileSet occlusion layer.
   procedure Set_Occlusion_Layer_Light_Mask
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Light_Mask  : Integer);

   --  Returns the light mask of the occlusion layer.
   function Get_Occlusion_Layer_Light_Mask (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Integer;

   --  Enables or disables SDF collision for occluders in the given TileSet occlusion layer.
   procedure Set_Occlusion_Layer_Sdf_Collision
     (Self          : Godot.TileSet.TileSet;
      Layer_Index   : Integer;
      Sdf_Collision : Boolean);

   --  Returns if the occluders from this layer use sdf_collision.
   function Get_Occlusion_Layer_Sdf_Collision (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Boolean;

   --  Returns the physics layers count.
   function Get_Physics_Layers_Count (Self : Godot.TileSet.TileSet) return Integer;

   --  Adds a physics layer to the TileSet at the given position To_Position in the array. If To_Position is -1,
   --  adds it at the end of the array.
   --  Physics layers allow assigning collision polygons to atlas tiles.
   procedure Add_Physics_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   --  Moves the physics layer at index Layer_Index to the given position To_Position in the array. Also updates
   --  the atlas tiles accordingly.
   procedure Move_Physics_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer);

   --  Removes the physics layer at index Layer_Index. Also updates the atlas tiles accordingly.
   procedure Remove_Physics_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer);

   --  Sets the collision layer (as in the physics server) for bodies in the given TileSet physics layer.
   procedure Set_Physics_Layer_Collision_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layer       : Interfaces.Unsigned_32);

   --  Returns the collision layer (as in the physics server) bodies on the given TileSet's physics layer are in.
   function Get_Physics_Layer_Collision_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Interfaces.Unsigned_32;

   --  Sets the collision mask for bodies in the given TileSet physics layer.
   procedure Set_Physics_Layer_Collision_Mask
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Mask        : Interfaces.Unsigned_32);

   --  Returns the collision mask of bodies on the given TileSet's physics layer.
   function Get_Physics_Layer_Collision_Mask
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Interfaces.Unsigned_32;

   --  Sets the collision priority for bodies in the given TileSet physics layer.
   procedure Set_Physics_Layer_Collision_Priority
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Priority    : Float);

   --  Returns the collision priority of bodies on the given TileSet's physics layer.
   function Get_Physics_Layer_Collision_Priority (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Float;

   --  Sets the physics material for bodies in the given TileSet physics layer.
   procedure Set_Physics_Layer_Physics_Material
     (Self             : Godot.TileSet.TileSet;
      Layer_Index      : Integer;
      Physics_Material : Godot.PhysicsMaterial.PhysicsMaterial'Class);

   --  Returns the physics material of bodies on the given TileSet's physics layer.
   function Get_Physics_Layer_Physics_Material
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Godot.PhysicsMaterial.PhysicsMaterial'Class;

   --  Returns the terrain sets count.
   function Get_Terrain_Sets_Count (Self : Godot.TileSet.TileSet) return Integer;

   --  Adds a new terrain set at the given position To_Position in the array. If To_Position is -1, adds it at
   --  the end of the array.
   procedure Add_Terrain_Set (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   --  Moves the terrain set at index Terrain_Set to the given position To_Position in the array. Also updates
   --  the atlas tiles accordingly.
   procedure Move_Terrain_Set
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer;
      To_Position : Integer);

   --  Removes the terrain set at index Terrain_Set. Also updates the atlas tiles accordingly.
   procedure Remove_Terrain_Set (Self : Godot.TileSet.TileSet; Terrain_Set : Integer);

   --  Sets a terrain mode. Each mode determines which bits of a tile shape is used to match the neighboring
   --  tiles' terrains.
   procedure Set_Terrain_Set_Mode
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer;
      Mode        : Godot.TileSet.TerrainMode);

   --  Returns a terrain set mode.
   function Get_Terrain_Set_Mode
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer) return Godot.TileSet.TerrainMode;

   --  Returns the number of terrains in the given terrain set.
   function Get_Terrains_Count (Self : Godot.TileSet.TileSet; Terrain_Set : Integer) return Integer;

   --  Adds a new terrain to the given terrain set Terrain_Set at the given position To_Position in the array. If
   --  To_Position is -1, adds it at the end of the array.
   procedure Add_Terrain
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer;
      To_Position : Integer := -1);

   --  Moves the terrain at index Terrain_Index for terrain set Terrain_Set to the given position To_Position in
   --  the array. Also updates the atlas tiles accordingly.
   procedure Move_Terrain
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer;
      To_Position   : Integer);

   --  Removes the terrain at index Terrain_Index in the given terrain set Terrain_Set. Also updates the atlas
   --  tiles accordingly.
   procedure Remove_Terrain
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer);

   --  Clears all terrain properties for the given terrain set.
   procedure Clear_Terrains (Self : Godot.TileSet.TileSet; Terrain_Set : Integer);

   --  Sets a terrain's name.
   procedure Set_Terrain_Name
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer;
      Name          : Godot.GString);

   --  Returns a terrain's name.
   function Get_Terrain_Name
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer) return Godot.GString;

   --  Sets a terrain's color. This color is used for identifying the different terrains in the TileSet editor.
   procedure Set_Terrain_Color
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer;
      Color_Value   : Godot.Color);

   --  Returns a terrain's color.
   function Get_Terrain_Color
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer) return Godot.Color;

   --  Returns the navigation layers count.
   function Get_Navigation_Layers_Count (Self : Godot.TileSet.TileSet) return Integer;

   --  Adds a navigation layer to the TileSet at the given position To_Position in the array. If To_Position is
   --  -1, adds it at the end of the array.
   --  Navigation layers allow assigning a navigable area to atlas tiles.
   procedure Add_Navigation_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   --  Moves the navigation layer at index Layer_Index to the given position To_Position in the array. Also
   --  updates the atlas tiles accordingly.
   procedure Move_Navigation_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer);

   --  Removes the navigation layer at index Layer_Index. Also updates the atlas tiles accordingly.
   procedure Remove_Navigation_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer);

   --  Sets the navigation layers (as in the navigation server) for navigation regions in the given TileSet
   --  navigation layer.
   procedure Set_Navigation_Layer_Layers
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layers      : Interfaces.Unsigned_32);

   --  Returns the navigation layers (as in the Navigation server) of the given TileSet navigation layer.
   function Get_Navigation_Layer_Layers
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified navigation layer of the TileSet navigation data layer
   --  identified by the given Layer_Index, given a navigation_layers Layer_Number between 1 and 32.
   procedure Set_Navigation_Layer_Layer_Value
     (Self         : Godot.TileSet.TileSet;
      Layer_Index  : Integer;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified navigation layer of the TileSet navigation data layer identified by
   --  the given Layer_Index is enabled, given a navigation_layers Layer_Number between 1 and 32.
   function Get_Navigation_Layer_Layer_Value
     (Self         : Godot.TileSet.TileSet;
      Layer_Index  : Integer;
      Layer_Number : Integer) return Boolean;

   --  Returns the custom data layers count.
   function Get_Custom_Data_Layers_Count (Self : Godot.TileSet.TileSet) return Integer;

   --  Adds a custom data layer to the TileSet at the given position To_Position in the array. If To_Position is
   --  -1, adds it at the end of the array.
   --  Custom data layers allow assigning custom properties to atlas tiles.
   procedure Add_Custom_Data_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   --  Moves the custom data layer at index Layer_Index to the given position To_Position in the array. Also
   --  updates the atlas tiles accordingly.
   procedure Move_Custom_Data_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer);

   --  Removes the custom data layer at index Layer_Index. Also updates the atlas tiles accordingly.
   procedure Remove_Custom_Data_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer);

   --  Returns the index of the custom data layer identified by the given name.
   function Get_Custom_Data_Layer_By_Name (Self : Godot.TileSet.TileSet; Layer_Name : Godot.GString) return Integer;

   --  Sets the name of the custom data layer identified by the given index. Names are identifiers of the layer
   --  therefore if the name is already taken it will fail and raise an error.
   procedure Set_Custom_Data_Layer_Name
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layer_Name  : Godot.GString);

   --  Returns if there is a custom data layer named Layer_Name.
   function Has_Custom_Data_Layer_By_Name (Self : Godot.TileSet.TileSet; Layer_Name : Godot.GString) return Boolean;

   --  Returns the name of the custom data layer identified by the given index.
   function Get_Custom_Data_Layer_Name (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Godot.GString;

   --  Sets the type of the custom data layer identified by the given index.
   procedure Set_Custom_Data_Layer_Type
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layer_Type  : Godot.Variant_Type);

   --  Returns the type of the custom data layer identified by the given index.
   function Get_Custom_Data_Layer_Type
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Godot.Variant_Type;

   --  Creates a source-level proxy for the given source ID. A proxy will map set of tile identifiers to another
   --  set of identifiers. Both the atlas coordinates ID and the alternative tile ID are kept the same when using
   --  source-level proxies.
   --  Proxied tiles can be automatically replaced in TileMapLayer nodes using the editor.
   procedure Set_Source_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Source_To   : Integer);

   --  Returns the source-level proxy for the given source identifier.
   --  If the TileSet has no proxy for the given identifier, returns -1.
   function Get_Source_Level_Tile_Proxy (Self : Godot.TileSet.TileSet; Source_From : Integer) return Integer;

   --  Returns if there is a source-level proxy for the given source ID.
   function Has_Source_Level_Tile_Proxy (Self : Godot.TileSet.TileSet; Source_From : Integer) return Boolean;

   --  Removes a source-level tile proxy.
   procedure Remove_Source_Level_Tile_Proxy (Self : Godot.TileSet.TileSet; Source_From : Integer);

   --  Creates a coordinates-level proxy for the given identifiers. A proxy will map set of tile identifiers to
   --  another set of identifiers. The alternative tile ID is kept the same when using coordinates-level proxies.
   --  Proxied tiles can be automatically replaced in TileMapLayer nodes using the editor.
   procedure Set_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i;
      Source_To   : Integer;
      Coords_To   : Godot.Vector2i);

   --  Returns the coordinate-level proxy for the given identifiers. The returned array contains the two target
   --  identifiers of the proxy (source ID and atlas coordinates ID).
   --  If the TileSet has no proxy for the given identifiers, returns an empty Array.
   function Get_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i) return Godot.GArray;

   --  Returns if there is a coodinates-level proxy for the given identifiers.
   function Has_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i) return Boolean;

   --  Removes a coordinates-level proxy for the given identifiers.
   procedure Remove_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i);

   --  Create an alternative-level proxy for the given identifiers. A proxy will map set of tile identifiers to
   --  another set of identifiers.
   --  Proxied tiles can be automatically replaced in TileMapLayer nodes using the editor.
   procedure Set_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer;
      Source_To        : Integer;
      Coords_To        : Godot.Vector2i;
      Alternative_To   : Integer);

   --  Returns the alternative-level proxy for the given identifiers. The returned array contains the three
   --  proxies' target identifiers (source ID, atlas coordinate ID, and alternative tile ID).
   --  If the TileSet has no proxy for the given identifiers, returns an empty Array.
   function Get_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) return Godot.GArray;

   --  Returns if there is an alternative-level proxy for the given identifiers.
   function Has_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) return Boolean;

   --  Removes an alternative-level proxy for the given identifiers.
   procedure Remove_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer);

   --  According to the configured proxies, maps the provided identifiers to a new set of identifiers. The source
   --  ID, atlas coordinates ID and alternative tile ID are returned as a 3 elements Array.
   --  This function first look for matching alternative-level proxies, then coordinates-level proxies, then
   --  source-level proxies.
   --  If no proxy corresponding to provided identifiers are found, returns the same values the ones used as
   --  arguments.
   function Map_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) return Godot.GArray;

   --  Clears tile proxies pointing to invalid tiles.
   procedure Cleanup_Invalid_Tile_Proxies (Self : Godot.TileSet.TileSet);

   --  Clears all tile proxies.
   procedure Clear_Tile_Proxies (Self : Godot.TileSet.TileSet);

   --  Adds a TileMapPattern to be stored in the TileSet resource. If provided, insert it at the given Index.
   function Add_Pattern
     (Self    : Godot.TileSet.TileSet;
      Pattern : Godot.TileMapPattern.TileMapPattern'Class;
      Index   : Integer := -1) return Integer;

   --  Returns the TileMapPattern at the given Index.
   function Get_Pattern
     (Self  : Godot.TileSet.TileSet;
      Index : Integer := -1) return Godot.TileMapPattern.TileMapPattern'Class;

   --  Remove the TileMapPattern at the given index.
   procedure Remove_Pattern (Self : Godot.TileSet.TileSet; Index : Integer);

   --  Returns the number of TileMapPattern this tile set handles.
   function Get_Patterns_Count (Self : Godot.TileSet.TileSet) return Integer;

   --  Make Extended, an Ada type derived from TileSet, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileSet.TileSet with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "TileSet", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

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
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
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
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TileSet;
