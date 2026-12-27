--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node2D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.TileData;
limited with Godot.TileMapPattern;
limited with Godot.TileSet;

package Godot.TileMap is

   --  Node for 2D tile-based maps.
   --
   --  Node for 2D tile-based maps. Tilemaps use a TileSet which contain a list of tiles which are used to create
   --  grid-based maps. A TileMap may have several layers, layouting tiles on top of each other.
   --  For performance reasons, all TileMap updates are batched at the end of a frame. Notably, this means that
   --  scene tiles from a TileSetScenesCollectionSource may be initialized after their parent. This is only
   --  queued when inside the scene tree.
   --  To force an update earlier on, call Update_Internals.
   --  Note: For performance and compatibility reasons, the coordinates serialized by TileMap are limited to
   --  16-bit signed integers, i.e. the range for X and Y coordinates is from -32768 to 32767. When saving tile
   --  data, tiles outside this range are wrapped.
   type TileMap is new Godot.Node2D.Node2D with null record;

   type VisibilityMode is
      --  Use the debug settings to determine visibility.
     (VISIBILITY_MODE_DEFAULT,
      --  Always show.
      VISIBILITY_MODE_FORCE_SHOW,
      --  Always hide.
      VISIBILITY_MODE_FORCE_HIDE);
   for VisibilityMode use
     (VISIBILITY_MODE_DEFAULT => 0,
      VISIBILITY_MODE_FORCE_SHOW => 1,
      VISIBILITY_MODE_FORCE_HIDE => 2);
   for VisibilityMode'Size use 64;

   --  A new TileMap, like TileMap.new () in GDScript.
   function Create return TileMap'Class;

   --  Assigns Map as a NavigationServer2D navigation map for the specified TileMap layer Layer.
   procedure Set_Navigation_Map
     (Self  : Godot.TileMap.TileMap;
      Layer : Integer;
      Map   : Godot.RID);

   --  Returns the RID of the NavigationServer2D navigation map assigned to the specified TileMap layer Layer.
   function Get_Navigation_Map (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.RID;

   --  Forces the TileMap and the layer Layer to update.
   procedure Force_Update (Self : Godot.TileMap.TileMap; Layer : Integer := -1);

   --  The TileSet used by this TileMap. The textures, collisions, and additional behavior of all available tiles
   --  are stored here.
   procedure Set_Tileset (Self : Godot.TileMap.TileMap; Tileset_Value : Godot.TileSet.TileSet'Class);

   --  The TileSet used by this TileMap. The textures, collisions, and additional behavior of all available tiles
   --  are stored here.
   function Get_Tileset (Self : Godot.TileMap.TileMap) return Godot.TileSet.TileSet'Class;

   --  The TileMap's quadrant size. A quadrant is a group of tiles to be drawn together on a single canvas item,
   --  for optimization purposes. rendering_quadrant_size defines the length of a square's side, in the map's
   --  coordinate system, that forms the quadrant. Thus, the default quadrant size groups together 16 * 16 = 256
   --  tiles.
   --  The quadrant size does not apply on Y-sorted layers, as tiles are grouped by Y position instead in that
   --  case.
   --  Note: As quadrants are created according to the map's coordinate system, the quadrant's "square shape"
   --  might not look like square in the TileMap's local coordinate system.
   procedure Set_Rendering_Quadrant_Size (Self : Godot.TileMap.TileMap; Size : Integer);

   --  The TileMap's quadrant size. A quadrant is a group of tiles to be drawn together on a single canvas item,
   --  for optimization purposes. rendering_quadrant_size defines the length of a square's side, in the map's
   --  coordinate system, that forms the quadrant. Thus, the default quadrant size groups together 16 * 16 = 256
   --  tiles.
   --  The quadrant size does not apply on Y-sorted layers, as tiles are grouped by Y position instead in that
   --  case.
   --  Note: As quadrants are created according to the map's coordinate system, the quadrant's "square shape"
   --  might not look like square in the TileMap's local coordinate system.
   function Get_Rendering_Quadrant_Size (Self : Godot.TileMap.TileMap) return Integer;

   --  Returns the number of layers in the TileMap.
   function Get_Layers_Count (Self : Godot.TileMap.TileMap) return Integer;

   --  Adds a layer at the given position To_Position in the array. If To_Position is negative, the position is
   --  counted from the end, with -1 adding the layer at the end of the array.
   procedure Add_Layer (Self : Godot.TileMap.TileMap; To_Position : Integer);

   --  Moves the layer at index Layer to the given position To_Position in the array.
   procedure Move_Layer
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      To_Position : Integer);

   --  Removes the layer at index Layer.
   procedure Remove_Layer (Self : Godot.TileMap.TileMap; Layer : Integer);

   --  Sets a layer's name. This is mostly useful in the editor.
   --  If Layer is negative, the layers are accessed from the last one.
   procedure Set_Layer_Name
     (Self  : Godot.TileMap.TileMap;
      Layer : Integer;
      Name  : Godot.GString);

   --  Returns a TileMap layer's name.
   --  If Layer is negative, the layers are accessed from the last one.
   function Get_Layer_Name (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.GString;

   --  Enables or disables the layer Layer. A disabled layer is not processed at all (no rendering, no physics,
   --  etc.).
   --  If Layer is negative, the layers are accessed from the last one.
   procedure Set_Layer_Enabled
     (Self    : Godot.TileMap.TileMap;
      Layer   : Integer;
      Enabled : Boolean);

   --  Returns if a layer is enabled.
   --  If Layer is negative, the layers are accessed from the last one.
   function Is_Layer_Enabled (Self : Godot.TileMap.TileMap; Layer : Integer) return Boolean;

   --  Sets a layer's color. It will be multiplied by tile's color and TileMap's modulate.
   --  If Layer is negative, the layers are accessed from the last one.
   procedure Set_Layer_Modulate
     (Self     : Godot.TileMap.TileMap;
      Layer    : Integer;
      Modulate : Godot.Color);

   --  Returns a TileMap layer's modulate.
   --  If Layer is negative, the layers are accessed from the last one.
   function Get_Layer_Modulate (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.Color;

   --  Enables or disables a layer's Y-sorting. If a layer is Y-sorted, the layer will behave as a CanvasItem
   --  node where each of its tile gets Y-sorted.
   --  Y-sorted layers should usually be on different Z-index values than not Y-sorted layers, otherwise, each of
   --  those layer will be Y-sorted as whole with the Y-sorted one. This is usually an undesired behavior.
   --  If Layer is negative, the layers are accessed from the last one.
   procedure Set_Layer_Y_Sort_Enabled
     (Self           : Godot.TileMap.TileMap;
      Layer          : Integer;
      Y_Sort_Enabled : Boolean);

   --  Returns if a layer Y-sorts its tiles.
   --  If Layer is negative, the layers are accessed from the last one.
   function Is_Layer_Y_Sort_Enabled (Self : Godot.TileMap.TileMap; Layer : Integer) return Boolean;

   --  Sets a layer's Y-sort origin value. This Y-sort origin value is added to each tile's Y-sort origin value.
   --  This allows, for example, to fake a different height level on each layer. This can be useful for top-down
   --  view games.
   --  If Layer is negative, the layers are accessed from the last one.
   procedure Set_Layer_Y_Sort_Origin
     (Self          : Godot.TileMap.TileMap;
      Layer         : Integer;
      Y_Sort_Origin : Integer);

   --  Returns a TileMap layer's Y sort origin.
   --  If Layer is negative, the layers are accessed from the last one.
   function Get_Layer_Y_Sort_Origin (Self : Godot.TileMap.TileMap; Layer : Integer) return Integer;

   --  Sets a layers Z-index value. This Z-index is added to each tile's Z-index value.
   --  If Layer is negative, the layers are accessed from the last one.
   procedure Set_Layer_Z_Index
     (Self    : Godot.TileMap.TileMap;
      Layer   : Integer;
      Z_Index : Integer);

   --  Returns a TileMap layer's Z-index value.
   --  If Layer is negative, the layers are accessed from the last one.
   function Get_Layer_Z_Index (Self : Godot.TileMap.TileMap; Layer : Integer) return Integer;

   --  Enables or disables a layer's built-in navigation regions generation. Disable this if you need to bake
   --  navigation regions from a TileMap using a NavigationRegion2D node.
   procedure Set_Layer_Navigation_Enabled
     (Self    : Godot.TileMap.TileMap;
      Layer   : Integer;
      Enabled : Boolean);

   --  Returns if a layer's built-in navigation regions generation is enabled.
   function Is_Layer_Navigation_Enabled (Self : Godot.TileMap.TileMap; Layer : Integer) return Boolean;

   --  Assigns Map as a NavigationServer2D navigation map for the specified TileMap layer Layer.
   --  By default the TileMap uses the default World2D navigation map for the first TileMap layer. For each
   --  additional TileMap layer a new navigation map is created for the additional layer.
   --  In order to make NavigationAgent2D switch between TileMap layer navigation maps use
   --  NavigationAgent2D.Set_Navigation_Map with the navigation map received from Get_Layer_Navigation_Map.
   --  If Layer is negative, the layers are accessed from the last one.
   procedure Set_Layer_Navigation_Map
     (Self  : Godot.TileMap.TileMap;
      Layer : Integer;
      Map   : Godot.RID);

   --  Returns the RID of the NavigationServer2D navigation map assigned to the specified TileMap layer Layer.
   --  By default the TileMap uses the default World2D navigation map for the first TileMap layer. For each
   --  additional TileMap layer a new navigation map is created for the additional layer.
   --  In order to make NavigationAgent2D switch between TileMap layer navigation maps use
   --  NavigationAgent2D.Set_Navigation_Map with the navigation map received from Get_Layer_Navigation_Map.
   --  If Layer is negative, the layers are accessed from the last one.
   function Get_Layer_Navigation_Map (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.RID;

   --  If enabled, the TileMap will see its collisions synced to the physics tick and change its collision type
   --  from static to kinematic. This is required to create TileMap-based moving platform.
   --  Note: Enabling collision_animatable may have a small performance impact, only do it if the TileMap is
   --  moving and has colliding tiles.
   procedure Set_Collision_Animatable (Self : Godot.TileMap.TileMap; Enabled : Boolean);

   --  If enabled, the TileMap will see its collisions synced to the physics tick and change its collision type
   --  from static to kinematic. This is required to create TileMap-based moving platform.
   --  Note: Enabling collision_animatable may have a small performance impact, only do it if the TileMap is
   --  moving and has colliding tiles.
   function Is_Collision_Animatable (Self : Godot.TileMap.TileMap) return Boolean;

   --  Show or hide the TileMap's collision shapes. If set to VISIBILITY_MODE_DEFAULT, this depends on the show
   --  collision debug settings.
   procedure Set_Collision_Visibility_Mode
     (Self                      : Godot.TileMap.TileMap;
      Collision_Visibility_Mode : Godot.TileMap.VisibilityMode);

   --  Show or hide the TileMap's collision shapes. If set to VISIBILITY_MODE_DEFAULT, this depends on the show
   --  collision debug settings.
   function Get_Collision_Visibility_Mode (Self : Godot.TileMap.TileMap) return Godot.TileMap.VisibilityMode;

   --  Show or hide the TileMap's navigation meshes. If set to VISIBILITY_MODE_DEFAULT, this depends on the show
   --  navigation debug settings.
   procedure Set_Navigation_Visibility_Mode
     (Self                       : Godot.TileMap.TileMap;
      Navigation_Visibility_Mode : Godot.TileMap.VisibilityMode);

   --  Show or hide the TileMap's navigation meshes. If set to VISIBILITY_MODE_DEFAULT, this depends on the show
   --  navigation debug settings.
   function Get_Navigation_Visibility_Mode (Self : Godot.TileMap.TileMap) return Godot.TileMap.VisibilityMode;

   --  Sets the tile identifiers for the cell on layer Layer at coordinates Coords. Each tile of the TileSet is
   --  identified using three parts:
   --  - The source identifier Source_Id identifies a TileSetSource identifier. See TileSet.Set_Source_Id,
   --  - The atlas coordinates identifier Atlas_Coords identifies a tile coordinates in the atlas (if the source
   --  is a TileSetAtlasSource). For TileSetScenesCollectionSource it should always be Vector2i(0, 0)),
   --  - The alternative tile identifier Alternative_Tile identifies a tile alternative in the atlas (if the
   --  source is a TileSetAtlasSource), and the scene for a TileSetScenesCollectionSource.
   --  If Source_Id is set to -1, Atlas_Coords to Vector2i(-1, -1) or Alternative_Tile to -1, the cell will be
   --  erased. An erased cell gets all its identifiers automatically set to their respective invalid values,
   --  namely -1, Vector2i(-1, -1) and -1.
   --  If Layer is negative, the layers are accessed from the last one.
   procedure Set_Cell
     (Self             : Godot.TileMap.TileMap;
      Layer            : Integer;
      Coords           : Godot.Vector2i;
      Source_Id        : Integer := -1;
      Atlas_Coords     : Godot.Vector2i := Godot.Vector2i'(-1, -1);
      Alternative_Tile : Integer := 0);

   --  Erases the cell on layer Layer at coordinates Coords.
   --  If Layer is negative, the layers are accessed from the last one.
   procedure Erase_Cell
     (Self   : Godot.TileMap.TileMap;
      Layer  : Integer;
      Coords : Godot.Vector2i);

   --  Returns the tile source ID of the cell on layer Layer at coordinates Coords. Returns -1 if the cell does
   --  not exist.
   --  If Use_Proxies is false, ignores the TileSet's tile proxies, returning the raw source identifier. See
   --  TileSet.Map_Tile_Proxy.
   --  If Layer is negative, the layers are accessed from the last one.
   function Get_Cell_Source_Id
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Integer;

   --  Returns the tile atlas coordinates ID of the cell on layer Layer at coordinates Coords. Returns
   --  Vector2i(-1, -1) if the cell does not exist.
   --  If Use_Proxies is false, ignores the TileSet's tile proxies, returning the raw atlas coordinate
   --  identifier. See TileSet.Map_Tile_Proxy.
   --  If Layer is negative, the layers are accessed from the last one.
   function Get_Cell_Atlas_Coords
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Godot.Vector2i;

   --  Returns the tile alternative ID of the cell on layer Layer at Coords.
   --  If Use_Proxies is false, ignores the TileSet's tile proxies, returning the raw alternative identifier. See
   --  TileSet.Map_Tile_Proxy.
   --  If Layer is negative, the layers are accessed from the last one.
   function Get_Cell_Alternative_Tile
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Integer;

   --  Returns the TileData object associated with the given cell, or null if the cell does not exist or is not a
   --  TileSetAtlasSource.
   --  If Layer is negative, the layers are accessed from the last one.
   --
   --    func get_clicked_tile_power():
   --        var clicked_cell = tile_map.local_to_map(tile_map.get_local_mouse_position())
   --        var data = tile_map.get_cell_tile_data(0, clicked_cell)
   --        if data:
   --            return data.get_custom_data("power")
   --        else:
   --            return 0
   --
   --  If Use_Proxies is false, ignores the TileSet's tile proxies. See TileSet.Map_Tile_Proxy.
   function Get_Cell_Tile_Data
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Godot.TileData.TileData'Class;

   --  Returns true if the cell on layer Layer at coordinates Coords is flipped horizontally. The result is valid
   --  only for atlas sources.
   function Is_Cell_Flipped_H
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Boolean;

   --  Returns true if the cell on layer Layer at coordinates Coords is flipped vertically. The result is valid
   --  only for atlas sources.
   function Is_Cell_Flipped_V
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Boolean;

   --  Returns true if the cell on layer Layer at coordinates Coords is transposed. The result is valid only for
   --  atlas sources.
   function Is_Cell_Transposed
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Boolean;

   --  Returns the coordinates of the tile for given physics body RID. Such RID can be retrieved from
   --  KinematicCollision2D.Get_Collider_Rid, when colliding with a tile.
   function Get_Coords_For_Body_Rid (Self : Godot.TileMap.TileMap; Body_Value : Godot.RID) return Godot.Vector2i;

   --  Returns the tilemap layer of the tile for given physics body RID. Such RID can be retrieved from
   --  KinematicCollision2D.Get_Collider_Rid, when colliding with a tile.
   function Get_Layer_For_Body_Rid (Self : Godot.TileMap.TileMap; Body_Value : Godot.RID) return Integer;

   --  Creates a new TileMapPattern from the given layer and set of cells.
   --  If Layer is negative, the layers are accessed from the last one.
   --  Godot types: Coords_Array is Array[Vector2i].
   function Get_Pattern
     (Self         : Godot.TileMap.TileMap;
      Layer        : Integer;
      Coords_Array : Godot.GArray) return Godot.TileMapPattern.TileMapPattern'Class;

   --  Returns for the given coordinate Coords_In_Pattern in a TileMapPattern the corresponding cell coordinates
   --  if the pattern was pasted at the Position_In_Tilemap coordinates (see Set_Pattern). This mapping is
   --  required as in half-offset tile shapes, the mapping might not work by calculating position_in_tile_map +
   --  coords_in_pattern.
   function Map_Pattern
     (Self                : Godot.TileMap.TileMap;
      Position_In_Tilemap : Godot.Vector2i;
      Coords_In_Pattern   : Godot.Vector2i;
      Pattern             : Godot.TileMapPattern.TileMapPattern'Class) return Godot.Vector2i;

   --  Paste the given TileMapPattern at the given Position and Layer in the tile map.
   --  If Layer is negative, the layers are accessed from the last one.
   procedure Set_Pattern
     (Self     : Godot.TileMap.TileMap;
      Layer    : Integer;
      Position : Godot.Vector2i;
      Pattern  : Godot.TileMapPattern.TileMapPattern'Class);

   --  Update all the cells in the Cells coordinates array so that they use the given Terrain for the given
   --  Terrain_Set. If an updated cell has the same terrain as one of its neighboring cells, this function tries
   --  to join the two. This function might update neighboring tiles if needed to create correct terrain
   --  transitions.
   --  If Ignore_Empty_Terrains is true, empty terrains will be ignored when trying to find the best fitting tile
   --  for the given terrain constraints.
   --  If Layer is negative, the layers are accessed from the last one.
   --  Note: To work correctly, this method requires the TileMap's TileSet to have terrains set up with all
   --  required terrain combinations. Otherwise, it may produce unexpected results.
   --  Godot types: Cells is Array[Vector2i].
   procedure Set_Cells_Terrain_Connect
     (Self                  : Godot.TileMap.TileMap;
      Layer                 : Integer;
      Cells                 : Godot.GArray;
      Terrain_Set           : Integer;
      Terrain               : Integer;
      Ignore_Empty_Terrains : Boolean := True);

   --  Update all the cells in the Path coordinates array so that they use the given Terrain for the given
   --  Terrain_Set. The function will also connect two successive cell in the path with the same terrain. This
   --  function might update neighboring tiles if needed to create correct terrain transitions.
   --  If Ignore_Empty_Terrains is true, empty terrains will be ignored when trying to find the best fitting tile
   --  for the given terrain constraints.
   --  If Layer is negative, the layers are accessed from the last one.
   --  Note: To work correctly, this method requires the TileMap's TileSet to have terrains set up with all
   --  required terrain combinations. Otherwise, it may produce unexpected results.
   --  Godot types: Path is Array[Vector2i].
   procedure Set_Cells_Terrain_Path
     (Self                  : Godot.TileMap.TileMap;
      Layer                 : Integer;
      Path                  : Godot.GArray;
      Terrain_Set           : Integer;
      Terrain               : Integer;
      Ignore_Empty_Terrains : Boolean := True);

   --  Clears cells that do not exist in the tileset.
   procedure Fix_Invalid_Tiles (Self : Godot.TileMap.TileMap);

   --  Clears all cells on the given layer.
   --  If Layer is negative, the layers are accessed from the last one.
   procedure Clear_Layer (Self : Godot.TileMap.TileMap; Layer : Integer);

   --  Clears all cells.
   procedure Clear (Self : Godot.TileMap.TileMap);

   --  Triggers a direct update of the TileMap. Usually, calling this function is not needed, as TileMap node
   --  updates automatically when one of its properties or cells is modified.
   --  However, for performance reasons, those updates are batched and delayed to the end of the frame. Calling
   --  this function will force the TileMap to update right away instead.
   --  Warning: Updating the TileMap is computationally expensive and may impact performance. Try to limit the
   --  number of updates and how many tiles they impact.
   procedure Update_Internals (Self : Godot.TileMap.TileMap);

   --  Notifies the TileMap node that calls to Use_Tile_Data_Runtime_Update or Tile_Data_Runtime_Update will lead
   --  to different results. This will thus trigger a TileMap update.
   --  If Layer is provided, only notifies changes for the given layer. Providing the Layer argument (when
   --  applicable) is usually preferred for performance reasons.
   --  Warning: Updating the TileMap is computationally expensive and may impact performance. Try to limit the
   --  number of calls to this function to avoid unnecessary update.
   --  Note: This does not trigger a direct update of the TileMap, the update will be done at the end of the
   --  frame as usual (unless you call Update_Internals).
   procedure Notify_Runtime_Tile_Data_Update (Self : Godot.TileMap.TileMap; Layer : Integer := -1);

   --  Returns the list of all neighbourings cells to the one at Coords.
   --  Godot types: the result is Array[Vector2i].
   function Get_Surrounding_Cells (Self : Godot.TileMap.TileMap; Coords : Godot.Vector2i) return Godot.GArray;

   --  Returns a Vector2i array with the positions of all cells containing a tile in the given layer. A cell is
   --  considered empty if its source identifier equals -1, its atlas coordinates identifiers is Vector2(-1, -1)
   --  and its alternative identifier is -1.
   --  If Layer is negative, the layers are accessed from the last one.
   --  Godot types: the result is Array[Vector2i].
   function Get_Used_Cells (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.GArray;

   --  Returns a Vector2i array with the positions of all cells containing a tile in the given layer. Tiles may
   --  be filtered according to their source (Source_Id), their atlas coordinates (Atlas_Coords) or alternative
   --  id (Alternative_Tile).
   --  If a parameter has its value set to the default one, this parameter is not used to filter a cell. Thus, if
   --  all parameters have their respective default value, this method returns the same result as Get_Used_Cells.
   --  A cell is considered empty if its source identifier equals -1, its atlas coordinates identifiers is
   --  Vector2(-1, -1) and its alternative identifier is -1.
   --  If Layer is negative, the layers are accessed from the last one.
   --  Godot types: the result is Array[Vector2i].
   function Get_Used_Cells_By_Id
     (Self             : Godot.TileMap.TileMap;
      Layer            : Integer;
      Source_Id        : Integer := -1;
      Atlas_Coords     : Godot.Vector2i := Godot.Vector2i'(-1, -1);
      Alternative_Tile : Integer := -1) return Godot.GArray;

   --  Returns a rectangle enclosing the used (non-empty) tiles of the map, including all layers.
   function Get_Used_Rect (Self : Godot.TileMap.TileMap) return Godot.Rect2i;

   --  Returns the centered position of a cell in the TileMap's local coordinate space. To convert the returned
   --  value into global coordinates, use Node2D.To_Global. See also Local_To_Map.
   --  Note: This may not correspond to the visual position of the tile, i.e. it ignores the
   --  TileData.texture_origin property of individual tiles.
   function Map_To_Local (Self : Godot.TileMap.TileMap; Map_Position : Godot.Vector2i) return Godot.Vector2;

   --  Returns the map coordinates of the cell containing the given Local_Position. If Local_Position is in
   --  global coordinates, consider using Node2D.To_Local before passing it to this method. See also
   --  Map_To_Local.
   function Local_To_Map (Self : Godot.TileMap.TileMap; Local_Position : Godot.Vector2) return Godot.Vector2i;

   --  Returns the neighboring cell to the one at coordinates Coords, identified by the Neighbor direction. This
   --  method takes into account the different layouts a TileMap can take.
   function Get_Neighbor_Cell
     (Self     : Godot.TileMap.TileMap;
      Coords   : Godot.Vector2i;
      Neighbor : Godot.TileSet.CellNeighbor) return Godot.Vector2i;

   --  Make Extended, an Ada type derived from TileMap, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileMap.TileMap with private;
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
      --  Should return true if the tile at coordinates Coords on layer Layer requires a runtime update.
      --  Warning: Make sure this function only return true when needed. Any tile processed at runtime without
      --  a need for it will imply a significant performance penalty.
      --  Note: If the result of this function should changed, use Notify_Runtime_Tile_Data_Update to notify
      --  the TileMap it needs an update.
      Use_Tile_Data_Runtime_Update :
        access function
          (Self   : in out Extended;
           Layer  : Integer;
           Coords : Godot.Vector2i)
          return Boolean := null;
      --  Called with a TileData object about to be used internally by the TileMap, allowing its modification
      --  at runtime.
      --  This method is only called if Use_Tile_Data_Runtime_Update is implemented and returns true for the
      --  given tile Coords and Layer.
      --  Warning: The Tile_Data object's sub-resources are the same as the one in the TileSet. Modifying them
      --  might impact the whole TileSet. Instead, make sure to duplicate those resources.
      --  Note: If the properties of Tile_Data object should change over time, use
      --  Notify_Runtime_Tile_Data_Update to notify the TileMap it needs an update.
      Tile_Data_Runtime_Update :
        access procedure
          (Self      : in out Extended;
           Layer     : Integer;
           Coords    : Godot.Vector2i;
           Tile_Data : Godot.TileData.TileData'Class) := null;
      --  Called when CanvasItem has been requested to redraw (after Queue_Redraw is called, either manually
      --  or by the engine). (Godot's _draw; in full: Godot.CanvasItem.Extension)
      Draw :
        access procedure
          (Self : in out Extended) := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "TileMap", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TileMap;
