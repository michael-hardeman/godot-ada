--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
with Interfaces;
limited with Godot.NavigationMesh;
limited with Godot.NavigationMeshSourceGeometryData3D;
limited with Godot.NavigationPathQueryParameters3D;
limited with Godot.NavigationPathQueryResult3D;
limited with Godot.Node;

package Godot.NavigationServer3D is

   type NavigationServer3D is new Godot.Object.Object with null record;

   type ProcessInfo is
     (INFO_ACTIVE_MAPS,
      INFO_REGION_COUNT,
      INFO_AGENT_COUNT,
      INFO_LINK_COUNT,
      INFO_POLYGON_COUNT,
      INFO_EDGE_COUNT,
      INFO_EDGE_MERGE_COUNT,
      INFO_EDGE_CONNECTION_COUNT,
      INFO_EDGE_FREE_COUNT,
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

   --  Godot types: the result is Array[RID].
   function Get_Maps (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.GArray;

   function Map_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID;

   procedure Map_Set_Active
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Map    : Godot.RID;
      Active : Boolean);

   function Map_Is_Active (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Boolean;

   procedure Map_Set_Up
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID;
      Up   : Godot.Vector3);

   function Map_Get_Up (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Godot.Vector3;

   procedure Map_Set_Cell_Size
     (Self      : Godot.NavigationServer3D.NavigationServer3D;
      Map       : Godot.RID;
      Cell_Size : Float);

   function Map_Get_Cell_Size (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Float;

   procedure Map_Set_Cell_Height
     (Self        : Godot.NavigationServer3D.NavigationServer3D;
      Map         : Godot.RID;
      Cell_Height : Float);

   function Map_Get_Cell_Height (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Float;

   procedure Map_Set_Merge_Rasterizer_Cell_Scale
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Map   : Godot.RID;
      Scale : Float);

   function Map_Get_Merge_Rasterizer_Cell_Scale
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Float;

   procedure Map_Set_Use_Edge_Connections
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Map     : Godot.RID;
      Enabled : Boolean);

   function Map_Get_Use_Edge_Connections
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Boolean;

   procedure Map_Set_Edge_Connection_Margin
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Map    : Godot.RID;
      Margin : Float);

   function Map_Get_Edge_Connection_Margin
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Float;

   procedure Map_Set_Link_Connection_Radius
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Map    : Godot.RID;
      Radius : Float);

   function Map_Get_Link_Connection_Radius
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Float;

   function Map_Get_Path
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Map               : Godot.RID;
      Origin            : Godot.Vector3;
      Destination       : Godot.Vector3;
      Optimize          : Boolean;
      Navigation_Layers : Interfaces.Unsigned_32 := 1) return Godot.PackedVector3Array;

   function Map_Get_Closest_Point_To_Segment
     (Self          : Godot.NavigationServer3D.NavigationServer3D;
      Map           : Godot.RID;
      Start         : Godot.Vector3;
      End_Value     : Godot.Vector3;
      Use_Collision : Boolean := False) return Godot.Vector3;

   function Map_Get_Closest_Point
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Map      : Godot.RID;
      To_Point : Godot.Vector3) return Godot.Vector3;

   function Map_Get_Closest_Point_Normal
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Map      : Godot.RID;
      To_Point : Godot.Vector3) return Godot.Vector3;

   function Map_Get_Closest_Point_Owner
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Map      : Godot.RID;
      To_Point : Godot.Vector3) return Godot.RID;

   --  Godot types: the result is Array[RID].
   function Map_Get_Links (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Godot.GArray;

   --  Godot types: the result is Array[RID].
   function Map_Get_Regions (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Godot.GArray;

   --  Godot types: the result is Array[RID].
   function Map_Get_Agents (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Godot.GArray;

   --  Godot types: the result is Array[RID].
   function Map_Get_Obstacles
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Godot.GArray;

   procedure Map_Force_Update (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID);

   function Map_Get_Iteration_Id
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Interfaces.Unsigned_32;

   procedure Map_Set_Use_Async_Iterations
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Map     : Godot.RID;
      Enabled : Boolean);

   function Map_Get_Use_Async_Iterations
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Boolean;

   function Map_Get_Random_Point
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Map               : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32;
      Uniformly         : Boolean) return Godot.Vector3;

   procedure Query_Path
     (Self         : Godot.NavigationServer3D.NavigationServer3D;
      Parameters   : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D'Class;
      Result_Value : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D'Class;
      Callback     : Godot.Callable := Godot.Empty);

   function Region_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID;

   function Region_Get_Iteration_Id
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Interfaces.Unsigned_32;

   procedure Region_Set_Use_Async_Iterations
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Region  : Godot.RID;
      Enabled : Boolean);

   function Region_Get_Use_Async_Iterations
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Boolean;

   procedure Region_Set_Enabled
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Region  : Godot.RID;
      Enabled : Boolean);

   function Region_Get_Enabled
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Boolean;

   procedure Region_Set_Use_Edge_Connections
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Region  : Godot.RID;
      Enabled : Boolean);

   function Region_Get_Use_Edge_Connections
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Boolean;

   procedure Region_Set_Enter_Cost
     (Self       : Godot.NavigationServer3D.NavigationServer3D;
      Region     : Godot.RID;
      Enter_Cost : Float);

   function Region_Get_Enter_Cost
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Float;

   procedure Region_Set_Travel_Cost
     (Self        : Godot.NavigationServer3D.NavigationServer3D;
      Region      : Godot.RID;
      Travel_Cost : Float);

   function Region_Get_Travel_Cost
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Float;

   procedure Region_Set_Owner_Id
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Region   : Godot.RID;
      Owner_Id : Interfaces.Unsigned_64);

   function Region_Get_Owner_Id
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Interfaces.Unsigned_64;

   function Region_Owns_Point
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID;
      Point  : Godot.Vector3) return Boolean;

   procedure Region_Set_Map
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID;
      Map    : Godot.RID);

   function Region_Get_Map (Self : Godot.NavigationServer3D.NavigationServer3D; Region : Godot.RID) return Godot.RID;

   procedure Region_Set_Navigation_Layers
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Region            : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32);

   function Region_Get_Navigation_Layers
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Interfaces.Unsigned_32;

   procedure Region_Set_Transform
     (Self      : Godot.NavigationServer3D.NavigationServer3D;
      Region    : Godot.RID;
      Transform : Godot.Transform3D);

   function Region_Get_Transform
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Godot.Transform3D;

   procedure Region_Set_Navigation_Mesh
     (Self            : Godot.NavigationServer3D.NavigationServer3D;
      Region          : Godot.RID;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class);

   procedure Region_Bake_Navigation_Mesh
     (Self            : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class;
      Root_Node       : Godot.Node.Node'Class);

   function Region_Get_Connections_Count
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Integer;

   function Region_Get_Connection_Pathway_Start
     (Self       : Godot.NavigationServer3D.NavigationServer3D;
      Region     : Godot.RID;
      Connection : Integer) return Godot.Vector3;

   function Region_Get_Connection_Pathway_End
     (Self       : Godot.NavigationServer3D.NavigationServer3D;
      Region     : Godot.RID;
      Connection : Integer) return Godot.Vector3;

   function Region_Get_Closest_Point_To_Segment
     (Self          : Godot.NavigationServer3D.NavigationServer3D;
      Region        : Godot.RID;
      Start         : Godot.Vector3;
      End_Value     : Godot.Vector3;
      Use_Collision : Boolean := False) return Godot.Vector3;

   function Region_Get_Closest_Point
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Region   : Godot.RID;
      To_Point : Godot.Vector3) return Godot.Vector3;

   function Region_Get_Closest_Point_Normal
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Region   : Godot.RID;
      To_Point : Godot.Vector3) return Godot.Vector3;

   function Region_Get_Random_Point
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Region            : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32;
      Uniformly         : Boolean) return Godot.Vector3;

   function Region_Get_Bounds
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Godot.AABB;

   function Link_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID;

   function Link_Get_Iteration_Id
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Interfaces.Unsigned_32;

   procedure Link_Set_Map
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID;
      Map  : Godot.RID);

   function Link_Get_Map (Self : Godot.NavigationServer3D.NavigationServer3D; Link : Godot.RID) return Godot.RID;

   procedure Link_Set_Enabled
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Link    : Godot.RID;
      Enabled : Boolean);

   function Link_Get_Enabled (Self : Godot.NavigationServer3D.NavigationServer3D; Link : Godot.RID) return Boolean;

   procedure Link_Set_Bidirectional
     (Self          : Godot.NavigationServer3D.NavigationServer3D;
      Link          : Godot.RID;
      Bidirectional : Boolean);

   function Link_Is_Bidirectional
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Boolean;

   procedure Link_Set_Navigation_Layers
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Link              : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32);

   function Link_Get_Navigation_Layers
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Interfaces.Unsigned_32;

   procedure Link_Set_Start_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Link     : Godot.RID;
      Position : Godot.Vector3);

   function Link_Get_Start_Position
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Godot.Vector3;

   procedure Link_Set_End_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Link     : Godot.RID;
      Position : Godot.Vector3);

   function Link_Get_End_Position
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Godot.Vector3;

   procedure Link_Set_Enter_Cost
     (Self       : Godot.NavigationServer3D.NavigationServer3D;
      Link       : Godot.RID;
      Enter_Cost : Float);

   function Link_Get_Enter_Cost (Self : Godot.NavigationServer3D.NavigationServer3D; Link : Godot.RID) return Float;

   procedure Link_Set_Travel_Cost
     (Self        : Godot.NavigationServer3D.NavigationServer3D;
      Link        : Godot.RID;
      Travel_Cost : Float);

   function Link_Get_Travel_Cost (Self : Godot.NavigationServer3D.NavigationServer3D; Link : Godot.RID) return Float;

   procedure Link_Set_Owner_Id
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Link     : Godot.RID;
      Owner_Id : Interfaces.Unsigned_64);

   function Link_Get_Owner_Id
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Interfaces.Unsigned_64;

   function Agent_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID;

   procedure Agent_Set_Avoidance_Enabled
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Agent   : Godot.RID;
      Enabled : Boolean);

   function Agent_Get_Avoidance_Enabled
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Boolean;

   procedure Agent_Set_Use_3d_Avoidance
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Agent   : Godot.RID;
      Enabled : Boolean);

   function Agent_Get_Use_3d_Avoidance
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Boolean;

   procedure Agent_Set_Map
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID;
      Map   : Godot.RID);

   function Agent_Get_Map (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Godot.RID;

   procedure Agent_Set_Paused
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Agent  : Godot.RID;
      Paused : Boolean);

   function Agent_Get_Paused (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Boolean;

   procedure Agent_Set_Neighbor_Distance
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Distance : Float);

   function Agent_Get_Neighbor_Distance
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Float;

   procedure Agent_Set_Max_Neighbors
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID;
      Count : Integer);

   function Agent_Get_Max_Neighbors
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Integer;

   procedure Agent_Set_Time_Horizon_Agents
     (Self         : Godot.NavigationServer3D.NavigationServer3D;
      Agent        : Godot.RID;
      Time_Horizon : Float);

   function Agent_Get_Time_Horizon_Agents
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Float;

   procedure Agent_Set_Time_Horizon_Obstacles
     (Self         : Godot.NavigationServer3D.NavigationServer3D;
      Agent        : Godot.RID;
      Time_Horizon : Float);

   function Agent_Get_Time_Horizon_Obstacles
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Float;

   procedure Agent_Set_Radius
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Agent  : Godot.RID;
      Radius : Float);

   function Agent_Get_Radius (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Float;

   procedure Agent_Set_Height
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Agent  : Godot.RID;
      Height : Float);

   function Agent_Get_Height (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Float;

   procedure Agent_Set_Max_Speed
     (Self      : Godot.NavigationServer3D.NavigationServer3D;
      Agent     : Godot.RID;
      Max_Speed : Float);

   function Agent_Get_Max_Speed (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Float;

   procedure Agent_Set_Velocity_Forced
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Velocity : Godot.Vector3);

   procedure Agent_Set_Velocity
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Velocity : Godot.Vector3);

   function Agent_Get_Velocity
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Godot.Vector3;

   procedure Agent_Set_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Position : Godot.Vector3);

   function Agent_Get_Position
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Godot.Vector3;

   function Agent_Is_Map_Changed
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Boolean;

   procedure Agent_Set_Avoidance_Callback
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Callback : Godot.Callable);

   function Agent_Has_Avoidance_Callback
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Boolean;

   procedure Agent_Set_Avoidance_Layers
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Agent  : Godot.RID;
      Layers : Interfaces.Unsigned_32);

   function Agent_Get_Avoidance_Layers
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Interfaces.Unsigned_32;

   procedure Agent_Set_Avoidance_Mask
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID;
      Mask  : Interfaces.Unsigned_32);

   function Agent_Get_Avoidance_Mask
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Interfaces.Unsigned_32;

   procedure Agent_Set_Avoidance_Priority
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Priority : Float);

   function Agent_Get_Avoidance_Priority
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Float;

   function Obstacle_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID;

   procedure Obstacle_Set_Avoidance_Enabled
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Enabled  : Boolean);

   function Obstacle_Get_Avoidance_Enabled
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Boolean;

   procedure Obstacle_Set_Use_3d_Avoidance
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Enabled  : Boolean);

   function Obstacle_Get_Use_3d_Avoidance
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Boolean;

   procedure Obstacle_Set_Map
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Map      : Godot.RID);

   function Obstacle_Get_Map
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Godot.RID;

   procedure Obstacle_Set_Paused
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Paused   : Boolean);

   function Obstacle_Get_Paused
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Boolean;

   procedure Obstacle_Set_Radius
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Radius   : Float);

   function Obstacle_Get_Radius
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Float;

   procedure Obstacle_Set_Height
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Height   : Float);

   function Obstacle_Get_Height
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Float;

   procedure Obstacle_Set_Velocity
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Velocity : Godot.Vector3);

   function Obstacle_Get_Velocity
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Godot.Vector3;

   procedure Obstacle_Set_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Position : Godot.Vector3);

   function Obstacle_Get_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Godot.Vector3;

   procedure Obstacle_Set_Vertices
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Vertices : Godot.PackedVector3Array);

   function Obstacle_Get_Vertices
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Godot.PackedVector3Array;

   procedure Obstacle_Set_Avoidance_Layers
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Layers   : Interfaces.Unsigned_32);

   function Obstacle_Get_Avoidance_Layers
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Interfaces.Unsigned_32;

   procedure Parse_Source_Geometry_Data
     (Self                 : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Root_Node            : Godot.Node.Node'Class;
      Callback             : Godot.Callable := Godot.Empty);

   procedure Bake_From_Source_Geometry_Data
     (Self                 : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty);

   procedure Bake_From_Source_Geometry_Data_Async
     (Self                 : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty);

   function Is_Baking_Navigation_Mesh
     (Self            : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class) return Boolean;

   function Source_Geometry_Parser_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID;

   procedure Source_Geometry_Parser_Set_Callback
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Parser   : Godot.RID;
      Callback : Godot.Callable);

   function Simplify_Path
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Path    : Godot.PackedVector3Array;
      Epsilon : Float) return Godot.PackedVector3Array;

   procedure Free_Rid (Self : Godot.NavigationServer3D.NavigationServer3D; Rid_Value : Godot.RID);

   procedure Set_Active (Self : Godot.NavigationServer3D.NavigationServer3D; Active : Boolean);

   procedure Set_Debug_Enabled (Self : Godot.NavigationServer3D.NavigationServer3D; Enabled : Boolean);

   function Get_Debug_Enabled (Self : Godot.NavigationServer3D.NavigationServer3D) return Boolean;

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
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.NavigationServer3D;
