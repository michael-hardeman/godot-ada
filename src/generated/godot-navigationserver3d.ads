--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.NavigationMesh;
limited with Godot.NavigationMeshSourceGeometryData3D;
limited with Godot.NavigationPathQueryParameters3D;
limited with Godot.NavigationPathQueryResult3D;
limited with Godot.Node;

package Godot.NavigationServer3D is

   --  A server interface for low-level 3D navigation access.
   --
   --  NavigationServer3D is the server that handles navigation maps, regions, and agents. It does not handle A*
   --  navigation from AStar3D.
   --  Maps are divided into regions, which are composed of navigation meshes. Together, they define the
   --  navigable areas in the 3D world.
   --  Note: Most NavigationServer3D changes take effect after the next physics frame and not immediately. This
   --  includes all changes made to maps, regions, or agents by navigation-related nodes in the scene tree or
   --  made through scripts.
   --  For two regions to be connected to each other, they must share a similar edge. An edge is considered
   --  connected to another if both of its two vertices are at a distance less than edge_connection_margin to the
   --  respective other edge's vertex.
   --  You may assign navigation layers to regions with NavigationServer3D.Region_Set_Navigation_Layers, which
   --  then can be checked upon when requesting a path with NavigationServer3D.Map_Get_Path. This can be used to
   --  allow or deny certain areas for some objects.
   --  To use the collision avoidance system, you may use agents. You can set an agent's target velocity, then
   --  the servers will emit a callback with a modified velocity.
   --  Note: The collision avoidance system ignores regions. Using the modified velocity directly may move an
   --  agent outside of the traversable area. This is a limitation of the collision avoidance system, any more
   --  complex situation may require the use of the physics engine.
   --  This server keeps tracks of any call and executes them during the sync phase. This means that you can
   --  request any change to the map, using any thread, without worrying.
   type NavigationServer3D is new Godot.Object.Object with null record;

   type ProcessInfo is
      --  Constant to get the number of active navigation maps.
     (INFO_ACTIVE_MAPS,
      --  Constant to get the number of active navigation regions.
      INFO_REGION_COUNT,
      --  Constant to get the number of active navigation agents processing avoidance.
      INFO_AGENT_COUNT,
      --  Constant to get the number of active navigation links.
      INFO_LINK_COUNT,
      --  Constant to get the number of navigation mesh polygons.
      INFO_POLYGON_COUNT,
      --  Constant to get the number of navigation mesh polygon edges.
      INFO_EDGE_COUNT,
      --  Constant to get the number of navigation mesh polygon edges that were merged due to edge key
      --  overlap.
      INFO_EDGE_MERGE_COUNT,
      --  Constant to get the number of navigation mesh polygon edges that are considered connected by edge
      --  proximity.
      INFO_EDGE_CONNECTION_COUNT,
      --  Constant to get the number of navigation mesh polygon edges that could not be merged but may be
      --  still connected by edge proximity or with links.
      INFO_EDGE_FREE_COUNT,
      --  Constant to get the number of active navigation obstacles.
      INFO_OBSTACLE_COUNT);
   for ProcessInfo use
     (INFO_ACTIVE_MAPS => 0,
      INFO_REGION_COUNT => 1,
      INFO_AGENT_COUNT => 2,
      INFO_LINK_COUNT => 3,
      INFO_POLYGON_COUNT => 4,
      INFO_EDGE_COUNT => 5,
      INFO_EDGE_MERGE_COUNT => 6,
      INFO_EDGE_CONNECTION_COUNT => 7,
      INFO_EDGE_FREE_COUNT => 8,
      INFO_OBSTACLE_COUNT => 9);
   for ProcessInfo'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return NavigationServer3D;

   --  Returns all created navigation map RIDs on the NavigationServer. This returns both 2D and 3D created
   --  navigation maps as there is technically no distinction between them.
   --  Godot types: the result is Array[RID].
   function Get_Maps (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.GArray;

   --  Create a new map.
   function Map_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID;

   --  Sets the map active.
   procedure Map_Set_Active
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Map    : Godot.RID;
      Active : Boolean);

   --  Returns true if the map is active.
   function Map_Is_Active (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Boolean;

   --  Sets the map up direction.
   procedure Map_Set_Up
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID;
      Up   : Godot.Vector3);

   --  Returns the map's up direction.
   function Map_Get_Up (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Godot.Vector3;

   --  Sets the map cell size used to rasterize the navigation mesh vertices on the XZ plane. Must match with the
   --  cell size of the used navigation meshes.
   procedure Map_Set_Cell_Size
     (Self      : Godot.NavigationServer3D.NavigationServer3D;
      Map       : Godot.RID;
      Cell_Size : Float);

   --  Returns the map cell size used to rasterize the navigation mesh vertices on the XZ plane.
   function Map_Get_Cell_Size (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Float;

   --  Sets the map cell height used to rasterize the navigation mesh vertices on the Y axis. Must match with the
   --  cell height of the used navigation meshes.
   procedure Map_Set_Cell_Height
     (Self        : Godot.NavigationServer3D.NavigationServer3D;
      Map         : Godot.RID;
      Cell_Height : Float);

   --  Returns the map cell height used to rasterize the navigation mesh vertices on the Y axis.
   function Map_Get_Cell_Height (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Float;

   --  Set the map's internal merge rasterizer cell scale used to control merging sensitivity.
   procedure Map_Set_Merge_Rasterizer_Cell_Scale
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Map   : Godot.RID;
      Scale : Float);

   --  Returns the map's internal merge rasterizer cell scale.
   function Map_Get_Merge_Rasterizer_Cell_Scale
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Float;

   --  Set the navigation Map edge connection use. If Enabled is true, the navigation map allows navigation
   --  regions to use edge connections to connect with other navigation regions within proximity of the
   --  navigation map edge connection margin.
   procedure Map_Set_Use_Edge_Connections
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Map     : Godot.RID;
      Enabled : Boolean);

   --  Returns true if the navigation Map allows navigation regions to use edge connections to connect with other
   --  navigation regions within proximity of the navigation map edge connection margin.
   function Map_Get_Use_Edge_Connections
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Boolean;

   --  Set the map edge connection margin used to weld the compatible region edges.
   procedure Map_Set_Edge_Connection_Margin
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Map    : Godot.RID;
      Margin : Float);

   --  Returns the edge connection margin of the map. This distance is the minimum vertex distance needed to
   --  connect two edges from different regions.
   function Map_Get_Edge_Connection_Margin
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Float;

   --  Set the map's link connection radius used to connect links to navigation polygons.
   procedure Map_Set_Link_Connection_Radius
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Map    : Godot.RID;
      Radius : Float);

   --  Returns the link connection radius of the map. This distance is the maximum range any link will search for
   --  navigation mesh polygons to connect to.
   function Map_Get_Link_Connection_Radius
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Float;

   --  Returns the navigation path to reach the destination from the origin. Navigation_Layers is a bitmask of
   --  all region navigation layers that are allowed to be in the path.
   function Map_Get_Path
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Map               : Godot.RID;
      Origin            : Godot.Vector3;
      Destination       : Godot.Vector3;
      Optimize          : Boolean;
      Navigation_Layers : Interfaces.Unsigned_32 := 1) return Godot.PackedVector3Array;

   --  Returns the navigation mesh surface point closest to the provided Start and End_Value segment on the
   --  navigation Map.
   --  If Use_Collision is true, a closest point test is only done when the segment intersects with the
   --  navigation mesh surface.
   function Map_Get_Closest_Point_To_Segment
     (Self          : Godot.NavigationServer3D.NavigationServer3D;
      Map           : Godot.RID;
      Start         : Godot.Vector3;
      End_Value     : Godot.Vector3;
      Use_Collision : Boolean := False) return Godot.Vector3;

   --  Returns the navigation mesh surface point closest to the provided To_Point on the navigation Map.
   function Map_Get_Closest_Point
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Map      : Godot.RID;
      To_Point : Godot.Vector3) return Godot.Vector3;

   --  Returns the navigation mesh surface normal closest to the provided To_Point on the navigation Map.
   function Map_Get_Closest_Point_Normal
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Map      : Godot.RID;
      To_Point : Godot.Vector3) return Godot.Vector3;

   --  Returns the owner region RID for the navigation mesh surface point closest to the provided To_Point on the
   --  navigation Map.
   function Map_Get_Closest_Point_Owner
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Map      : Godot.RID;
      To_Point : Godot.Vector3) return Godot.RID;

   --  Returns all navigation link RIDs that are currently assigned to the requested navigation Map.
   --  Godot types: the result is Array[RID].
   function Map_Get_Links (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Godot.GArray;

   --  Returns all navigation region RIDs that are currently assigned to the requested navigation Map.
   --  Godot types: the result is Array[RID].
   function Map_Get_Regions (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Godot.GArray;

   --  Returns all navigation agent RIDs that are currently assigned to the requested navigation Map.
   --  Godot types: the result is Array[RID].
   function Map_Get_Agents (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Godot.GArray;

   --  Returns all navigation obstacle RIDs that are currently assigned to the requested navigation Map.
   --  Godot types: the result is Array[RID].
   function Map_Get_Obstacles
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Godot.GArray;

   --  This function immediately forces synchronization of the specified navigation Map RID. By default
   --  navigation maps are only synchronized at the end of each physics frame. This function can be used to
   --  immediately (re)calculate all the navigation meshes and region connections of the navigation map. This
   --  makes it possible to query a navigation path for a changed map immediately and in the same frame (multiple
   --  times if needed).
   --  Due to technical restrictions the current NavigationServer command queue will be flushed. This means all
   --  already queued update commands for this physics frame will be executed, even those intended for other
   --  maps, regions, and agents not part of the specified map. The expensive computation of the navigation
   --  meshes and region connections of a map will only be done for the specified map. Other maps will receive
   --  the normal synchronization at the end of the physics frame. Should the specified map receive changes after
   --  the forced update it will update again as well when the other maps receive their update.
   --  Avoidance processing and dispatch of the safe_velocity signals is unaffected by this function and
   --  continues to happen for all maps and agents at the end of the physics frame.
   --  Note: With great power comes great responsibility. This function should only be used by users that really
   --  know what they are doing and have a good reason for it. Forcing an immediate update of a navigation map
   --  requires locking the NavigationServer and flushing the entire NavigationServer command queue. Not only can
   --  this severely impact the performance of a game but it can also introduce bugs if used inappropriately
   --  without much foresight.
   procedure Map_Force_Update (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID);

   --  Returns the current iteration id of the navigation map. Every time the navigation map changes and
   --  synchronizes the iteration id increases. An iteration id of 0 means the navigation map has never
   --  synchronized.
   --  Note: The iteration id will wrap back to 1 after reaching its range limit.
   function Map_Get_Iteration_Id
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Interfaces.Unsigned_32;

   --  If Enabled is true the Map synchronization uses an async process that runs on a background thread.
   procedure Map_Set_Use_Async_Iterations
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Map     : Godot.RID;
      Enabled : Boolean);

   --  Returns true if the Map synchronization uses an async process that runs on a background thread.
   function Map_Get_Use_Async_Iterations
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Boolean;

   --  Returns a random position picked from all map region polygons with matching Navigation_Layers.
   --  If Uniformly is true, all map regions, polygons, and faces are weighted by their surface area (slower).
   --  If Uniformly is false, just a random region and a random polygon are picked (faster).
   function Map_Get_Random_Point
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Map               : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32;
      Uniformly         : Boolean) return Godot.Vector3;

   --  Queries a path in a given navigation map. Start and target position and other parameters are defined
   --  through NavigationPathQueryParameters3D. Updates the provided NavigationPathQueryResult3D result object
   --  with the path among other results requested by the query. After the process is finished the optional
   --  Callback will be called.
   procedure Query_Path
     (Self         : Godot.NavigationServer3D.NavigationServer3D;
      Parameters   : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D'Class;
      Result_Value : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D'Class;
      Callback     : Godot.Callable := Godot.Empty);

   --  Creates a new region.
   function Region_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID;

   --  Returns the current iteration ID of the navigation region. Every time the navigation region changes and
   --  synchronizes, the iteration ID increases. An iteration ID of 0 means the navigation region has never
   --  synchronized.
   --  Note: The iteration ID will wrap around to 1 after reaching its range limit.
   function Region_Get_Iteration_Id
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Interfaces.Unsigned_32;

   --  If Enabled is true the Region uses an async synchronization process that runs on a background thread.
   procedure Region_Set_Use_Async_Iterations
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Region  : Godot.RID;
      Enabled : Boolean);

   --  Returns true if the Region uses an async synchronization process that runs on a background thread.
   function Region_Get_Use_Async_Iterations
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Boolean;

   --  If Enabled is true, the specified Region will contribute to its current navigation map.
   procedure Region_Set_Enabled
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Region  : Godot.RID;
      Enabled : Boolean);

   --  Returns true if the specified Region is enabled.
   function Region_Get_Enabled
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Boolean;

   --  If Enabled is true, the navigation Region will use edge connections to connect with other navigation
   --  regions within proximity of the navigation map edge connection margin.
   procedure Region_Set_Use_Edge_Connections
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Region  : Godot.RID;
      Enabled : Boolean);

   --  Returns true if the navigation Region is set to use edge connections to connect with other navigation
   --  regions within proximity of the navigation map edge connection margin.
   function Region_Get_Use_Edge_Connections
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Boolean;

   --  Sets the Enter_Cost for this Region.
   procedure Region_Set_Enter_Cost
     (Self       : Godot.NavigationServer3D.NavigationServer3D;
      Region     : Godot.RID;
      Enter_Cost : Float);

   --  Returns the enter cost of this Region.
   function Region_Get_Enter_Cost
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Float;

   --  Sets the Travel_Cost for this Region.
   procedure Region_Set_Travel_Cost
     (Self        : Godot.NavigationServer3D.NavigationServer3D;
      Region      : Godot.RID;
      Travel_Cost : Float);

   --  Returns the travel cost of this Region.
   function Region_Get_Travel_Cost
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Float;

   --  Set the ObjectID of the object which manages this region.
   procedure Region_Set_Owner_Id
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Region   : Godot.RID;
      Owner_Id : Interfaces.Unsigned_64);

   --  Returns the ObjectID of the object which manages this region.
   function Region_Get_Owner_Id
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Interfaces.Unsigned_64;

   --  Returns true if the provided Point in world space is currently owned by the provided navigation Region.
   --  Owned in this context means that one of the region's navigation mesh polygon faces has a possible position
   --  at the closest distance to this point compared to all other navigation meshes from other navigation
   --  regions that are also registered on the navigation map of the provided region.
   --  If multiple navigation meshes have positions at equal distance the navigation region whose polygons are
   --  processed first wins the ownership. Polygons are processed in the same order that navigation regions were
   --  registered on the NavigationServer.
   --  Note: If navigation meshes from different navigation regions overlap (which should be avoided in general)
   --  the result might not be what is expected.
   function Region_Owns_Point
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID;
      Point  : Godot.Vector3) return Boolean;

   --  Sets the map for the region.
   procedure Region_Set_Map
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID;
      Map    : Godot.RID);

   --  Returns the navigation map RID the requested Region is currently assigned to.
   function Region_Get_Map (Self : Godot.NavigationServer3D.NavigationServer3D; Region : Godot.RID) return Godot.RID;

   --  Set the region's navigation layers. This allows selecting regions from a path request (when using
   --  NavigationServer3D.Map_Get_Path).
   procedure Region_Set_Navigation_Layers
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Region            : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32);

   --  Returns the region's navigation layers.
   function Region_Get_Navigation_Layers
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Interfaces.Unsigned_32;

   --  Sets the global transformation for the region.
   procedure Region_Set_Transform
     (Self      : Godot.NavigationServer3D.NavigationServer3D;
      Region    : Godot.RID;
      Transform : Godot.Transform3D);

   --  Returns the global transformation of this Region.
   function Region_Get_Transform
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Godot.Transform3D;

   --  Sets the navigation mesh for the region.
   procedure Region_Set_Navigation_Mesh
     (Self            : Godot.NavigationServer3D.NavigationServer3D;
      Region          : Godot.RID;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class);

   --  Bakes the Navigation_Mesh with bake source geometry collected starting from the Root_Node.
   procedure Region_Bake_Navigation_Mesh
     (Self            : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class;
      Root_Node       : Godot.Node.Node'Class);

   --  Returns how many connections this Region has with other regions in the map.
   function Region_Get_Connections_Count
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Integer;

   --  Returns the starting point of a connection door. Connection is an index between 0 and the return value of
   --  Region_Get_Connections_Count.
   function Region_Get_Connection_Pathway_Start
     (Self       : Godot.NavigationServer3D.NavigationServer3D;
      Region     : Godot.RID;
      Connection : Integer) return Godot.Vector3;

   --  Returns the ending point of a connection door. Connection is an index between 0 and the return value of
   --  Region_Get_Connections_Count.
   function Region_Get_Connection_Pathway_End
     (Self       : Godot.NavigationServer3D.NavigationServer3D;
      Region     : Godot.RID;
      Connection : Integer) return Godot.Vector3;

   --  Returns the navigation mesh surface point closest to the provided Start and End_Value segment on the
   --  navigation Region.
   --  If Use_Collision is true, a closest point test is only done when the segment intersects with the
   --  navigation mesh surface.
   function Region_Get_Closest_Point_To_Segment
     (Self          : Godot.NavigationServer3D.NavigationServer3D;
      Region        : Godot.RID;
      Start         : Godot.Vector3;
      End_Value     : Godot.Vector3;
      Use_Collision : Boolean := False) return Godot.Vector3;

   --  Returns the navigation mesh surface point closest to the provided To_Point on the navigation Region.
   function Region_Get_Closest_Point
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Region   : Godot.RID;
      To_Point : Godot.Vector3) return Godot.Vector3;

   --  Returns the navigation mesh surface normal closest to the provided To_Point on the navigation Region.
   function Region_Get_Closest_Point_Normal
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Region   : Godot.RID;
      To_Point : Godot.Vector3) return Godot.Vector3;

   --  Returns a random position picked from all region polygons with matching Navigation_Layers.
   --  If Uniformly is true, all region polygons and faces are weighted by their surface area (slower).
   --  If Uniformly is false, just a random polygon and face is picked (faster).
   function Region_Get_Random_Point
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Region            : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32;
      Uniformly         : Boolean) return Godot.Vector3;

   --  Returns the axis-aligned bounding box for the Region's transformed navigation mesh.
   function Region_Get_Bounds
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Godot.AABB;

   --  Create a new link between two positions on a map.
   function Link_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID;

   --  Returns the current iteration ID of the navigation link. Every time the navigation link changes and
   --  synchronizes, the iteration ID increases. An iteration ID of 0 means the navigation link has never
   --  synchronized.
   --  Note: The iteration ID will wrap around to 1 after reaching its range limit.
   function Link_Get_Iteration_Id
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Interfaces.Unsigned_32;

   --  Sets the navigation map RID for the link.
   procedure Link_Set_Map
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID;
      Map  : Godot.RID);

   --  Returns the navigation map RID the requested Link is currently assigned to.
   function Link_Get_Map (Self : Godot.NavigationServer3D.NavigationServer3D; Link : Godot.RID) return Godot.RID;

   --  If Enabled is true, the specified Link will contribute to its current navigation map.
   procedure Link_Set_Enabled
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Link    : Godot.RID;
      Enabled : Boolean);

   --  Returns true if the specified Link is enabled.
   function Link_Get_Enabled (Self : Godot.NavigationServer3D.NavigationServer3D; Link : Godot.RID) return Boolean;

   --  Sets whether this Link can be travelled in both directions.
   procedure Link_Set_Bidirectional
     (Self          : Godot.NavigationServer3D.NavigationServer3D;
      Link          : Godot.RID;
      Bidirectional : Boolean);

   --  Returns whether this Link can be travelled in both directions.
   function Link_Is_Bidirectional
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Boolean;

   --  Sets the given Link's navigation layers to Navigation_Layers. This allows selecting links from a path
   --  request (when using NavigationServer3D.Map_Get_Path).
   procedure Link_Set_Navigation_Layers
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Link              : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32);

   --  Returns the navigation layers for this Link.
   function Link_Get_Navigation_Layers
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Interfaces.Unsigned_32;

   --  Sets the entry position for this Link.
   procedure Link_Set_Start_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Link     : Godot.RID;
      Position : Godot.Vector3);

   --  Returns the starting position of this Link.
   function Link_Get_Start_Position
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Godot.Vector3;

   --  Sets the exit position for the Link.
   procedure Link_Set_End_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Link     : Godot.RID;
      Position : Godot.Vector3);

   --  Returns the ending position of this Link.
   function Link_Get_End_Position
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Godot.Vector3;

   --  Sets the Enter_Cost for this Link.
   procedure Link_Set_Enter_Cost
     (Self       : Godot.NavigationServer3D.NavigationServer3D;
      Link       : Godot.RID;
      Enter_Cost : Float);

   --  Returns the enter cost of this Link.
   function Link_Get_Enter_Cost (Self : Godot.NavigationServer3D.NavigationServer3D; Link : Godot.RID) return Float;

   --  Sets the Travel_Cost for this Link.
   procedure Link_Set_Travel_Cost
     (Self        : Godot.NavigationServer3D.NavigationServer3D;
      Link        : Godot.RID;
      Travel_Cost : Float);

   --  Returns the travel cost of this Link.
   function Link_Get_Travel_Cost (Self : Godot.NavigationServer3D.NavigationServer3D; Link : Godot.RID) return Float;

   --  Set the ObjectID of the object which manages this link.
   procedure Link_Set_Owner_Id
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Link     : Godot.RID;
      Owner_Id : Interfaces.Unsigned_64);

   --  Returns the ObjectID of the object which manages this link.
   function Link_Get_Owner_Id
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Interfaces.Unsigned_64;

   --  Creates the agent.
   function Agent_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID;

   --  If Enabled is true, the provided Agent calculates avoidance.
   procedure Agent_Set_Avoidance_Enabled
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Agent   : Godot.RID;
      Enabled : Boolean);

   --  Returns true if the provided Agent has avoidance enabled.
   function Agent_Get_Avoidance_Enabled
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Boolean;

   --  Sets if the agent uses the 2D avoidance or the 3D avoidance while avoidance is enabled.
   --  If true the agent calculates avoidance velocities in 3D for the XYZ axes, e.g. for games that take place
   --  in the air, underwater, or space. The 3D agent only avoids other 3D avoidance agents. The 3D agent only
   --  reacts to radius based avoidance obstacles. The 3D agent ignores any vertices based obstacles. The 3D
   --  agent only avoids other 3D agents.
   --  If false the agent calculates avoidance velocities in 2D along the xz-axes ignoring the y-axis. The 2D
   --  agent only avoids other 2D avoidance agents. The 2D agent reacts to radius avoidance obstacles. The 2D
   --  agent reacts to vertex based avoidance obstacles. The 2D agent only avoids other 2D agents. 2D agents will
   --  ignore other 2D agents or obstacles that are below their current position or above their current position
   --  including the agent's height in 2D avoidance.
   procedure Agent_Set_Use_3d_Avoidance
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Agent   : Godot.RID;
      Enabled : Boolean);

   --  Returns true if the provided Agent uses avoidance in 3D space Vector3(x,y,z) instead of horizontal 2D
   --  Vector2(x,y) / Vector3(x,0.0,z).
   function Agent_Get_Use_3d_Avoidance
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Boolean;

   --  Puts the agent in the map.
   procedure Agent_Set_Map
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID;
      Map   : Godot.RID);

   --  Returns the navigation map RID the requested Agent is currently assigned to.
   function Agent_Get_Map (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Godot.RID;

   --  If Paused is true the specified Agent will not be processed. For example, it will not calculate avoidance
   --  velocities or receive avoidance callbacks.
   procedure Agent_Set_Paused
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Agent  : Godot.RID;
      Paused : Boolean);

   --  Returns true if the specified Agent is paused.
   function Agent_Get_Paused (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Boolean;

   --  Sets the maximum distance to other agents this agent takes into account in the navigation. The larger this
   --  number, the longer the running time of the simulation. If the number is too low, the simulation will not
   --  be safe.
   procedure Agent_Set_Neighbor_Distance
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Distance : Float);

   --  Returns the maximum distance to other agents the specified Agent takes into account in the navigation.
   function Agent_Get_Neighbor_Distance
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Float;

   --  Sets the maximum number of other agents the agent takes into account in the navigation. The larger this
   --  number, the longer the running time of the simulation. If the number is too low, the simulation will not
   --  be safe.
   procedure Agent_Set_Max_Neighbors
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID;
      Count : Integer);

   --  Returns the maximum number of other agents the specified Agent takes into account in the navigation.
   function Agent_Get_Max_Neighbors
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Integer;

   --  The minimal amount of time for which the agent's velocities that are computed by the simulation are safe
   --  with respect to other agents. The larger this number, the sooner this agent will respond to the presence
   --  of other agents, but the less freedom this agent has in choosing its velocities. A too high value will
   --  slow down agent movement considerably. Must be positive.
   procedure Agent_Set_Time_Horizon_Agents
     (Self         : Godot.NavigationServer3D.NavigationServer3D;
      Agent        : Godot.RID;
      Time_Horizon : Float);

   --  Returns the minimal amount of time for which the specified Agent's velocities that are computed by the
   --  simulation are safe with respect to other agents.
   function Agent_Get_Time_Horizon_Agents
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Float;

   --  The minimal amount of time for which the agent's velocities that are computed by the simulation are safe
   --  with respect to static avoidance obstacles. The larger this number, the sooner this agent will respond to
   --  the presence of static avoidance obstacles, but the less freedom this agent has in choosing its
   --  velocities. A too high value will slow down agent movement considerably. Must be positive.
   procedure Agent_Set_Time_Horizon_Obstacles
     (Self         : Godot.NavigationServer3D.NavigationServer3D;
      Agent        : Godot.RID;
      Time_Horizon : Float);

   --  Returns the minimal amount of time for which the specified Agent's velocities that are computed by the
   --  simulation are safe with respect to static avoidance obstacles.
   function Agent_Get_Time_Horizon_Obstacles
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Float;

   --  Sets the radius of the agent.
   procedure Agent_Set_Radius
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Agent  : Godot.RID;
      Radius : Float);

   --  Returns the radius of the specified Agent.
   function Agent_Get_Radius (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Float;

   --  Updates the provided Agent Height.
   procedure Agent_Set_Height
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Agent  : Godot.RID;
      Height : Float);

   --  Returns the height of the specified Agent.
   function Agent_Get_Height (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Float;

   --  Sets the maximum speed of the agent. Must be positive.
   procedure Agent_Set_Max_Speed
     (Self      : Godot.NavigationServer3D.NavigationServer3D;
      Agent     : Godot.RID;
      Max_Speed : Float);

   --  Returns the maximum speed of the specified Agent.
   function Agent_Get_Max_Speed (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Float;

   --  Replaces the internal velocity in the collision avoidance simulation with Velocity for the specified
   --  Agent. When an agent is teleported to a new position this function should be used in the same frame. If
   --  called frequently this function can get agents stuck.
   procedure Agent_Set_Velocity_Forced
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Velocity : Godot.Vector3);

   --  Sets Velocity as the new wanted velocity for the specified Agent. The avoidance simulation will try to
   --  achieve this velocity if possible, but will adjust it to avoid colliding with other agents and obstacles.
   --  When an agent is teleported to a new position far away, use Agent_Set_Velocity_Forced instead to reset the
   --  internal velocity state.
   procedure Agent_Set_Velocity
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Velocity : Godot.Vector3);

   --  Returns the velocity of the specified Agent.
   function Agent_Get_Velocity
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Godot.Vector3;

   --  Sets the position of the agent in world space.
   procedure Agent_Set_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Position : Godot.Vector3);

   --  Returns the position of the specified Agent in world space.
   function Agent_Get_Position
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Godot.Vector3;

   --  Returns true if the map got changed the previous frame.
   function Agent_Is_Map_Changed
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Boolean;

   --  Sets the callback Callable that gets called after each avoidance processing step for the Agent. The
   --  calculated safe_velocity will be dispatched with a signal to the object just before the physics
   --  calculations.
   --  Note: Created callbacks are always processed independently of the SceneTree state as long as the agent is
   --  on a navigation map and not freed. To disable the dispatch of a callback from an agent use
   --  Agent_Set_Avoidance_Callback again with an empty Callable.
   procedure Agent_Set_Avoidance_Callback
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Callback : Godot.Callable);

   --  Return true if the specified Agent has an avoidance callback.
   function Agent_Has_Avoidance_Callback
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Boolean;

   --  Set the agent's avoidance_layers bitmask.
   procedure Agent_Set_Avoidance_Layers
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Agent  : Godot.RID;
      Layers : Interfaces.Unsigned_32);

   --  Returns the avoidance_layers bitmask of the specified Agent.
   function Agent_Get_Avoidance_Layers
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Interfaces.Unsigned_32;

   --  Set the agent's avoidance_mask bitmask.
   procedure Agent_Set_Avoidance_Mask
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID;
      Mask  : Interfaces.Unsigned_32);

   --  Returns the avoidance_mask bitmask of the specified Agent.
   function Agent_Get_Avoidance_Mask
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Interfaces.Unsigned_32;

   --  Set the agent's avoidance_priority with a Priority between 0.0 (lowest priority) to 1.0 (highest
   --  priority).
   --  The specified Agent does not adjust the velocity for other agents that would match the avoidance_mask but
   --  have a lower avoidance_priority. This in turn makes the other agents with lower priority adjust their
   --  velocities even more to avoid collision with this agent.
   procedure Agent_Set_Avoidance_Priority
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Priority : Float);

   --  Returns the avoidance_priority of the specified Agent.
   function Agent_Get_Avoidance_Priority
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Float;

   --  Creates a new obstacle.
   function Obstacle_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID;

   --  If Enabled is true, the provided Obstacle affects avoidance using agents.
   procedure Obstacle_Set_Avoidance_Enabled
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Enabled  : Boolean);

   --  Returns true if the provided Obstacle has avoidance enabled.
   function Obstacle_Get_Avoidance_Enabled
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Boolean;

   --  Sets if the Obstacle uses the 2D avoidance or the 3D avoidance while avoidance is enabled.
   procedure Obstacle_Set_Use_3d_Avoidance
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Enabled  : Boolean);

   --  Returns true if the provided Obstacle uses avoidance in 3D space Vector3(x,y,z) instead of horizontal 2D
   --  Vector2(x,y) / Vector3(x,0.0,z).
   function Obstacle_Get_Use_3d_Avoidance
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Boolean;

   --  Assigns the Obstacle to a navigation map.
   procedure Obstacle_Set_Map
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Map      : Godot.RID);

   --  Returns the navigation map RID the requested Obstacle is currently assigned to.
   function Obstacle_Get_Map
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Godot.RID;

   --  If Paused is true the specified Obstacle will not be processed. For example, it will no longer affect
   --  avoidance velocities.
   procedure Obstacle_Set_Paused
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Paused   : Boolean);

   --  Returns true if the specified Obstacle is paused.
   function Obstacle_Get_Paused
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Boolean;

   --  Sets the radius of the dynamic obstacle.
   procedure Obstacle_Set_Radius
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Radius   : Float);

   --  Returns the radius of the specified dynamic Obstacle.
   function Obstacle_Get_Radius
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Float;

   --  Sets the Height for the Obstacle. In 3D agents will ignore obstacles that are above or below them while
   --  using 2D avoidance.
   procedure Obstacle_Set_Height
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Height   : Float);

   --  Returns the height of the specified Obstacle.
   function Obstacle_Get_Height
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Float;

   --  Sets Velocity of the dynamic Obstacle. Allows other agents to better predict the movement of the dynamic
   --  obstacle. Only works in combination with the radius of the obstacle.
   procedure Obstacle_Set_Velocity
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Velocity : Godot.Vector3);

   --  Returns the velocity of the specified dynamic Obstacle.
   function Obstacle_Get_Velocity
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Godot.Vector3;

   --  Updates the Position in world space for the Obstacle.
   procedure Obstacle_Set_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Position : Godot.Vector3);

   --  Returns the position of the specified Obstacle in world space.
   function Obstacle_Get_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Godot.Vector3;

   --  Sets the outline vertices for the obstacle. If the vertices are winded in clockwise order agents will be
   --  pushed in by the obstacle, else they will be pushed out.
   procedure Obstacle_Set_Vertices
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Vertices : Godot.PackedVector3Array);

   --  Returns the outline vertices for the specified Obstacle.
   function Obstacle_Get_Vertices
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Godot.PackedVector3Array;

   --  Sets the given Obstacle's avoidance layers to Layers.
   procedure Obstacle_Set_Avoidance_Layers
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Layers   : Interfaces.Unsigned_32);

   --  Returns the avoidance_layers bitmask of the specified Obstacle.
   function Obstacle_Get_Avoidance_Layers
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Interfaces.Unsigned_32;

   --  Parses the SceneTree for source geometry according to the properties of Navigation_Mesh. Updates the
   --  provided Source_Geometry_Data resource with the resulting data. The resource can then be used to bake a
   --  navigation mesh with Bake_From_Source_Geometry_Data. After the process is finished the optional Callback
   --  will be called.
   --  Note: This function needs to run on the main thread or with a deferred call as the SceneTree is not
   --  thread-safe.
   --  Performance: While convenient, reading data arrays from Mesh resources can affect the frame rate
   --  negatively. The data needs to be received from the GPU, stalling the RenderingServer in the process. For
   --  performance prefer the use of e.g. collision shapes or creating the data arrays entirely in code.
   procedure Parse_Source_Geometry_Data
     (Self                 : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Root_Node            : Godot.Node.Node'Class;
      Callback             : Godot.Callable := Godot.Empty);

   --  Bakes the provided Navigation_Mesh with the data from the provided Source_Geometry_Data. After the process
   --  is finished the optional Callback will be called.
   procedure Bake_From_Source_Geometry_Data
     (Self                 : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty);

   --  Bakes the provided Navigation_Mesh with the data from the provided Source_Geometry_Data as an async task
   --  running on a background thread. After the process is finished the optional Callback will be called.
   procedure Bake_From_Source_Geometry_Data_Async
     (Self                 : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty);

   --  Returns true when the provided navigation mesh is being baked on a background thread.
   function Is_Baking_Navigation_Mesh
     (Self            : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class) return Boolean;

   --  Creates a new source geometry parser. If a Callable is set for the parser with
   --  Source_Geometry_Parser_Set_Callback the callback will be called for every single node that gets parsed
   --  whenever Parse_Source_Geometry_Data is used.
   function Source_Geometry_Parser_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID;

   --  Sets the Callback Callable for the specific source geometry Parser. The Callable will receive a call with
   --  the following parameters:
   --  - navigation_mesh - The NavigationMesh reference used to define the parse settings. Do NOT edit or add
   --  directly to the navigation mesh.
   --  - source_geometry_data - The NavigationMeshSourceGeometryData3D reference. Add custom source geometry for
   --  navigation mesh baking to this object.
   --  - node - The Node that is parsed.
   procedure Source_Geometry_Parser_Set_Callback
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Parser   : Godot.RID;
      Callback : Godot.Callable);

   --  Returns a simplified version of Path with less critical path points removed. The simplification amount is
   --  in world units and controlled by Epsilon. The simplification uses a variant of Ramer-Douglas-Peucker
   --  algorithm for curve point decimation.
   --  Path simplification can be helpful to mitigate various path following issues that can arise with certain
   --  agent types and script behaviors. E.g. "steering" agents or avoidance in "open fields".
   function Simplify_Path
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Path    : Godot.PackedVector3Array;
      Epsilon : Float) return Godot.PackedVector3Array;

   --  Destroys the given RID.
   procedure Free_Rid (Self : Godot.NavigationServer3D.NavigationServer3D; Rid_Value : Godot.RID);

   --  Control activation of this server.
   procedure Set_Active (Self : Godot.NavigationServer3D.NavigationServer3D; Active : Boolean);

   --  If true enables debug mode on the NavigationServer.
   procedure Set_Debug_Enabled (Self : Godot.NavigationServer3D.NavigationServer3D; Enabled : Boolean);

   --  Returns true when the NavigationServer has debug enabled.
   function Get_Debug_Enabled (Self : Godot.NavigationServer3D.NavigationServer3D) return Boolean;

   --  Returns information about the current state of the NavigationServer.
   function Get_Process_Info
     (Self         : Godot.NavigationServer3D.NavigationServer3D;
      Process_Info : Godot.NavigationServer3D.ProcessInfo) return Integer;

   --  The methods above, called on the Singleton.
   function Get_Maps return Godot.GArray;
   function Map_Create return Godot.RID;
   procedure Map_Set_Active (Map : Godot.RID; Active : Boolean);
   function Map_Is_Active (Map : Godot.RID) return Boolean;
   procedure Map_Set_Up (Map : Godot.RID; Up : Godot.Vector3);
   function Map_Get_Up (Map : Godot.RID) return Godot.Vector3;
   procedure Map_Set_Cell_Size (Map : Godot.RID; Cell_Size : Float);
   function Map_Get_Cell_Size (Map : Godot.RID) return Float;
   procedure Map_Set_Cell_Height (Map : Godot.RID; Cell_Height : Float);
   function Map_Get_Cell_Height (Map : Godot.RID) return Float;
   procedure Map_Set_Merge_Rasterizer_Cell_Scale (Map : Godot.RID; Scale : Float);
   function Map_Get_Merge_Rasterizer_Cell_Scale (Map : Godot.RID) return Float;
   procedure Map_Set_Use_Edge_Connections (Map : Godot.RID; Enabled : Boolean);
   function Map_Get_Use_Edge_Connections (Map : Godot.RID) return Boolean;
   procedure Map_Set_Edge_Connection_Margin (Map : Godot.RID; Margin : Float);
   function Map_Get_Edge_Connection_Margin (Map : Godot.RID) return Float;
   procedure Map_Set_Link_Connection_Radius (Map : Godot.RID; Radius : Float);
   function Map_Get_Link_Connection_Radius (Map : Godot.RID) return Float;
   function Map_Get_Path
     (Map               : Godot.RID;
      Origin            : Godot.Vector3;
      Destination       : Godot.Vector3;
      Optimize          : Boolean;
      Navigation_Layers : Interfaces.Unsigned_32 := 1) return Godot.PackedVector3Array;
   function Map_Get_Closest_Point_To_Segment
     (Map           : Godot.RID;
      Start         : Godot.Vector3;
      End_Value     : Godot.Vector3;
      Use_Collision : Boolean := False) return Godot.Vector3;
   function Map_Get_Closest_Point (Map : Godot.RID; To_Point : Godot.Vector3) return Godot.Vector3;
   function Map_Get_Closest_Point_Normal (Map : Godot.RID; To_Point : Godot.Vector3) return Godot.Vector3;
   function Map_Get_Closest_Point_Owner (Map : Godot.RID; To_Point : Godot.Vector3) return Godot.RID;
   function Map_Get_Links (Map : Godot.RID) return Godot.GArray;
   function Map_Get_Regions (Map : Godot.RID) return Godot.GArray;
   function Map_Get_Agents (Map : Godot.RID) return Godot.GArray;
   function Map_Get_Obstacles (Map : Godot.RID) return Godot.GArray;
   procedure Map_Force_Update (Map : Godot.RID);
   function Map_Get_Iteration_Id (Map : Godot.RID) return Interfaces.Unsigned_32;
   procedure Map_Set_Use_Async_Iterations (Map : Godot.RID; Enabled : Boolean);
   function Map_Get_Use_Async_Iterations (Map : Godot.RID) return Boolean;
   function Map_Get_Random_Point
     (Map               : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32;
      Uniformly         : Boolean) return Godot.Vector3;
   procedure Query_Path
     (Parameters   : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D'Class;
      Result_Value : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D'Class;
      Callback     : Godot.Callable := Godot.Empty);
   function Region_Create return Godot.RID;
   function Region_Get_Iteration_Id (Region : Godot.RID) return Interfaces.Unsigned_32;
   procedure Region_Set_Use_Async_Iterations (Region : Godot.RID; Enabled : Boolean);
   function Region_Get_Use_Async_Iterations (Region : Godot.RID) return Boolean;
   procedure Region_Set_Enabled (Region : Godot.RID; Enabled : Boolean);
   function Region_Get_Enabled (Region : Godot.RID) return Boolean;
   procedure Region_Set_Use_Edge_Connections (Region : Godot.RID; Enabled : Boolean);
   function Region_Get_Use_Edge_Connections (Region : Godot.RID) return Boolean;
   procedure Region_Set_Enter_Cost (Region : Godot.RID; Enter_Cost : Float);
   function Region_Get_Enter_Cost (Region : Godot.RID) return Float;
   procedure Region_Set_Travel_Cost (Region : Godot.RID; Travel_Cost : Float);
   function Region_Get_Travel_Cost (Region : Godot.RID) return Float;
   procedure Region_Set_Owner_Id (Region : Godot.RID; Owner_Id : Interfaces.Unsigned_64);
   function Region_Get_Owner_Id (Region : Godot.RID) return Interfaces.Unsigned_64;
   function Region_Owns_Point (Region : Godot.RID; Point : Godot.Vector3) return Boolean;
   procedure Region_Set_Map (Region : Godot.RID; Map : Godot.RID);
   function Region_Get_Map (Region : Godot.RID) return Godot.RID;
   procedure Region_Set_Navigation_Layers (Region : Godot.RID; Navigation_Layers : Interfaces.Unsigned_32);
   function Region_Get_Navigation_Layers (Region : Godot.RID) return Interfaces.Unsigned_32;
   procedure Region_Set_Transform (Region : Godot.RID; Transform : Godot.Transform3D);
   function Region_Get_Transform (Region : Godot.RID) return Godot.Transform3D;
   procedure Region_Set_Navigation_Mesh
     (Region          : Godot.RID;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class);
   procedure Region_Bake_Navigation_Mesh
     (Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class;
      Root_Node       : Godot.Node.Node'Class);
   function Region_Get_Connections_Count (Region : Godot.RID) return Integer;
   function Region_Get_Connection_Pathway_Start (Region : Godot.RID; Connection : Integer) return Godot.Vector3;
   function Region_Get_Connection_Pathway_End (Region : Godot.RID; Connection : Integer) return Godot.Vector3;
   function Region_Get_Closest_Point_To_Segment
     (Region        : Godot.RID;
      Start         : Godot.Vector3;
      End_Value     : Godot.Vector3;
      Use_Collision : Boolean := False) return Godot.Vector3;
   function Region_Get_Closest_Point (Region : Godot.RID; To_Point : Godot.Vector3) return Godot.Vector3;
   function Region_Get_Closest_Point_Normal (Region : Godot.RID; To_Point : Godot.Vector3) return Godot.Vector3;
   function Region_Get_Random_Point
     (Region            : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32;
      Uniformly         : Boolean) return Godot.Vector3;
   function Region_Get_Bounds (Region : Godot.RID) return Godot.AABB;
   function Link_Create return Godot.RID;
   function Link_Get_Iteration_Id (Link : Godot.RID) return Interfaces.Unsigned_32;
   procedure Link_Set_Map (Link : Godot.RID; Map : Godot.RID);
   function Link_Get_Map (Link : Godot.RID) return Godot.RID;
   procedure Link_Set_Enabled (Link : Godot.RID; Enabled : Boolean);
   function Link_Get_Enabled (Link : Godot.RID) return Boolean;
   procedure Link_Set_Bidirectional (Link : Godot.RID; Bidirectional : Boolean);
   function Link_Is_Bidirectional (Link : Godot.RID) return Boolean;
   procedure Link_Set_Navigation_Layers (Link : Godot.RID; Navigation_Layers : Interfaces.Unsigned_32);
   function Link_Get_Navigation_Layers (Link : Godot.RID) return Interfaces.Unsigned_32;
   procedure Link_Set_Start_Position (Link : Godot.RID; Position : Godot.Vector3);
   function Link_Get_Start_Position (Link : Godot.RID) return Godot.Vector3;
   procedure Link_Set_End_Position (Link : Godot.RID; Position : Godot.Vector3);
   function Link_Get_End_Position (Link : Godot.RID) return Godot.Vector3;
   procedure Link_Set_Enter_Cost (Link : Godot.RID; Enter_Cost : Float);
   function Link_Get_Enter_Cost (Link : Godot.RID) return Float;
   procedure Link_Set_Travel_Cost (Link : Godot.RID; Travel_Cost : Float);
   function Link_Get_Travel_Cost (Link : Godot.RID) return Float;
   procedure Link_Set_Owner_Id (Link : Godot.RID; Owner_Id : Interfaces.Unsigned_64);
   function Link_Get_Owner_Id (Link : Godot.RID) return Interfaces.Unsigned_64;
   function Agent_Create return Godot.RID;
   procedure Agent_Set_Avoidance_Enabled (Agent : Godot.RID; Enabled : Boolean);
   function Agent_Get_Avoidance_Enabled (Agent : Godot.RID) return Boolean;
   procedure Agent_Set_Use_3d_Avoidance (Agent : Godot.RID; Enabled : Boolean);
   function Agent_Get_Use_3d_Avoidance (Agent : Godot.RID) return Boolean;
   procedure Agent_Set_Map (Agent : Godot.RID; Map : Godot.RID);
   function Agent_Get_Map (Agent : Godot.RID) return Godot.RID;
   procedure Agent_Set_Paused (Agent : Godot.RID; Paused : Boolean);
   function Agent_Get_Paused (Agent : Godot.RID) return Boolean;
   procedure Agent_Set_Neighbor_Distance (Agent : Godot.RID; Distance : Float);
   function Agent_Get_Neighbor_Distance (Agent : Godot.RID) return Float;
   procedure Agent_Set_Max_Neighbors (Agent : Godot.RID; Count : Integer);
   function Agent_Get_Max_Neighbors (Agent : Godot.RID) return Integer;
   procedure Agent_Set_Time_Horizon_Agents (Agent : Godot.RID; Time_Horizon : Float);
   function Agent_Get_Time_Horizon_Agents (Agent : Godot.RID) return Float;
   procedure Agent_Set_Time_Horizon_Obstacles (Agent : Godot.RID; Time_Horizon : Float);
   function Agent_Get_Time_Horizon_Obstacles (Agent : Godot.RID) return Float;
   procedure Agent_Set_Radius (Agent : Godot.RID; Radius : Float);
   function Agent_Get_Radius (Agent : Godot.RID) return Float;
   procedure Agent_Set_Height (Agent : Godot.RID; Height : Float);
   function Agent_Get_Height (Agent : Godot.RID) return Float;
   procedure Agent_Set_Max_Speed (Agent : Godot.RID; Max_Speed : Float);
   function Agent_Get_Max_Speed (Agent : Godot.RID) return Float;
   procedure Agent_Set_Velocity_Forced (Agent : Godot.RID; Velocity : Godot.Vector3);
   procedure Agent_Set_Velocity (Agent : Godot.RID; Velocity : Godot.Vector3);
   function Agent_Get_Velocity (Agent : Godot.RID) return Godot.Vector3;
   procedure Agent_Set_Position (Agent : Godot.RID; Position : Godot.Vector3);
   function Agent_Get_Position (Agent : Godot.RID) return Godot.Vector3;
   function Agent_Is_Map_Changed (Agent : Godot.RID) return Boolean;
   procedure Agent_Set_Avoidance_Callback (Agent : Godot.RID; Callback : Godot.Callable);
   function Agent_Has_Avoidance_Callback (Agent : Godot.RID) return Boolean;
   procedure Agent_Set_Avoidance_Layers (Agent : Godot.RID; Layers : Interfaces.Unsigned_32);
   function Agent_Get_Avoidance_Layers (Agent : Godot.RID) return Interfaces.Unsigned_32;
   procedure Agent_Set_Avoidance_Mask (Agent : Godot.RID; Mask : Interfaces.Unsigned_32);
   function Agent_Get_Avoidance_Mask (Agent : Godot.RID) return Interfaces.Unsigned_32;
   procedure Agent_Set_Avoidance_Priority (Agent : Godot.RID; Priority : Float);
   function Agent_Get_Avoidance_Priority (Agent : Godot.RID) return Float;
   function Obstacle_Create return Godot.RID;
   procedure Obstacle_Set_Avoidance_Enabled (Obstacle : Godot.RID; Enabled : Boolean);
   function Obstacle_Get_Avoidance_Enabled (Obstacle : Godot.RID) return Boolean;
   procedure Obstacle_Set_Use_3d_Avoidance (Obstacle : Godot.RID; Enabled : Boolean);
   function Obstacle_Get_Use_3d_Avoidance (Obstacle : Godot.RID) return Boolean;
   procedure Obstacle_Set_Map (Obstacle : Godot.RID; Map : Godot.RID);
   function Obstacle_Get_Map (Obstacle : Godot.RID) return Godot.RID;
   procedure Obstacle_Set_Paused (Obstacle : Godot.RID; Paused : Boolean);
   function Obstacle_Get_Paused (Obstacle : Godot.RID) return Boolean;
   procedure Obstacle_Set_Radius (Obstacle : Godot.RID; Radius : Float);
   function Obstacle_Get_Radius (Obstacle : Godot.RID) return Float;
   procedure Obstacle_Set_Height (Obstacle : Godot.RID; Height : Float);
   function Obstacle_Get_Height (Obstacle : Godot.RID) return Float;
   procedure Obstacle_Set_Velocity (Obstacle : Godot.RID; Velocity : Godot.Vector3);
   function Obstacle_Get_Velocity (Obstacle : Godot.RID) return Godot.Vector3;
   procedure Obstacle_Set_Position (Obstacle : Godot.RID; Position : Godot.Vector3);
   function Obstacle_Get_Position (Obstacle : Godot.RID) return Godot.Vector3;
   procedure Obstacle_Set_Vertices (Obstacle : Godot.RID; Vertices : Godot.PackedVector3Array);
   function Obstacle_Get_Vertices (Obstacle : Godot.RID) return Godot.PackedVector3Array;
   procedure Obstacle_Set_Avoidance_Layers (Obstacle : Godot.RID; Layers : Interfaces.Unsigned_32);
   function Obstacle_Get_Avoidance_Layers (Obstacle : Godot.RID) return Interfaces.Unsigned_32;
   procedure Parse_Source_Geometry_Data
     (Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Root_Node            : Godot.Node.Node'Class;
      Callback             : Godot.Callable := Godot.Empty);
   procedure Bake_From_Source_Geometry_Data
     (Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty);
   procedure Bake_From_Source_Geometry_Data_Async
     (Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty);
   function Is_Baking_Navigation_Mesh (Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class) return Boolean;
   function Source_Geometry_Parser_Create return Godot.RID;
   procedure Source_Geometry_Parser_Set_Callback (Parser : Godot.RID; Callback : Godot.Callable);
   function Simplify_Path (Path : Godot.PackedVector3Array; Epsilon : Float) return Godot.PackedVector3Array;
   procedure Free_Rid (Rid_Value : Godot.RID);
   procedure Set_Active (Active : Boolean);
   procedure Set_Debug_Enabled (Enabled : Boolean);
   function Get_Debug_Enabled return Boolean;
   function Get_Process_Info (Process_Info : Godot.NavigationServer3D.ProcessInfo) return Integer;

   --  Make Extended, an Ada type derived from NavigationServer3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationServer3D.NavigationServer3D with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "NavigationServer3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.NavigationServer3D;
