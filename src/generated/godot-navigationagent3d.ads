--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.NavigationPathQueryParameters3D;
limited with Godot.NavigationPathQueryResult3D;

package Godot.NavigationAgent3D is

   --  A 3D agent used to pathfind to a position while avoiding obstacles.
   --
   --  A 3D agent used to pathfind to a position while avoiding static and dynamic obstacles. The calculation can
   --  be used by the parent node to dynamically move it along the path. Requires navigation data to work
   --  correctly.
   --  Dynamic obstacles are avoided using RVO collision avoidance. Avoidance is computed before physics, so the
   --  pathfinding information can be used safely in the physics step.
   --  Note: After setting the target_position property, the Get_Next_Path_Position method must be used once
   --  every physics frame to update the internal path logic of the navigation agent. The vector position it
   --  returns should be used as the next movement position for the agent's parent node.
   --  Note: Several methods of this class, such as Get_Next_Path_Position, can trigger a new path calculation.
   --  Calling these in your callback to an agent's signal, such as waypoint_reached, can cause infinite
   --  recursion. It is recommended to call these methods in the physics step or, alternatively, delay their call
   --  until the end of the frame (see Object.Call_Deferred or Object.CONNECT_DEFERRED).
   type NavigationAgent3D is new Godot.Node.Node with null record;

   --  A new NavigationAgent3D, like NavigationAgent3D.new () in GDScript.
   function Create return NavigationAgent3D'Class;

   --  Returns the RID of this agent on the NavigationServer3D.
   function Get_Rid (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.RID;

   --  If true the agent is registered for an RVO avoidance callback on the NavigationServer3D. When velocity is
   --  set and the processing is completed a safe_velocity Vector3 is received with a signal connection to
   --  velocity_computed. Avoidance processing with many registered agents has a significant performance cost and
   --  should only be enabled on agents that currently require it.
   procedure Set_Avoidance_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   --  If true the agent is registered for an RVO avoidance callback on the NavigationServer3D. When velocity is
   --  set and the processing is completed a safe_velocity Vector3 is received with a signal connection to
   --  velocity_computed. Avoidance processing with many registered agents has a significant performance cost and
   --  should only be enabled on agents that currently require it.
   function Get_Avoidance_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   --  The distance threshold before a path point is considered to be reached. This allows agents to not have to
   --  hit a path point on the path exactly, but only to reach its general area. If this value is set too high,
   --  the NavigationAgent will skip points on the path, which can lead to it leaving the navigation mesh. If
   --  this value is set too low, the NavigationAgent will be stuck in a repath loop because it will constantly
   --  overshoot the distance to the next point on each physics frame update.
   procedure Set_Path_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Desired_Distance : Float);

   --  The distance threshold before a path point is considered to be reached. This allows agents to not have to
   --  hit a path point on the path exactly, but only to reach its general area. If this value is set too high,
   --  the NavigationAgent will skip points on the path, which can lead to it leaving the navigation mesh. If
   --  this value is set too low, the NavigationAgent will be stuck in a repath loop because it will constantly
   --  overshoot the distance to the next point on each physics frame update.
   function Get_Path_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  The distance threshold before the target is considered to be reached. On reaching the target,
   --  target_reached is emitted and navigation ends (see Is_Navigation_Finished and navigation_finished).
   --  You can make navigation end early by setting this property to a value greater than path_desired_distance
   --  (navigation will end before reaching the last waypoint).
   --  You can also make navigation end closer to the target than each individual path position by setting this
   --  property to a value lower than path_desired_distance (navigation won't immediately end when reaching the
   --  last waypoint). However, if the value set is too low, the agent will be stuck in a repath loop because it
   --  will constantly overshoot the distance to the target on each physics frame update.
   procedure Set_Target_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Desired_Distance : Float);

   --  The distance threshold before the target is considered to be reached. On reaching the target,
   --  target_reached is emitted and navigation ends (see Is_Navigation_Finished and navigation_finished).
   --  You can make navigation end early by setting this property to a value greater than path_desired_distance
   --  (navigation will end before reaching the last waypoint).
   --  You can also make navigation end closer to the target than each individual path position by setting this
   --  property to a value lower than path_desired_distance (navigation won't immediately end when reaching the
   --  last waypoint). However, if the value set is too low, the agent will be stuck in a repath loop because it
   --  will constantly overshoot the distance to the target on each physics frame update.
   function Get_Target_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  The radius of the avoidance agent. This is the "body" of the avoidance agent and not the avoidance
   --  maneuver starting radius (which is controlled by neighbor_distance).
   --  Does not affect normal pathfinding. To change an actor's pathfinding radius bake NavigationMesh resources
   --  with a different NavigationMesh.agent_radius property and use different navigation maps for each actor
   --  size.
   procedure Set_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D; Radius : Float);

   --  The radius of the avoidance agent. This is the "body" of the avoidance agent and not the avoidance
   --  maneuver starting radius (which is controlled by neighbor_distance).
   --  Does not affect normal pathfinding. To change an actor's pathfinding radius bake NavigationMesh resources
   --  with a different NavigationMesh.agent_radius property and use different navigation maps for each actor
   --  size.
   function Get_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  The height of the avoidance agent. Agents will ignore other agents or obstacles that are above or below
   --  their current position + height in 2D avoidance. Does nothing in 3D avoidance which uses radius spheres
   --  alone.
   procedure Set_Height (Self : Godot.NavigationAgent3D.NavigationAgent3D; Height : Float);

   --  The height of the avoidance agent. Agents will ignore other agents or obstacles that are above or below
   --  their current position + height in 2D avoidance. Does nothing in 3D avoidance which uses radius spheres
   --  alone.
   function Get_Height (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  The height offset is subtracted from the y-axis value of any vector path position for this
   --  NavigationAgent. The NavigationAgent height offset does not change or influence the navigation mesh or
   --  pathfinding query result. Additional navigation maps that use regions with navigation meshes that the
   --  developer baked with appropriate agent radius or height values are required to support different-sized
   --  agents.
   procedure Set_Path_Height_Offset (Self : Godot.NavigationAgent3D.NavigationAgent3D; Path_Height_Offset : Float);

   --  The height offset is subtracted from the y-axis value of any vector path position for this
   --  NavigationAgent. The NavigationAgent height offset does not change or influence the navigation mesh or
   --  pathfinding query result. Additional navigation maps that use regions with navigation meshes that the
   --  developer baked with appropriate agent radius or height values are required to support different-sized
   --  agents.
   function Get_Path_Height_Offset (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  If true, the agent calculates avoidance velocities in 3D omnidirectionally, e.g. for games that take place
   --  in air, underwater or space. Agents using 3D avoidance only avoid other agents using 3D avoidance, and
   --  react to radius-based avoidance obstacles. They ignore any vertex-based obstacles.
   --  If false, the agent calculates avoidance velocities in 2D along the x and z-axes, ignoring the y-axis.
   --  Agents using 2D avoidance only avoid other agents using 2D avoidance, and react to radius-based avoidance
   --  obstacles or vertex-based avoidance obstacles. Other agents using 2D avoidance that are below or above
   --  their current position including height are ignored.
   procedure Set_Use_3d_Avoidance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   --  If true, the agent calculates avoidance velocities in 3D omnidirectionally, e.g. for games that take place
   --  in air, underwater or space. Agents using 3D avoidance only avoid other agents using 3D avoidance, and
   --  react to radius-based avoidance obstacles. They ignore any vertex-based obstacles.
   --  If false, the agent calculates avoidance velocities in 2D along the x and z-axes, ignoring the y-axis.
   --  Agents using 2D avoidance only avoid other agents using 2D avoidance, and react to radius-based avoidance
   --  obstacles or vertex-based avoidance obstacles. Other agents using 2D avoidance that are below or above
   --  their current position including height are ignored.
   function Get_Use_3d_Avoidance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   --  If true, and the agent uses 2D avoidance, it will remember the set y-axis velocity and reapply it after
   --  the avoidance step. While 2D avoidance has no y-axis and simulates on a flat plane this setting can help
   --  to soften the most obvious clipping on uneven 3D geometry.
   procedure Set_Keep_Y_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   --  If true, and the agent uses 2D avoidance, it will remember the set y-axis velocity and reapply it after
   --  the avoidance step. While 2D avoidance has no y-axis and simulates on a flat plane this setting can help
   --  to soften the most obvious clipping on uneven 3D geometry.
   function Get_Keep_Y_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   --  The distance to search for other agents.
   procedure Set_Neighbor_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Neighbor_Distance : Float);

   --  The distance to search for other agents.
   function Get_Neighbor_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  The maximum number of neighbors for the agent to consider.
   procedure Set_Max_Neighbors (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Neighbors : Integer);

   --  The maximum number of neighbors for the agent to consider.
   function Get_Max_Neighbors (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Integer;

   --  The minimal amount of time for which this agent's velocities, that are computed with the collision
   --  avoidance algorithm, are safe with respect to other agents. The larger the number, the sooner the agent
   --  will respond to other agents, but less freedom in choosing its velocities. A too high value will slow down
   --  agent movement considerably. Must be positive.
   procedure Set_Time_Horizon_Agents (Self : Godot.NavigationAgent3D.NavigationAgent3D; Time_Horizon : Float);

   --  The minimal amount of time for which this agent's velocities, that are computed with the collision
   --  avoidance algorithm, are safe with respect to other agents. The larger the number, the sooner the agent
   --  will respond to other agents, but less freedom in choosing its velocities. A too high value will slow down
   --  agent movement considerably. Must be positive.
   function Get_Time_Horizon_Agents (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  The minimal amount of time for which this agent's velocities, that are computed with the collision
   --  avoidance algorithm, are safe with respect to static avoidance obstacles. The larger the number, the
   --  sooner the agent will respond to static avoidance obstacles, but less freedom in choosing its velocities.
   --  A too high value will slow down agent movement considerably. Must be positive.
   procedure Set_Time_Horizon_Obstacles (Self : Godot.NavigationAgent3D.NavigationAgent3D; Time_Horizon : Float);

   --  The minimal amount of time for which this agent's velocities, that are computed with the collision
   --  avoidance algorithm, are safe with respect to static avoidance obstacles. The larger the number, the
   --  sooner the agent will respond to static avoidance obstacles, but less freedom in choosing its velocities.
   --  A too high value will slow down agent movement considerably. Must be positive.
   function Get_Time_Horizon_Obstacles (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  The maximum speed that an agent can move.
   procedure Set_Max_Speed (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Speed : Float);

   --  The maximum speed that an agent can move.
   function Get_Max_Speed (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  The maximum distance the agent is allowed away from the ideal path to the final position. This can happen
   --  due to trying to avoid collisions. When the maximum distance is exceeded, it recalculates the ideal path.
   procedure Set_Path_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Speed : Float);

   --  The maximum distance the agent is allowed away from the ideal path to the final position. This can happen
   --  due to trying to avoid collisions. When the maximum distance is exceeded, it recalculates the ideal path.
   function Get_Path_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  A bitfield determining which navigation layers of navigation regions this agent will use to calculate a
   --  path. Changing it during runtime will clear the current navigation path and generate a new one, according
   --  to the new navigation layers.
   procedure Set_Navigation_Layers
     (Self              : Godot.NavigationAgent3D.NavigationAgent3D;
      Navigation_Layers : Interfaces.Unsigned_32);

   --  A bitfield determining which navigation layers of navigation regions this agent will use to calculate a
   --  path. Changing it during runtime will clear the current navigation path and generate a new one, according
   --  to the new navigation layers.
   function Get_Navigation_Layers (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the navigation_layers bitmask, given a
   --  Layer_Number between 1 and 32.
   procedure Set_Navigation_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the navigation_layers bitmask is enabled, given a
   --  Layer_Number between 1 and 32.
   function Get_Navigation_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer) return Boolean;

   --  The pathfinding algorithm used in the path query.
   procedure Set_Pathfinding_Algorithm
     (Self                  : Godot.NavigationAgent3D.NavigationAgent3D;
      Pathfinding_Algorithm : Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm);

   --  The pathfinding algorithm used in the path query.
   function Get_Pathfinding_Algorithm
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm;

   --  The path postprocessing applied to the raw path corridor found by the pathfinding_algorithm.
   procedure Set_Path_Postprocessing
     (Self                : Godot.NavigationAgent3D.NavigationAgent3D;
      Path_Postprocessing : Godot.NavigationPathQueryParameters3D.PathPostProcessing);

   --  The path postprocessing applied to the raw path corridor found by the pathfinding_algorithm.
   function Get_Path_Postprocessing
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryParameters3D.PathPostProcessing;

   --  Additional information to return with the navigation path.
   procedure Set_Path_Metadata_Flags
     (Self  : Godot.NavigationAgent3D.NavigationAgent3D;
      Flags : Godot.NavigationPathQueryParameters3D.PathMetadataFlags);

   --  Additional information to return with the navigation path.
   function Get_Path_Metadata_Flags
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryParameters3D.PathMetadataFlags;

   --  Sets the RID of the navigation map this NavigationAgent node should use and also updates the agent on the
   --  NavigationServer.
   procedure Set_Navigation_Map (Self : Godot.NavigationAgent3D.NavigationAgent3D; Navigation_Map : Godot.RID);

   --  Returns the RID of the navigation map for this NavigationAgent node. This function returns always the map
   --  set on the NavigationAgent node and not the map of the abstract agent on the NavigationServer. If the
   --  agent map is changed directly with the NavigationServer API the NavigationAgent node will not be aware of
   --  the map change. Use Set_Navigation_Map to change the navigation map for the NavigationAgent and also
   --  update the agent on the NavigationServer.
   function Get_Navigation_Map (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.RID;

   --  If set, a new navigation path from the current agent position to the target_position is requested from the
   --  NavigationServer.
   procedure Set_Target_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D; Position : Godot.Vector3);

   --  If set, a new navigation path from the current agent position to the target_position is requested from the
   --  NavigationServer.
   function Get_Target_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3;

   --  If true a simplified version of the path will be returned with less critical path points removed. The
   --  simplification amount is controlled by simplify_epsilon. The simplification uses a variant of
   --  Ramer-Douglas-Peucker algorithm for curve point decimation.
   --  Path simplification can be helpful to mitigate various path following issues that can arise with certain
   --  agent types and script behaviors. E.g. "steering" agents or avoidance in "open fields".
   procedure Set_Simplify_Path (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   --  If true a simplified version of the path will be returned with less critical path points removed. The
   --  simplification amount is controlled by simplify_epsilon. The simplification uses a variant of
   --  Ramer-Douglas-Peucker algorithm for curve point decimation.
   --  Path simplification can be helpful to mitigate various path following issues that can arise with certain
   --  agent types and script behaviors. E.g. "steering" agents or avoidance in "open fields".
   function Get_Simplify_Path (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   --  The path simplification amount in world units.
   procedure Set_Simplify_Epsilon (Self : Godot.NavigationAgent3D.NavigationAgent3D; Epsilon : Float);

   --  The path simplification amount in world units.
   function Get_Simplify_Epsilon (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  The maximum allowed length of the returned path in world units. A path will be clipped when going over
   --  this length.
   procedure Set_Path_Return_Max_Length (Self : Godot.NavigationAgent3D.NavigationAgent3D; Length : Float);

   --  The maximum allowed length of the returned path in world units. A path will be clipped when going over
   --  this length.
   function Get_Path_Return_Max_Length (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  The maximum allowed radius in world units that the returned path can be from the path start. The path will
   --  be clipped when going over this radius. Compared to path_return_max_length, this allows the agent to go
   --  that much further, if they need to walk around a corner.
   --  Note: This will perform a sphere clip considering only the actual navigation mesh path points with the
   --  first path position being the sphere's center.
   procedure Set_Path_Return_Max_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D; Radius : Float);

   --  The maximum allowed radius in world units that the returned path can be from the path start. The path will
   --  be clipped when going over this radius. Compared to path_return_max_length, this allows the agent to go
   --  that much further, if they need to walk around a corner.
   --  Note: This will perform a sphere clip considering only the actual navigation mesh path points with the
   --  first path position being the sphere's center.
   function Get_Path_Return_Max_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  The maximum number of polygons that are searched before the pathfinding cancels the search for a path to
   --  the (possibly unreachable or very far away) target position polygon. In this case the pathfinding resets
   --  and builds a path from the start polygon to the polygon that was found closest to the target position so
   --  far. A value of 0 or below counts as unlimited. In case of unlimited the pathfinding will search all
   --  polygons connected with the start polygon until either the target position polygon is found or all
   --  available polygon search options are exhausted.
   procedure Set_Path_Search_Max_Polygons (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Polygons : Integer);

   --  The maximum number of polygons that are searched before the pathfinding cancels the search for a path to
   --  the (possibly unreachable or very far away) target position polygon. In this case the pathfinding resets
   --  and builds a path from the start polygon to the polygon that was found closest to the target position so
   --  far. A value of 0 or below counts as unlimited. In case of unlimited the pathfinding will search all
   --  polygons connected with the start polygon until either the target position polygon is found or all
   --  available polygon search options are exhausted.
   function Get_Path_Search_Max_Polygons (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Integer;

   --  The maximum distance a searched polygon can be away from the start polygon before the pathfinding cancels
   --  the search for a path to the (possibly unreachable or very far away) target position polygon. In this case
   --  the pathfinding resets and builds a path from the start polygon to the polygon that was found closest to
   --  the target position so far. A value of 0 or below counts as unlimited. In case of unlimited the
   --  pathfinding will search all polygons connected with the start polygon until either the target position
   --  polygon is found or all available polygon search options are exhausted.
   procedure Set_Path_Search_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Distance : Float);

   --  The maximum distance a searched polygon can be away from the start polygon before the pathfinding cancels
   --  the search for a path to the (possibly unreachable or very far away) target position polygon. In this case
   --  the pathfinding resets and builds a path from the start polygon to the polygon that was found closest to
   --  the target position so far. A value of 0 or below counts as unlimited. In case of unlimited the
   --  pathfinding will search all polygons connected with the start polygon until either the target position
   --  polygon is found or all available polygon search options are exhausted.
   function Get_Path_Search_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  Returns the length of the currently calculated path. The returned value is 0.0, if the path is still
   --  calculating or no calculation has been requested yet.
   function Get_Path_Length (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  Returns the next position in global coordinates that can be moved to, making sure that there are no static
   --  objects in the way. If the agent does not have a navigation path, it will return the position of the
   --  agent's parent. The use of this function once every physics frame is required to update the internal path
   --  logic of the NavigationAgent.
   function Get_Next_Path_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3;

   --  Replaces the internal velocity in the collision avoidance simulation with Velocity. When an agent is
   --  teleported to a new position this function should be used in the same frame. If called frequently this
   --  function can get agents stuck.
   procedure Set_Velocity_Forced (Self : Godot.NavigationAgent3D.NavigationAgent3D; Velocity : Godot.Vector3);

   --  Sets the new wanted velocity for the agent. The avoidance simulation will try to fulfill this velocity if
   --  possible but will modify it to avoid collision with other agents and obstacles. When an agent is
   --  teleported to a new position, use Set_Velocity_Forced as well to reset the internal simulation velocity.
   procedure Set_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D; Velocity : Godot.Vector3);

   --  Sets the new wanted velocity for the agent. The avoidance simulation will try to fulfill this velocity if
   --  possible but will modify it to avoid collision with other agents and obstacles. When an agent is
   --  teleported to a new position, use Set_Velocity_Forced as well to reset the internal simulation velocity.
   function Get_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3;

   --  Returns the distance to the target position, using the agent's global position. The user must set
   --  target_position in order for this to be accurate.
   function Distance_To_Target (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  Returns the path query result for the path the agent is currently following.
   function Get_Current_Navigation_Result
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D'Class;

   --  Returns this agent's current path from start to finish in global coordinates. The path only updates when
   --  the target position is changed or the agent requires a repath. The path array is not intended to be used
   --  in direct path movement as the agent has its own internal path logic that would get corrupted by changing
   --  the path array manually. Use the intended Get_Next_Path_Position once every physics frame to receive the
   --  next path point for the agent's movement as this function also updates the internal path logic.
   function Get_Current_Navigation_Path
     (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.PackedVector3Array;

   --  Returns which index the agent is currently on in the navigation path's PackedVector3Array.
   function Get_Current_Navigation_Path_Index (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Integer;

   --  Returns true if the agent reached the target, i.e. the agent moved within target_desired_distance of the
   --  target_position. It may not always be possible to reach the target but it should always be possible to
   --  reach the final position. See Get_Final_Position.
   function Is_Target_Reached (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   --  Returns true if Get_Final_Position is within target_desired_distance of the target_position.
   function Is_Target_Reachable (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   --  Returns true if the agent's navigation has finished. If the target is reachable, navigation ends when the
   --  target is reached. If the target is unreachable, navigation ends when the last waypoint of the path is
   --  reached.
   --  Note: While true prefer to stop calling update functions like Get_Next_Path_Position. This avoids
   --  jittering the standing agent due to calling repeated path updates.
   function Is_Navigation_Finished (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   --  Returns the reachable final position of the current navigation path in global coordinates. This position
   --  can change if the agent needs to update the navigation path which makes the agent emit the path_changed
   --  signal.
   function Get_Final_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3;

   --  A bitfield determining the avoidance layers for this NavigationAgent. Other agents with a matching bit on
   --  the avoidance_mask will avoid this agent.
   procedure Set_Avoidance_Layers (Self : Godot.NavigationAgent3D.NavigationAgent3D; Layers : Interfaces.Unsigned_32);

   --  A bitfield determining the avoidance layers for this NavigationAgent. Other agents with a matching bit on
   --  the avoidance_mask will avoid this agent.
   function Get_Avoidance_Layers (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Interfaces.Unsigned_32;

   --  A bitfield determining what other avoidance agents and obstacles this NavigationAgent will avoid when a
   --  bit matches at least one of their avoidance_layers.
   procedure Set_Avoidance_Mask (Self : Godot.NavigationAgent3D.NavigationAgent3D; Mask : Interfaces.Unsigned_32);

   --  A bitfield determining what other avoidance agents and obstacles this NavigationAgent will avoid when a
   --  bit matches at least one of their avoidance_layers.
   function Get_Avoidance_Mask (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the avoidance_layers bitmask, given a
   --  Layer_Number between 1 and 32.
   procedure Set_Avoidance_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the avoidance_layers bitmask is enabled, given a
   --  Layer_Number between 1 and 32.
   function Get_Avoidance_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer) return Boolean;

   --  Based on Value, enables or disables the specified mask in the avoidance_mask bitmask, given a Mask_Number
   --  between 1 and 32.
   procedure Set_Avoidance_Mask_Value
     (Self        : Godot.NavigationAgent3D.NavigationAgent3D;
      Mask_Number : Integer;
      Value       : Boolean);

   --  Returns whether or not the specified mask of the avoidance_mask bitmask is enabled, given a Mask_Number
   --  between 1 and 32.
   function Get_Avoidance_Mask_Value
     (Self        : Godot.NavigationAgent3D.NavigationAgent3D;
      Mask_Number : Integer) return Boolean;

   --  The agent does not adjust the velocity for other agents that would match the avoidance_mask but have a
   --  lower avoidance_priority. This in turn makes the other agents with lower priority adjust their velocities
   --  even more to avoid collision with this agent.
   procedure Set_Avoidance_Priority (Self : Godot.NavigationAgent3D.NavigationAgent3D; Priority : Float);

   --  The agent does not adjust the velocity for other agents that would match the avoidance_mask but have a
   --  lower avoidance_priority. This in turn makes the other agents with lower priority adjust their velocities
   --  even more to avoid collision with this agent.
   function Get_Avoidance_Priority (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  If true shows debug visuals for this agent.
   procedure Set_Debug_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   --  If true shows debug visuals for this agent.
   function Get_Debug_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   --  If true uses the defined debug_path_custom_color for this agent instead of global color.
   procedure Set_Debug_Use_Custom (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   --  If true uses the defined debug_path_custom_color for this agent instead of global color.
   function Get_Debug_Use_Custom (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   --  If debug_use_custom is true uses this color for this agent instead of global color.
   procedure Set_Debug_Path_Custom_Color
     (Self        : Godot.NavigationAgent3D.NavigationAgent3D;
      Color_Value : Godot.Color);

   --  If debug_use_custom is true uses this color for this agent instead of global color.
   function Get_Debug_Path_Custom_Color (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Color;

   --  If debug_use_custom is true uses this rasterized point size for rendering path points for this agent
   --  instead of global point size.
   procedure Set_Debug_Path_Custom_Point_Size (Self : Godot.NavigationAgent3D.NavigationAgent3D; Point_Size : Float);

   --  If debug_use_custom is true uses this rasterized point size for rendering path points for this agent
   --  instead of global point size.
   function Get_Debug_Path_Custom_Point_Size (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  Make Extended, an Ada type derived from NavigationAgent3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationAgent3D.NavigationAgent3D with private;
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
        (Extended, Name, "NavigationAgent3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.NavigationAgent3D;
