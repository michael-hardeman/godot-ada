--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.NavigationPathQueryParameters3D;
with Godot.NavigationPathQueryResult3D;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.NavigationAgent3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationAgent3D.NavigationAgent3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return NavigationAgent3D'Class is
   begin
      return NavigationAgent3D'Class (Runtime.Construct_Object ("NavigationAgent3D", NavigationAgent3D'Tag));
   end Create;

   Get_Rid_Bind : Runtime.Method_Cache;

   function Get_Rid (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Rid_Bind, "NavigationAgent3D", "get_rid", 2944877500, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rid;

   Set_Avoidance_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Avoidance_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Avoidance_Enabled_Bind, "NavigationAgent3D", "set_avoidance_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Avoidance_Enabled;

   Get_Avoidance_Enabled_Bind : Runtime.Method_Cache;

   function Get_Avoidance_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Avoidance_Enabled_Bind, "NavigationAgent3D", "get_avoidance_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Avoidance_Enabled;

   Set_Path_Desired_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Path_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Desired_Distance : Float) is
      Desired_Distance_Argument : aliased constant Long_Float := Long_Float (Desired_Distance);
   begin
      Runtime.Call (Set_Path_Desired_Distance_Bind, "NavigationAgent3D", "set_path_desired_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Desired_Distance_Argument'Address], System.Null_Address);
   end Set_Path_Desired_Distance;

   Get_Path_Desired_Distance_Bind : Runtime.Method_Cache;

   function Get_Path_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Desired_Distance_Bind, "NavigationAgent3D", "get_path_desired_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Desired_Distance;

   Set_Target_Desired_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Target_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Desired_Distance : Float) is
      Desired_Distance_Argument : aliased constant Long_Float := Long_Float (Desired_Distance);
   begin
      Runtime.Call (Set_Target_Desired_Distance_Bind, "NavigationAgent3D", "set_target_desired_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Desired_Distance_Argument'Address], System.Null_Address);
   end Set_Target_Desired_Distance;

   Get_Target_Desired_Distance_Bind : Runtime.Method_Cache;

   function Get_Target_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Target_Desired_Distance_Bind, "NavigationAgent3D", "get_target_desired_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Target_Desired_Distance;

   Set_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Radius_Bind, "NavigationAgent3D", "set_radius", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Radius;

   Get_Radius_Bind : Runtime.Method_Cache;

   function Get_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Radius_Bind, "NavigationAgent3D", "get_radius", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Radius;

   Set_Height_Bind : Runtime.Method_Cache;

   procedure Set_Height (Self : Godot.NavigationAgent3D.NavigationAgent3D; Height : Float) is
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
   begin
      Runtime.Call (Set_Height_Bind, "NavigationAgent3D", "set_height", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Height_Argument'Address], System.Null_Address);
   end Set_Height;

   Get_Height_Bind : Runtime.Method_Cache;

   function Get_Height (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Height_Bind, "NavigationAgent3D", "get_height", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Height;

   Set_Path_Height_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Path_Height_Offset (Self : Godot.NavigationAgent3D.NavigationAgent3D; Path_Height_Offset : Float) is
      Path_Height_Offset_Argument : aliased constant Long_Float := Long_Float (Path_Height_Offset);
   begin
      Runtime.Call (Set_Path_Height_Offset_Bind, "NavigationAgent3D", "set_path_height_offset", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Path_Height_Offset_Argument'Address], System.Null_Address);
   end Set_Path_Height_Offset;

   Get_Path_Height_Offset_Bind : Runtime.Method_Cache;

   function Get_Path_Height_Offset (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Height_Offset_Bind, "NavigationAgent3D", "get_path_height_offset", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Height_Offset;

   Set_Use_3d_Avoidance_Bind : Runtime.Method_Cache;

   procedure Set_Use_3d_Avoidance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Use_3d_Avoidance_Bind, "NavigationAgent3D", "set_use_3d_avoidance", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Use_3d_Avoidance;

   Get_Use_3d_Avoidance_Bind : Runtime.Method_Cache;

   function Get_Use_3d_Avoidance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_3d_Avoidance_Bind, "NavigationAgent3D", "get_use_3d_avoidance", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_3d_Avoidance;

   Set_Keep_Y_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Keep_Y_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Keep_Y_Velocity_Bind, "NavigationAgent3D", "set_keep_y_velocity", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Keep_Y_Velocity;

   Get_Keep_Y_Velocity_Bind : Runtime.Method_Cache;

   function Get_Keep_Y_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Keep_Y_Velocity_Bind, "NavigationAgent3D", "get_keep_y_velocity", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Keep_Y_Velocity;

   Set_Neighbor_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Neighbor_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Neighbor_Distance : Float) is
      Neighbor_Distance_Argument : aliased constant Long_Float := Long_Float (Neighbor_Distance);
   begin
      Runtime.Call (Set_Neighbor_Distance_Bind, "NavigationAgent3D", "set_neighbor_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Neighbor_Distance_Argument'Address], System.Null_Address);
   end Set_Neighbor_Distance;

   Get_Neighbor_Distance_Bind : Runtime.Method_Cache;

   function Get_Neighbor_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Neighbor_Distance_Bind, "NavigationAgent3D", "get_neighbor_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Neighbor_Distance;

   Set_Max_Neighbors_Bind : Runtime.Method_Cache;

   procedure Set_Max_Neighbors (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Neighbors : Integer) is
      Max_Neighbors_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Neighbors);
   begin
      Runtime.Call (Set_Max_Neighbors_Bind, "NavigationAgent3D", "set_max_neighbors", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Neighbors_Argument'Address], System.Null_Address);
   end Set_Max_Neighbors;

   Get_Max_Neighbors_Bind : Runtime.Method_Cache;

   function Get_Max_Neighbors (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Neighbors_Bind, "NavigationAgent3D", "get_max_neighbors", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Neighbors;

   Set_Time_Horizon_Agents_Bind : Runtime.Method_Cache;

   procedure Set_Time_Horizon_Agents (Self : Godot.NavigationAgent3D.NavigationAgent3D; Time_Horizon : Float) is
      Time_Horizon_Argument : aliased constant Long_Float := Long_Float (Time_Horizon);
   begin
      Runtime.Call (Set_Time_Horizon_Agents_Bind, "NavigationAgent3D", "set_time_horizon_agents", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Time_Horizon_Argument'Address], System.Null_Address);
   end Set_Time_Horizon_Agents;

   Get_Time_Horizon_Agents_Bind : Runtime.Method_Cache;

   function Get_Time_Horizon_Agents (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Time_Horizon_Agents_Bind, "NavigationAgent3D", "get_time_horizon_agents", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Time_Horizon_Agents;

   Set_Time_Horizon_Obstacles_Bind : Runtime.Method_Cache;

   procedure Set_Time_Horizon_Obstacles (Self : Godot.NavigationAgent3D.NavigationAgent3D; Time_Horizon : Float) is
      Time_Horizon_Argument : aliased constant Long_Float := Long_Float (Time_Horizon);
   begin
      Runtime.Call (Set_Time_Horizon_Obstacles_Bind, "NavigationAgent3D", "set_time_horizon_obstacles", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Time_Horizon_Argument'Address], System.Null_Address);
   end Set_Time_Horizon_Obstacles;

   Get_Time_Horizon_Obstacles_Bind : Runtime.Method_Cache;

   function Get_Time_Horizon_Obstacles (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Time_Horizon_Obstacles_Bind, "NavigationAgent3D", "get_time_horizon_obstacles", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Time_Horizon_Obstacles;

   Set_Max_Speed_Bind : Runtime.Method_Cache;

   procedure Set_Max_Speed (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Speed : Float) is
      Max_Speed_Argument : aliased constant Long_Float := Long_Float (Max_Speed);
   begin
      Runtime.Call (Set_Max_Speed_Bind, "NavigationAgent3D", "set_max_speed", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Speed_Argument'Address], System.Null_Address);
   end Set_Max_Speed;

   Get_Max_Speed_Bind : Runtime.Method_Cache;

   function Get_Max_Speed (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Speed_Bind, "NavigationAgent3D", "get_max_speed", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Max_Speed;

   Set_Path_Max_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Path_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Speed : Float) is
      Max_Speed_Argument : aliased constant Long_Float := Long_Float (Max_Speed);
   begin
      Runtime.Call (Set_Path_Max_Distance_Bind, "NavigationAgent3D", "set_path_max_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Speed_Argument'Address], System.Null_Address);
   end Set_Path_Max_Distance;

   Get_Path_Max_Distance_Bind : Runtime.Method_Cache;

   function Get_Path_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Max_Distance_Bind, "NavigationAgent3D", "get_path_max_distance", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Max_Distance;

   Set_Navigation_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Navigation_Layers
     (Self              : Godot.NavigationAgent3D.NavigationAgent3D;
      Navigation_Layers : Interfaces.Unsigned_32) is
      Navigation_Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Navigation_Layers);
   begin
      Runtime.Call (Set_Navigation_Layers_Bind, "NavigationAgent3D", "set_navigation_layers", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Navigation_Layers_Argument'Address], System.Null_Address);
   end Set_Navigation_Layers;

   Get_Navigation_Layers_Bind : Runtime.Method_Cache;

   function Get_Navigation_Layers (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Navigation_Layers_Bind, "NavigationAgent3D", "get_navigation_layers", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Navigation_Layers;

   Set_Navigation_Layer_Value_Bind : Runtime.Method_Cache;

   procedure Set_Navigation_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer;
      Value        : Boolean) is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Navigation_Layer_Value_Bind, "NavigationAgent3D", "set_navigation_layer_value", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Set_Navigation_Layer_Value;

   Get_Navigation_Layer_Value_Bind : Runtime.Method_Cache;

   function Get_Navigation_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer) return Boolean is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Navigation_Layer_Value_Bind, "NavigationAgent3D", "get_navigation_layer_value", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Navigation_Layer_Value;

   Set_Pathfinding_Algorithm_Bind : Runtime.Method_Cache;

   procedure Set_Pathfinding_Algorithm
     (Self                  : Godot.NavigationAgent3D.NavigationAgent3D;
      Pathfinding_Algorithm : Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm) is
      Pathfinding_Algorithm_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm'Enum_Rep (Pathfinding_Algorithm);
   begin
      Runtime.Call (Set_Pathfinding_Algorithm_Bind, "NavigationAgent3D", "set_pathfinding_algorithm", 394560454,
         Runtime.Not_Null (Godot.Handle (Self)), [Pathfinding_Algorithm_Argument'Address], System.Null_Address);
   end Set_Pathfinding_Algorithm;

   Get_Pathfinding_Algorithm_Bind : Runtime.Method_Cache;

   function Get_Pathfinding_Algorithm
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Pathfinding_Algorithm_Bind, "NavigationAgent3D", "get_pathfinding_algorithm", 3398491350,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm'Enum_Val (Result);
   end Get_Pathfinding_Algorithm;

   Set_Path_Postprocessing_Bind : Runtime.Method_Cache;

   procedure Set_Path_Postprocessing
     (Self                : Godot.NavigationAgent3D.NavigationAgent3D;
      Path_Postprocessing : Godot.NavigationPathQueryParameters3D.PathPostProcessing) is
      Path_Postprocessing_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NavigationPathQueryParameters3D.PathPostProcessing'Enum_Rep (Path_Postprocessing);
   begin
      Runtime.Call (Set_Path_Postprocessing_Bind, "NavigationAgent3D", "set_path_postprocessing", 2267362344,
         Runtime.Not_Null (Godot.Handle (Self)), [Path_Postprocessing_Argument'Address], System.Null_Address);
   end Set_Path_Postprocessing;

   Get_Path_Postprocessing_Bind : Runtime.Method_Cache;

   function Get_Path_Postprocessing
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryParameters3D.PathPostProcessing is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Path_Postprocessing_Bind, "NavigationAgent3D", "get_path_postprocessing", 3883858360,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPathQueryParameters3D.PathPostProcessing'Enum_Val (Result);
   end Get_Path_Postprocessing;

   Set_Path_Metadata_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Path_Metadata_Flags
     (Self  : Godot.NavigationAgent3D.NavigationAgent3D;
      Flags : Godot.NavigationPathQueryParameters3D.PathMetadataFlags) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Path_Metadata_Flags_Bind, "NavigationAgent3D", "set_path_metadata_flags", 2713846708,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags_Argument'Address], System.Null_Address);
   end Set_Path_Metadata_Flags;

   Get_Path_Metadata_Flags_Bind : Runtime.Method_Cache;

   function Get_Path_Metadata_Flags
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryParameters3D.PathMetadataFlags is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Path_Metadata_Flags_Bind, "NavigationAgent3D", "get_path_metadata_flags", 1582332802,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPathQueryParameters3D.PathMetadataFlags (Runtime.To_Unsigned_64 (Result));
   end Get_Path_Metadata_Flags;

   Set_Navigation_Map_Bind : Runtime.Method_Cache;

   procedure Set_Navigation_Map (Self : Godot.NavigationAgent3D.NavigationAgent3D; Navigation_Map : Godot.RID) is
      Navigation_Map_Argument : aliased constant Godot.RID := Navigation_Map;
   begin
      Runtime.Call (Set_Navigation_Map_Bind, "NavigationAgent3D", "set_navigation_map", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Navigation_Map_Argument'Address], System.Null_Address);
   end Set_Navigation_Map;

   Get_Navigation_Map_Bind : Runtime.Method_Cache;

   function Get_Navigation_Map (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Navigation_Map_Bind, "NavigationAgent3D", "get_navigation_map", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Navigation_Map;

   Set_Target_Position_Bind : Runtime.Method_Cache;

   procedure Set_Target_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D; Position : Godot.Vector3) is
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Set_Target_Position_Bind, "NavigationAgent3D", "set_target_position", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], System.Null_Address);
   end Set_Target_Position;

   Get_Target_Position_Bind : Runtime.Method_Cache;

   function Get_Target_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Target_Position_Bind, "NavigationAgent3D", "get_target_position", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Target_Position;

   Set_Simplify_Path_Bind : Runtime.Method_Cache;

   procedure Set_Simplify_Path (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Simplify_Path_Bind, "NavigationAgent3D", "set_simplify_path", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Simplify_Path;

   Get_Simplify_Path_Bind : Runtime.Method_Cache;

   function Get_Simplify_Path (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Simplify_Path_Bind, "NavigationAgent3D", "get_simplify_path", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Simplify_Path;

   Set_Simplify_Epsilon_Bind : Runtime.Method_Cache;

   procedure Set_Simplify_Epsilon (Self : Godot.NavigationAgent3D.NavigationAgent3D; Epsilon : Float) is
      Epsilon_Argument : aliased constant Long_Float := Long_Float (Epsilon);
   begin
      Runtime.Call (Set_Simplify_Epsilon_Bind, "NavigationAgent3D", "set_simplify_epsilon", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Epsilon_Argument'Address], System.Null_Address);
   end Set_Simplify_Epsilon;

   Get_Simplify_Epsilon_Bind : Runtime.Method_Cache;

   function Get_Simplify_Epsilon (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Simplify_Epsilon_Bind, "NavigationAgent3D", "get_simplify_epsilon", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Simplify_Epsilon;

   Set_Path_Return_Max_Length_Bind : Runtime.Method_Cache;

   procedure Set_Path_Return_Max_Length (Self : Godot.NavigationAgent3D.NavigationAgent3D; Length : Float) is
      Length_Argument : aliased constant Long_Float := Long_Float (Length);
   begin
      Runtime.Call (Set_Path_Return_Max_Length_Bind, "NavigationAgent3D", "set_path_return_max_length", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Length_Argument'Address], System.Null_Address);
   end Set_Path_Return_Max_Length;

   Get_Path_Return_Max_Length_Bind : Runtime.Method_Cache;

   function Get_Path_Return_Max_Length (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Return_Max_Length_Bind, "NavigationAgent3D", "get_path_return_max_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Return_Max_Length;

   Set_Path_Return_Max_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Path_Return_Max_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Path_Return_Max_Radius_Bind, "NavigationAgent3D", "set_path_return_max_radius", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Path_Return_Max_Radius;

   Get_Path_Return_Max_Radius_Bind : Runtime.Method_Cache;

   function Get_Path_Return_Max_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Return_Max_Radius_Bind, "NavigationAgent3D", "get_path_return_max_radius", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Return_Max_Radius;

   Set_Path_Search_Max_Polygons_Bind : Runtime.Method_Cache;

   procedure Set_Path_Search_Max_Polygons (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Polygons : Integer) is
      Max_Polygons_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Polygons);
   begin
      Runtime.Call (Set_Path_Search_Max_Polygons_Bind, "NavigationAgent3D", "set_path_search_max_polygons",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Max_Polygons_Argument'Address], System.Null_Address);
   end Set_Path_Search_Max_Polygons;

   Get_Path_Search_Max_Polygons_Bind : Runtime.Method_Cache;

   function Get_Path_Search_Max_Polygons (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Path_Search_Max_Polygons_Bind, "NavigationAgent3D", "get_path_search_max_polygons",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Path_Search_Max_Polygons;

   Set_Path_Search_Max_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Path_Search_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Path_Search_Max_Distance_Bind, "NavigationAgent3D", "set_path_search_max_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Path_Search_Max_Distance;

   Get_Path_Search_Max_Distance_Bind : Runtime.Method_Cache;

   function Get_Path_Search_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Search_Max_Distance_Bind, "NavigationAgent3D", "get_path_search_max_distance",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Search_Max_Distance;

   Get_Path_Length_Bind : Runtime.Method_Cache;

   function Get_Path_Length (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Length_Bind, "NavigationAgent3D", "get_path_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Length;

   Get_Next_Path_Position_Bind : Runtime.Method_Cache;

   function Get_Next_Path_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Next_Path_Position_Bind, "NavigationAgent3D", "get_next_path_position", 3783033775,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Next_Path_Position;

   Set_Velocity_Forced_Bind : Runtime.Method_Cache;

   procedure Set_Velocity_Forced (Self : Godot.NavigationAgent3D.NavigationAgent3D; Velocity : Godot.Vector3) is
      Velocity_Argument : aliased constant Godot.Vector3 := Velocity;
   begin
      Runtime.Call (Set_Velocity_Forced_Bind, "NavigationAgent3D", "set_velocity_forced", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Velocity_Argument'Address], System.Null_Address);
   end Set_Velocity_Forced;

   Set_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D; Velocity : Godot.Vector3) is
      Velocity_Argument : aliased constant Godot.Vector3 := Velocity;
   begin
      Runtime.Call (Set_Velocity_Bind, "NavigationAgent3D", "set_velocity", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Velocity_Argument'Address], System.Null_Address);
   end Set_Velocity;

   Get_Velocity_Bind : Runtime.Method_Cache;

   function Get_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Velocity_Bind, "NavigationAgent3D", "get_velocity", 3783033775,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Velocity;

   Distance_To_Target_Bind : Runtime.Method_Cache;

   function Distance_To_Target (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Distance_To_Target_Bind, "NavigationAgent3D", "distance_to_target", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Distance_To_Target;

   Get_Current_Navigation_Result_Bind : Runtime.Method_Cache;

   function Get_Current_Navigation_Result
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Current_Navigation_Result_Bind, "NavigationAgent3D", "get_current_navigation_result",
         728825684, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D'Class (Runtime.Wrap (Result,
         Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D'Tag, Owned => True));
   end Get_Current_Navigation_Result;

   Get_Current_Navigation_Path_Bind : Runtime.Method_Cache;

   function Get_Current_Navigation_Path
     (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Get_Current_Navigation_Path_Bind, "NavigationAgent3D", "get_current_navigation_path", 497664490,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Navigation_Path;

   Get_Current_Navigation_Path_Index_Bind : Runtime.Method_Cache;

   function Get_Current_Navigation_Path_Index (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Current_Navigation_Path_Index_Bind, "NavigationAgent3D", "get_current_navigation_path_index",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Current_Navigation_Path_Index;

   Is_Target_Reached_Bind : Runtime.Method_Cache;

   function Is_Target_Reached (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Target_Reached_Bind, "NavigationAgent3D", "is_target_reached", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Target_Reached;

   Is_Target_Reachable_Bind : Runtime.Method_Cache;

   function Is_Target_Reachable (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Target_Reachable_Bind, "NavigationAgent3D", "is_target_reachable", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Target_Reachable;

   Is_Navigation_Finished_Bind : Runtime.Method_Cache;

   function Is_Navigation_Finished (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Navigation_Finished_Bind, "NavigationAgent3D", "is_navigation_finished", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Navigation_Finished;

   Get_Final_Position_Bind : Runtime.Method_Cache;

   function Get_Final_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Final_Position_Bind, "NavigationAgent3D", "get_final_position", 3783033775,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Final_Position;

   Set_Avoidance_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Avoidance_Layers (Self : Godot.NavigationAgent3D.NavigationAgent3D; Layers : Interfaces.Unsigned_32) is
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
   begin
      Runtime.Call (Set_Avoidance_Layers_Bind, "NavigationAgent3D", "set_avoidance_layers", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layers_Argument'Address], System.Null_Address);
   end Set_Avoidance_Layers;

   Get_Avoidance_Layers_Bind : Runtime.Method_Cache;

   function Get_Avoidance_Layers (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Avoidance_Layers_Bind, "NavigationAgent3D", "get_avoidance_layers", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Avoidance_Layers;

   Set_Avoidance_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Avoidance_Mask (Self : Godot.NavigationAgent3D.NavigationAgent3D; Mask : Interfaces.Unsigned_32) is
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Set_Avoidance_Mask_Bind, "NavigationAgent3D", "set_avoidance_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Mask_Argument'Address], System.Null_Address);
   end Set_Avoidance_Mask;

   Get_Avoidance_Mask_Bind : Runtime.Method_Cache;

   function Get_Avoidance_Mask (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Avoidance_Mask_Bind, "NavigationAgent3D", "get_avoidance_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Avoidance_Mask;

   Set_Avoidance_Layer_Value_Bind : Runtime.Method_Cache;

   procedure Set_Avoidance_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer;
      Value        : Boolean) is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Avoidance_Layer_Value_Bind, "NavigationAgent3D", "set_avoidance_layer_value", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Set_Avoidance_Layer_Value;

   Get_Avoidance_Layer_Value_Bind : Runtime.Method_Cache;

   function Get_Avoidance_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer) return Boolean is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Avoidance_Layer_Value_Bind, "NavigationAgent3D", "get_avoidance_layer_value", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Avoidance_Layer_Value;

   Set_Avoidance_Mask_Value_Bind : Runtime.Method_Cache;

   procedure Set_Avoidance_Mask_Value
     (Self        : Godot.NavigationAgent3D.NavigationAgent3D;
      Mask_Number : Integer;
      Value       : Boolean) is
      Mask_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Avoidance_Mask_Value_Bind, "NavigationAgent3D", "set_avoidance_mask_value", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Mask_Number_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Set_Avoidance_Mask_Value;

   Get_Avoidance_Mask_Value_Bind : Runtime.Method_Cache;

   function Get_Avoidance_Mask_Value
     (Self        : Godot.NavigationAgent3D.NavigationAgent3D;
      Mask_Number : Integer) return Boolean is
      Mask_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Avoidance_Mask_Value_Bind, "NavigationAgent3D", "get_avoidance_mask_value", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Mask_Number_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Avoidance_Mask_Value;

   Set_Avoidance_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Avoidance_Priority (Self : Godot.NavigationAgent3D.NavigationAgent3D; Priority : Float) is
      Priority_Argument : aliased constant Long_Float := Long_Float (Priority);
   begin
      Runtime.Call (Set_Avoidance_Priority_Bind, "NavigationAgent3D", "set_avoidance_priority", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Priority_Argument'Address], System.Null_Address);
   end Set_Avoidance_Priority;

   Get_Avoidance_Priority_Bind : Runtime.Method_Cache;

   function Get_Avoidance_Priority (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Avoidance_Priority_Bind, "NavigationAgent3D", "get_avoidance_priority", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Avoidance_Priority;

   Set_Debug_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Debug_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Debug_Enabled_Bind, "NavigationAgent3D", "set_debug_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Debug_Enabled;

   Get_Debug_Enabled_Bind : Runtime.Method_Cache;

   function Get_Debug_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Debug_Enabled_Bind, "NavigationAgent3D", "get_debug_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Debug_Enabled;

   Set_Debug_Use_Custom_Bind : Runtime.Method_Cache;

   procedure Set_Debug_Use_Custom (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Debug_Use_Custom_Bind, "NavigationAgent3D", "set_debug_use_custom", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Debug_Use_Custom;

   Get_Debug_Use_Custom_Bind : Runtime.Method_Cache;

   function Get_Debug_Use_Custom (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Debug_Use_Custom_Bind, "NavigationAgent3D", "get_debug_use_custom", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Debug_Use_Custom;

   Set_Debug_Path_Custom_Color_Bind : Runtime.Method_Cache;

   procedure Set_Debug_Path_Custom_Color
     (Self        : Godot.NavigationAgent3D.NavigationAgent3D;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Debug_Path_Custom_Color_Bind, "NavigationAgent3D", "set_debug_path_custom_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Debug_Path_Custom_Color;

   Get_Debug_Path_Custom_Color_Bind : Runtime.Method_Cache;

   function Get_Debug_Path_Custom_Color (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Debug_Path_Custom_Color_Bind, "NavigationAgent3D", "get_debug_path_custom_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Debug_Path_Custom_Color;

   Set_Debug_Path_Custom_Point_Size_Bind : Runtime.Method_Cache;

   procedure Set_Debug_Path_Custom_Point_Size (Self : Godot.NavigationAgent3D.NavigationAgent3D; Point_Size : Float) is
      Point_Size_Argument : aliased constant Long_Float := Long_Float (Point_Size);
   begin
      Runtime.Call (Set_Debug_Path_Custom_Point_Size_Bind, "NavigationAgent3D", "set_debug_path_custom_point_size",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Point_Size_Argument'Address], System.Null_Address);
   end Set_Debug_Path_Custom_Point_Size;

   Get_Debug_Path_Custom_Point_Size_Bind : Runtime.Method_Cache;

   function Get_Debug_Path_Custom_Point_Size (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Debug_Path_Custom_Point_Size_Bind, "NavigationAgent3D", "get_debug_path_custom_point_size",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Debug_Path_Custom_Point_Size;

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
         Class := Registry.New_Class (Name, "NavigationAgent3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("NavigationAgent3D", Godot.NavigationAgent3D.NavigationAgent3D'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.NavigationAgent3D;
