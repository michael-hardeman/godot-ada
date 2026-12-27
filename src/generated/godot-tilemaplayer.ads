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

package Godot.TileMapLayer is

   --  Node for 2D tile-based maps.
   --
   --  Node for 2D tile-based maps. A TileMapLayer uses a TileSet which contain a list of tiles which are used to
   --  create grid-based maps. Unlike the TileMap node, which is deprecated, TileMapLayer has only one layer of
   --  tiles. You can use several TileMapLayer to achieve the same result as a TileMap node.
   --  For performance reasons, all TileMap updates are batched at the end of a frame. Notably, this means that
   --  scene tiles from a TileSetScenesCollectionSource are initialized after their parent. This is only queued
   --  when inside the scene tree.
   --  To force an update earlier on, call Update_Internals.
   --  Note: For performance and compatibility reasons, the coordinates serialized by TileMapLayer are limited to
   --  16-bit signed integers, i.e. the range for X and Y coordinates is from -32768 to 32767. When saving tile
   --  data, tiles outside this range are wrapped.
   type TileMapLayer is new Godot.Node2D.Node2D with null record;

   type DebugVisibilityMode is
      --  Hide the collisions or navigation debug shapes in the editor, and use the debug settings to
      --  determine their visibility in game (i.e. SceneTree.debug_collisions_hint or
      --  SceneTree.debug_navigation_hint).
     (DEBUG_VISIBILITY_MODE_DEFAULT,
      --  Always show the collisions or navigation debug shapes.
      DEBUG_VISIBILITY_MODE_FORCE_SHOW,
      --  Always hide the collisions or navigation debug shapes.
      DEBUG_VISIBILITY_MODE_FORCE_HIDE);
   for DebugVisibilityMode use
     (DEBUG_VISIBILITY_MODE_DEFAULT => 0,
      DEBUG_VISIBILITY_MODE_FORCE_SHOW => 1,
      DEBUG_VISIBILITY_MODE_FORCE_HIDE => 2);
   for DebugVisibilityMode'Size use 64;

   --  A new TileMapLayer, like TileMapLayer.new () in GDScript.
   function Create return TileMapLayer'Class;

   --  Sets the tile identifiers for the cell at coordinates Coords. Each tile of the TileSet is identified using
   --  three parts:
   --  - The source identifier Source_Id identifies a TileSetSource identifier. See TileSet.Set_Source_Id,
   --  - The atlas coordinate identifier Atlas_Coords identifies a tile coordinates in the atlas (if the source
   --  is a TileSetAtlasSource). For TileSetScenesCollectionSource it should always be Vector2i(0, 0),
   --  - The alternative tile identifier Alternative_Tile identifies a tile alternative in the atlas (if the
   --  source is a TileSetAtlasSource), and the scene for a TileSetScenesCollectionSource.
   --  If Source_Id is set to -1, Atlas_Coords to Vector2i(-1, -1), or Alternative_Tile to -1, the cell will be
   --  erased. An erased cell gets all its identifiers automatically set to their respective invalid values,
   --  namely -1, Vector2i(-1, -1) and -1.
   procedure Set_Cell
     (Self             : Godot.TileMapLayer.TileMapLayer;
      Coords           : Godot.Vector2i;
      Source_Id        : Integer := -1;
      Atlas_Coords     : Godot.Vector2i := Godot.Vector2i'(-1, -1);
      Alternative_Tile : Integer := 0);

   --  Erases the cell at coordinates Coords.
   procedure Erase_Cell (Self : Godot.TileMapLayer.TileMapLayer; Coords : Godot.Vector2i);

   --  Clears cells containing tiles that do not exist in the tile_set.
   procedure Fix_Invalid_Tiles (Self : Godot.TileMapLayer.TileMapLayer);

   --  Clears all cells.
   procedure Clear (Self : Godot.TileMapLayer.TileMapLayer);

   --  Returns the tile source ID of the cell at coordinates Coords. Returns -1 if the cell does not exist.
   function Get_Cell_Source_Id (Self : Godot.TileMapLayer.TileMapLayer; Coords : Godot.Vector2i) return Integer;

   --  Returns the tile atlas coordinates ID of the cell at coordinates Coords. Returns Vector2i(-1, -1) if the
   --  cell does not exist.
   function Get_Cell_Atlas_Coords
     (Self   : Godot.TileMapLayer.TileMapLayer;
      Coords : Godot.Vector2i) return Godot.Vector2i;

   --  Returns the tile alternative ID of the cell at coordinates Coords.
   function Get_Cell_Alternative_Tile
     (Self   : Godot.TileMapLayer.TileMapLayer;
      Coords : Godot.Vector2i) return Integer;

   --  Returns the TileData object associated with the given cell, or null if the cell does not exist or is not a
   --  TileSetAtlasSource.
   --
   --    func get_clicked_tile_power():
   --        var clicked_cell = tile_map_layer.local_to_map(tile_map_layer.get_local_mouse_position())
   --        var data = tile_map_layer.get_cell_tile_data(clicked_cell)
   --        if data:
   --            return data.get_custom_data("power")
   --        else:
   --            return 0
   function Get_Cell_Tile_Data
     (Self   : Godot.TileMapLayer.TileMapLayer;
      Coords : Godot.Vector2i) return Godot.TileData.TileData'Class;

   --  Returns true if the cell at coordinates Coords is flipped horizontally. The result is valid only for atlas
   --  sources.
   function Is_Cell_Flipped_H (Self : Godot.TileMapLayer.TileMapLayer; Coords : Godot.Vector2i) return Boolean;

   --  Returns true if the cell at coordinates Coords is flipped vertically. The result is valid only for atlas
   --  sources.
   function Is_Cell_Flipped_V (Self : Godot.TileMapLayer.TileMapLayer; Coords : Godot.Vector2i) return Boolean;

   --  Returns true if the cell at coordinates Coords is transposed. The result is valid only for atlas sources.
   function Is_Cell_Transposed (Self : Godot.TileMapLayer.TileMapLayer; Coords : Godot.Vector2i) return Boolean;

   --  Returns a Vector2i array with the positions of all cells containing a tile. A cell is considered empty if
   --  its source identifier equals -1, its atlas coordinate identifier is Vector2(-1, -1) and its alternative
   --  identifier is -1.
   --  Godot types: the result is Array[Vector2i].
   function Get_Used_Cells (Self : Godot.TileMapLayer.TileMapLayer) return Godot.GArray;

   --  Returns a Vector2i array with the positions of all cells containing a tile. Tiles may be filtered
   --  according to their source (Source_Id), their atlas coordinates (Atlas_Coords), or alternative id
   --  (Alternative_Tile).
   --  If a parameter has its value set to the default one, this parameter is not used to filter a cell. Thus, if
   --  all parameters have their respective default values, this method returns the same result as
   --  Get_Used_Cells.
   --  A cell is considered empty if its source identifier equals -1, its atlas coordinate identifier is
   --  Vector2(-1, -1) and its alternative identifier is -1.
   --  Godot types: the result is Array[Vector2i].
   function Get_Used_Cells_By_Id
     (Self             : Godot.TileMapLayer.TileMapLayer;
      Source_Id        : Integer := -1;
      Atlas_Coords     : Godot.Vector2i := Godot.Vector2i'(-1, -1);
      Alternative_Tile : Integer := -1) return Godot.GArray;

   --  Returns a rectangle enclosing the used (non-empty) tiles of the map.
   function Get_Used_Rect (Self : Godot.TileMapLayer.TileMapLayer) return Godot.Rect2i;

   --  Creates and returns a new TileMapPattern from the given array of cells. See also Set_Pattern.
   --  Godot types: Coords_Array is Array[Vector2i].
   function Get_Pattern
     (Self         : Godot.TileMapLayer.TileMapLayer;
      Coords_Array : Godot.GArray) return Godot.TileMapPattern.TileMapPattern'Class;

   --  Pastes the TileMapPattern at the given Position in the tile map. See also Get_Pattern.
   procedure Set_Pattern
     (Self     : Godot.TileMapLayer.TileMapLayer;
      Position : Godot.Vector2i;
      Pattern  : Godot.TileMapPattern.TileMapPattern'Class);

   --  Update all the cells in the Cells coordinates array so that they use the given Terrain for the given
   --  Terrain_Set. If an updated cell has the same terrain as one of its neighboring cells, this function tries
   --  to join the two. This function might update neighboring tiles if needed to create correct terrain
   --  transitions.
   --  If Ignore_Empty_Terrains is true, empty terrains will be ignored when trying to find the best fitting tile
   --  for the given terrain constraints.
   --  Note: To work correctly, this method requires the TileMapLayer's TileSet to have terrains set up with all
   --  required terrain combinations. Otherwise, it may produce unexpected results.
   --  Godot types: Cells is Array[Vector2i].
   procedure Set_Cells_Terrain_Connect
     (Self                  : Godot.TileMapLayer.TileMapLayer;
      Cells                 : Godot.GArray;
      Terrain_Set           : Integer;
      Terrain               : Integer;
      Ignore_Empty_Terrains : Boolean := True);

   --  Update all the cells in the Path coordinates array so that they use the given Terrain for the given
   --  Terrain_Set. The function will also connect two successive cell in the path with the same terrain. This
   --  function might update neighboring tiles if needed to create correct terrain transitions.
   --  If Ignore_Empty_Terrains is true, empty terrains will be ignored when trying to find the best fitting tile
   --  for the given terrain constraints.
   --  Note: To work correctly, this method requires the TileMapLayer's TileSet to have terrains set up with all
   --  required terrain combinations. Otherwise, it may produce unexpected results.
   --  Godot types: Path is Array[Vector2i].
   procedure Set_Cells_Terrain_Path
     (Self                  : Godot.TileMapLayer.TileMapLayer;
      Path                  : Godot.GArray;
      Terrain_Set           : Integer;
      Terrain               : Integer;
      Ignore_Empty_Terrains : Boolean := True);

   --  Returns whether the provided Body_Value RID belongs to one of this TileMapLayer's cells.
   function Has_Body_Rid (Self : Godot.TileMapLayer.TileMapLayer; Body_Value : Godot.RID) return Boolean;

   --  Returns the coordinates of the physics quadrant (see physics_quadrant_size) for given physics body RID.
   --  Such an RID can be retrieved from KinematicCollision2D.Get_Collider_Rid, when colliding with a tile.
   --  Note: Higher values of physics_quadrant_size will make this function less precise. To get the exact cell
   --  coordinates, you need to set physics_quadrant_size to 1, which disables physics chunking.
   function Get_Coords_For_Body_Rid
     (Self       : Godot.TileMapLayer.TileMapLayer;
      Body_Value : Godot.RID) return Godot.Vector2i;

   --  Triggers a direct update of the TileMapLayer. Usually, calling this function is not needed, as
   --  TileMapLayer node updates automatically when one of its properties or cells is modified.
   --  However, for performance reasons, those updates are batched and delayed to the end of the frame. Calling
   --  this function will force the TileMapLayer to update right away instead.
   --  Warning: Updating the TileMapLayer is computationally expensive and may impact performance. Try to limit
   --  the number of updates and how many tiles they impact.
   procedure Update_Internals (Self : Godot.TileMapLayer.TileMapLayer);

   --  Notifies the TileMapLayer node that calls to Use_Tile_Data_Runtime_Update or Tile_Data_Runtime_Update will
   --  lead to different results. This will thus trigger a TileMapLayer update.
   --  Warning: Updating the TileMapLayer is computationally expensive and may impact performance. Try to limit
   --  the number of calls to this function to avoid unnecessary update.
   --  Note: This does not trigger a direct update of the TileMapLayer, the update will be done at the end of the
   --  frame as usual (unless you call Update_Internals).
   procedure Notify_Runtime_Tile_Data_Update (Self : Godot.TileMapLayer.TileMapLayer);

   --  Returns for the given coordinates Coords_In_Pattern in a TileMapPattern the corresponding cell coordinates
   --  if the pattern was pasted at the Position_In_Tilemap coordinates (see Set_Pattern). This mapping is
   --  required as in half-offset tile shapes, the mapping might not work by calculating position_in_tile_map +
   --  coords_in_pattern.
   function Map_Pattern
     (Self                : Godot.TileMapLayer.TileMapLayer;
      Position_In_Tilemap : Godot.Vector2i;
      Coords_In_Pattern   : Godot.Vector2i;
      Pattern             : Godot.TileMapPattern.TileMapPattern'Class) return Godot.Vector2i;

   --  Returns the list of all neighboring cells to the one at Coords. Any neighboring cell is one that is
   --  touching edges, so for a square cell 4 cells would be returned, for a hexagon 6 cells are returned.
   --  Godot types: the result is Array[Vector2i].
   function Get_Surrounding_Cells
     (Self   : Godot.TileMapLayer.TileMapLayer;
      Coords : Godot.Vector2i) return Godot.GArray;

   --  Returns the neighboring cell to the one at coordinates Coords, identified by the Neighbor direction. This
   --  method takes into account the different layouts a TileMap can take.
   function Get_Neighbor_Cell
     (Self     : Godot.TileMapLayer.TileMapLayer;
      Coords   : Godot.Vector2i;
      Neighbor : Godot.TileSet.CellNeighbor) return Godot.Vector2i;

   --  Returns the centered position of a cell in the TileMapLayer's local coordinate space. To convert the
   --  returned value into global coordinates, use Node2D.To_Global. See also Local_To_Map.
   --  Note: This may not correspond to the visual position of the tile, i.e. it ignores the
   --  TileData.texture_origin property of individual tiles.
   function Map_To_Local (Self : Godot.TileMapLayer.TileMapLayer; Map_Position : Godot.Vector2i) return Godot.Vector2;

   --  Returns the map coordinates of the cell containing the given Local_Position. If Local_Position is in
   --  global coordinates, consider using Node2D.To_Local before passing it to this method. See also
   --  Map_To_Local.
   function Local_To_Map
     (Self           : Godot.TileMapLayer.TileMapLayer;
      Local_Position : Godot.Vector2) return Godot.Vector2i;

   --  The raw tile map data as a byte array.
   procedure Set_Tile_Map_Data_From_Array
     (Self                : Godot.TileMapLayer.TileMapLayer;
      Tile_Map_Layer_Data : Godot.PackedByteArray);

   --  The raw tile map data as a byte array.
   function Get_Tile_Map_Data_As_Array (Self : Godot.TileMapLayer.TileMapLayer) return Godot.PackedByteArray;

   --  If false, disables this TileMapLayer completely (rendering, collision, navigation, scene tiles, etc.)
   procedure Set_Enabled (Self : Godot.TileMapLayer.TileMapLayer; Enabled : Boolean);

   --  If false, disables this TileMapLayer completely (rendering, collision, navigation, scene tiles, etc.)
   function Is_Enabled (Self : Godot.TileMapLayer.TileMapLayer) return Boolean;

   --  The TileSet used by this layer. The textures, collisions, and additional behavior of all available tiles
   --  are stored here.
   procedure Set_Tile_Set (Self : Godot.TileMapLayer.TileMapLayer; Tile_Set : Godot.TileSet.TileSet'Class);

   --  The TileSet used by this layer. The textures, collisions, and additional behavior of all available tiles
   --  are stored here.
   function Get_Tile_Set (Self : Godot.TileMapLayer.TileMapLayer) return Godot.TileSet.TileSet'Class;

   --  This Y-sort origin value is added to each tile's Y-sort origin value. This allows, for example, to fake a
   --  different height level. This can be useful for top-down view games.
   procedure Set_Y_Sort_Origin (Self : Godot.TileMapLayer.TileMapLayer; Y_Sort_Origin : Integer);

   --  This Y-sort origin value is added to each tile's Y-sort origin value. This allows, for example, to fake a
   --  different height level. This can be useful for top-down view games.
   function Get_Y_Sort_Origin (Self : Godot.TileMapLayer.TileMapLayer) return Integer;

   --  If CanvasItem.y_sort_enabled is enabled, setting this to true will reverse the order the tiles are drawn
   --  on the X-axis.
   procedure Set_X_Draw_Order_Reversed (Self : Godot.TileMapLayer.TileMapLayer; X_Draw_Order_Reversed : Boolean);

   --  If CanvasItem.y_sort_enabled is enabled, setting this to true will reverse the order the tiles are drawn
   --  on the X-axis.
   function Is_X_Draw_Order_Reversed (Self : Godot.TileMapLayer.TileMapLayer) return Boolean;

   --  The TileMapLayer's rendering quadrant size. A quadrant is a group of tiles to be drawn together on a
   --  single canvas item, for optimization purposes. rendering_quadrant_size defines the length of a square's
   --  side, in the map's coordinate system, that forms the quadrant. Thus, the default quadrant size groups
   --  together 16 * 16 = 256 tiles.
   --  The quadrant size does not apply on a Y-sorted TileMapLayer, as tiles are grouped by Y position instead in
   --  that case.
   --  Note: As quadrants are created according to the map's coordinate system, the quadrant's "square shape"
   --  might not look like square in the TileMapLayer's local coordinate system.
   procedure Set_Rendering_Quadrant_Size (Self : Godot.TileMapLayer.TileMapLayer; Size : Integer);

   --  The TileMapLayer's rendering quadrant size. A quadrant is a group of tiles to be drawn together on a
   --  single canvas item, for optimization purposes. rendering_quadrant_size defines the length of a square's
   --  side, in the map's coordinate system, that forms the quadrant. Thus, the default quadrant size groups
   --  together 16 * 16 = 256 tiles.
   --  The quadrant size does not apply on a Y-sorted TileMapLayer, as tiles are grouped by Y position instead in
   --  that case.
   --  Note: As quadrants are created according to the map's coordinate system, the quadrant's "square shape"
   --  might not look like square in the TileMapLayer's local coordinate system.
   function Get_Rendering_Quadrant_Size (Self : Godot.TileMapLayer.TileMapLayer) return Integer;

   --  Enable or disable collisions.
   procedure Set_Collision_Enabled (Self : Godot.TileMapLayer.TileMapLayer; Enabled : Boolean);

   --  Enable or disable collisions.
   function Is_Collision_Enabled (Self : Godot.TileMapLayer.TileMapLayer) return Boolean;

   --  If true, this TileMapLayer collision shapes will be instantiated as kinematic bodies. This can be needed
   --  for moving TileMapLayer nodes (i.e. moving platforms).
   procedure Set_Use_Kinematic_Bodies (Self : Godot.TileMapLayer.TileMapLayer; Use_Kinematic_Bodies : Boolean);

   --  If true, this TileMapLayer collision shapes will be instantiated as kinematic bodies. This can be needed
   --  for moving TileMapLayer nodes (i.e. moving platforms).
   function Is_Using_Kinematic_Bodies (Self : Godot.TileMapLayer.TileMapLayer) return Boolean;

   --  Show or hide the TileMapLayer's collision shapes. If set to DEBUG_VISIBILITY_MODE_DEFAULT, this depends on
   --  the show collision debug settings.
   procedure Set_Collision_Visibility_Mode
     (Self            : Godot.TileMapLayer.TileMapLayer;
      Visibility_Mode : Godot.TileMapLayer.DebugVisibilityMode);

   --  Show or hide the TileMapLayer's collision shapes. If set to DEBUG_VISIBILITY_MODE_DEFAULT, this depends on
   --  the show collision debug settings.
   function Get_Collision_Visibility_Mode
     (Self : Godot.TileMapLayer.TileMapLayer) return Godot.TileMapLayer.DebugVisibilityMode;

   --  The TileMapLayer's physics quadrant size. Within a physics quadrant, cells with similar physics properties
   --  are grouped together and their collision shapes get merged. physics_quadrant_size defines the length of a
   --  square's side, in the map's coordinate system, that forms the quadrant. Thus, the default quadrant size
   --  groups together 16 * 16 = 256 tiles.
   --  Note: As quadrants are created according to the map's coordinate system, the quadrant's "square shape"
   --  might not look like square in the TileMapLayer's local coordinate system.
   --  Note: This impacts the value returned by Get_Coords_For_Body_Rid. Higher values will make that function
   --  less precise. To get the exact cell coordinates, you need to set physics_quadrant_size to 1, which
   --  disables physics chunking.
   procedure Set_Physics_Quadrant_Size (Self : Godot.TileMapLayer.TileMapLayer; Size : Integer);

   --  The TileMapLayer's physics quadrant size. Within a physics quadrant, cells with similar physics properties
   --  are grouped together and their collision shapes get merged. physics_quadrant_size defines the length of a
   --  square's side, in the map's coordinate system, that forms the quadrant. Thus, the default quadrant size
   --  groups together 16 * 16 = 256 tiles.
   --  Note: As quadrants are created according to the map's coordinate system, the quadrant's "square shape"
   --  might not look like square in the TileMapLayer's local coordinate system.
   --  Note: This impacts the value returned by Get_Coords_For_Body_Rid. Higher values will make that function
   --  less precise. To get the exact cell coordinates, you need to set physics_quadrant_size to 1, which
   --  disables physics chunking.
   function Get_Physics_Quadrant_Size (Self : Godot.TileMapLayer.TileMapLayer) return Integer;

   --  Enable or disable light occlusion.
   procedure Set_Occlusion_Enabled (Self : Godot.TileMapLayer.TileMapLayer; Enabled : Boolean);

   --  Enable or disable light occlusion.
   function Is_Occlusion_Enabled (Self : Godot.TileMapLayer.TileMapLayer) return Boolean;

   --  If true, navigation regions are enabled.
   procedure Set_Navigation_Enabled (Self : Godot.TileMapLayer.TileMapLayer; Enabled : Boolean);

   --  If true, navigation regions are enabled.
   function Is_Navigation_Enabled (Self : Godot.TileMapLayer.TileMapLayer) return Boolean;

   --  Sets a custom Map as a NavigationServer2D navigation map. If not set, uses the default World2D navigation
   --  map instead.
   procedure Set_Navigation_Map (Self : Godot.TileMapLayer.TileMapLayer; Map : Godot.RID);

   --  Returns the RID of the NavigationServer2D navigation used by this TileMapLayer.
   --  By default this returns the default World2D navigation map, unless a custom map was provided using
   --  Set_Navigation_Map.
   function Get_Navigation_Map (Self : Godot.TileMapLayer.TileMapLayer) return Godot.RID;

   --  Show or hide the TileMapLayer's navigation meshes. If set to DEBUG_VISIBILITY_MODE_DEFAULT, this depends
   --  on the show navigation debug settings.
   procedure Set_Navigation_Visibility_Mode
     (Self            : Godot.TileMapLayer.TileMapLayer;
      Show_Navigation : Godot.TileMapLayer.DebugVisibilityMode);

   --  Show or hide the TileMapLayer's navigation meshes. If set to DEBUG_VISIBILITY_MODE_DEFAULT, this depends
   --  on the show navigation debug settings.
   function Get_Navigation_Visibility_Mode
     (Self : Godot.TileMapLayer.TileMapLayer) return Godot.TileMapLayer.DebugVisibilityMode;

   --  Make Extended, an Ada type derived from TileMapLayer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileMapLayer.TileMapLayer with private;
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
      --  Should return true if the tile at coordinates Coords requires a runtime update.
      --  Warning: Make sure this function only returns true when needed. Any tile processed at runtime
      --  without a need for it will imply a significant performance penalty.
      --  Note: If the result of this function should change, use Notify_Runtime_Tile_Data_Update to notify
      --  the TileMapLayer it needs an update.
      Use_Tile_Data_Runtime_Update :
        access function
          (Self   : in out Extended;
           Coords : Godot.Vector2i)
          return Boolean := null;
      --  Called with a TileData object about to be used internally by the TileMapLayer, allowing its
      --  modification at runtime.
      --  This method is only called if Use_Tile_Data_Runtime_Update is implemented and returns true for the
      --  given tile Coords.
      --  Warning: The Tile_Data object's sub-resources are the same as the one in the TileSet. Modifying them
      --  might impact the whole TileSet. Instead, make sure to duplicate those resources.
      --  Note: If the properties of Tile_Data object should change over time, use
      --  Notify_Runtime_Tile_Data_Update to notify the TileMapLayer it needs an update.
      Tile_Data_Runtime_Update :
        access procedure
          (Self      : in out Extended;
           Coords    : Godot.Vector2i;
           Tile_Data : Godot.TileData.TileData'Class) := null;
      --  Called when this TileMapLayer's cells need an internal update. This update may be caused from
      --  individual cells being modified or by a change in the tile_set (causing all cells to be queued for
      --  an update). The first call to this function is always for initializing all the TileMapLayer's cells.
      --  Coords contains the coordinates of all modified cells, roughly in the order they were modified.
      --  Forced_Cleanup is true when the TileMapLayer's internals should be fully cleaned up. This is the
      --  case when:
      --  - The layer is disabled;
      --  - The layer is not visible;
      --  - tile_set is set to null;
      --  - The node is removed from the tree;
      --  - The node is freed.
      --  Note that any internal update happening while one of these conditions is verified is considered to
      --  be a "cleanup". See also Update_Internals.
      --  Warning: Implementing this method may degrade the TileMapLayer's performance.
      Update_Cells :
        access procedure
          (Self           : in out Extended;
           Coords         : Godot.GArray;
           Forced_Cleanup : Boolean) := null;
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
        (Extended, Name, "TileMapLayer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TileMapLayer;
