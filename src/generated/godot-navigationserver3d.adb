--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.NavigationMesh;
with Godot.NavigationMeshSourceGeometryData3D;
with Godot.NavigationPathQueryParameters3D;
with Godot.NavigationPathQueryResult3D;
with Godot.Node;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.NavigationServer3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationServer3D.NavigationServer3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return NavigationServer3D is
   begin
      return NavigationServer3D (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "NavigationServer3D"),
        NavigationServer3D'Tag, Counted => False, Owned => False));
   end Singleton;

   Get_Maps_Bind : Runtime.Method_Cache;

   function Get_Maps (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Maps_Bind, "NavigationServer3D", "get_maps", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Maps;

   Map_Create_Bind : Runtime.Method_Cache;

   function Map_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Map_Create_Bind, "NavigationServer3D", "map_create", 529393457, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Map_Create;

   Map_Set_Active_Bind : Runtime.Method_Cache;

   procedure Map_Set_Active
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Map    : Godot.RID;
      Active : Boolean) is
      Map_Argument : aliased constant Godot.RID := Map;
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Map_Set_Active_Bind, "NavigationServer3D", "map_set_active", 1265174801, Godot.Handle (Self),
         [Map_Argument'Address, Active_Argument'Address], System.Null_Address);
   end Map_Set_Active;

   Map_Is_Active_Bind : Runtime.Method_Cache;

   function Map_Is_Active (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Boolean is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Map_Is_Active_Bind, "NavigationServer3D", "map_is_active", 4155700596, Godot.Handle (Self),
         [Map_Argument'Address], Result'Address);
      return Result /= 0;
   end Map_Is_Active;

   Map_Set_Up_Bind : Runtime.Method_Cache;

   procedure Map_Set_Up
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID;
      Up   : Godot.Vector3) is
      Map_Argument : aliased constant Godot.RID := Map;
      Up_Argument : aliased constant Godot.Vector3 := Up;
   begin
      Runtime.Call (Map_Set_Up_Bind, "NavigationServer3D", "map_set_up", 3227306858, Godot.Handle (Self),
         [Map_Argument'Address, Up_Argument'Address], System.Null_Address);
   end Map_Set_Up;

   Map_Get_Up_Bind : Runtime.Method_Cache;

   function Map_Get_Up (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Godot.Vector3 is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Map_Get_Up_Bind, "NavigationServer3D", "map_get_up", 531438156, Godot.Handle (Self),
         [Map_Argument'Address], Result'Address);
      return Result;
   end Map_Get_Up;

   Map_Set_Cell_Size_Bind : Runtime.Method_Cache;

   procedure Map_Set_Cell_Size
     (Self      : Godot.NavigationServer3D.NavigationServer3D;
      Map       : Godot.RID;
      Cell_Size : Float) is
      Map_Argument : aliased constant Godot.RID := Map;
      Cell_Size_Argument : aliased constant Long_Float := Long_Float (Cell_Size);
   begin
      Runtime.Call (Map_Set_Cell_Size_Bind, "NavigationServer3D", "map_set_cell_size", 1794382983,
         Godot.Handle (Self), [Map_Argument'Address, Cell_Size_Argument'Address], System.Null_Address);
   end Map_Set_Cell_Size;

   Map_Get_Cell_Size_Bind : Runtime.Method_Cache;

   function Map_Get_Cell_Size (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Float is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Map_Get_Cell_Size_Bind, "NavigationServer3D", "map_get_cell_size", 866169185, Godot.Handle (Self),
         [Map_Argument'Address], Result'Address);
      return Float (Result);
   end Map_Get_Cell_Size;

   Map_Set_Cell_Height_Bind : Runtime.Method_Cache;

   procedure Map_Set_Cell_Height
     (Self        : Godot.NavigationServer3D.NavigationServer3D;
      Map         : Godot.RID;
      Cell_Height : Float) is
      Map_Argument : aliased constant Godot.RID := Map;
      Cell_Height_Argument : aliased constant Long_Float := Long_Float (Cell_Height);
   begin
      Runtime.Call (Map_Set_Cell_Height_Bind, "NavigationServer3D", "map_set_cell_height", 1794382983,
         Godot.Handle (Self), [Map_Argument'Address, Cell_Height_Argument'Address], System.Null_Address);
   end Map_Set_Cell_Height;

   Map_Get_Cell_Height_Bind : Runtime.Method_Cache;

   function Map_Get_Cell_Height (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Float is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Map_Get_Cell_Height_Bind, "NavigationServer3D", "map_get_cell_height", 866169185,
         Godot.Handle (Self), [Map_Argument'Address], Result'Address);
      return Float (Result);
   end Map_Get_Cell_Height;

   Map_Set_Merge_Rasterizer_Cell_Scale_Bind : Runtime.Method_Cache;

   procedure Map_Set_Merge_Rasterizer_Cell_Scale
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Map   : Godot.RID;
      Scale : Float) is
      Map_Argument : aliased constant Godot.RID := Map;
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Map_Set_Merge_Rasterizer_Cell_Scale_Bind, "NavigationServer3D",
         "map_set_merge_rasterizer_cell_scale", 1794382983, Godot.Handle (Self), [Map_Argument'Address,
         Scale_Argument'Address], System.Null_Address);
   end Map_Set_Merge_Rasterizer_Cell_Scale;

   Map_Get_Merge_Rasterizer_Cell_Scale_Bind : Runtime.Method_Cache;

   function Map_Get_Merge_Rasterizer_Cell_Scale
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Float is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Map_Get_Merge_Rasterizer_Cell_Scale_Bind, "NavigationServer3D",
         "map_get_merge_rasterizer_cell_scale", 866169185, Godot.Handle (Self), [Map_Argument'Address], Result'Address);
      return Float (Result);
   end Map_Get_Merge_Rasterizer_Cell_Scale;

   Map_Set_Use_Edge_Connections_Bind : Runtime.Method_Cache;

   procedure Map_Set_Use_Edge_Connections
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Map     : Godot.RID;
      Enabled : Boolean) is
      Map_Argument : aliased constant Godot.RID := Map;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Map_Set_Use_Edge_Connections_Bind, "NavigationServer3D", "map_set_use_edge_connections",
         1265174801, Godot.Handle (Self), [Map_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Map_Set_Use_Edge_Connections;

   Map_Get_Use_Edge_Connections_Bind : Runtime.Method_Cache;

   function Map_Get_Use_Edge_Connections
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Boolean is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Map_Get_Use_Edge_Connections_Bind, "NavigationServer3D", "map_get_use_edge_connections",
         4155700596, Godot.Handle (Self), [Map_Argument'Address], Result'Address);
      return Result /= 0;
   end Map_Get_Use_Edge_Connections;

   Map_Set_Edge_Connection_Margin_Bind : Runtime.Method_Cache;

   procedure Map_Set_Edge_Connection_Margin
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Map    : Godot.RID;
      Margin : Float) is
      Map_Argument : aliased constant Godot.RID := Map;
      Margin_Argument : aliased constant Long_Float := Long_Float (Margin);
   begin
      Runtime.Call (Map_Set_Edge_Connection_Margin_Bind, "NavigationServer3D", "map_set_edge_connection_margin",
         1794382983, Godot.Handle (Self), [Map_Argument'Address, Margin_Argument'Address], System.Null_Address);
   end Map_Set_Edge_Connection_Margin;

   Map_Get_Edge_Connection_Margin_Bind : Runtime.Method_Cache;

   function Map_Get_Edge_Connection_Margin
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Float is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Map_Get_Edge_Connection_Margin_Bind, "NavigationServer3D", "map_get_edge_connection_margin",
         866169185, Godot.Handle (Self), [Map_Argument'Address], Result'Address);
      return Float (Result);
   end Map_Get_Edge_Connection_Margin;

   Map_Set_Link_Connection_Radius_Bind : Runtime.Method_Cache;

   procedure Map_Set_Link_Connection_Radius
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Map    : Godot.RID;
      Radius : Float) is
      Map_Argument : aliased constant Godot.RID := Map;
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Map_Set_Link_Connection_Radius_Bind, "NavigationServer3D", "map_set_link_connection_radius",
         1794382983, Godot.Handle (Self), [Map_Argument'Address, Radius_Argument'Address], System.Null_Address);
   end Map_Set_Link_Connection_Radius;

   Map_Get_Link_Connection_Radius_Bind : Runtime.Method_Cache;

   function Map_Get_Link_Connection_Radius
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Float is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Map_Get_Link_Connection_Radius_Bind, "NavigationServer3D", "map_get_link_connection_radius",
         866169185, Godot.Handle (Self), [Map_Argument'Address], Result'Address);
      return Float (Result);
   end Map_Get_Link_Connection_Radius;

   Map_Get_Path_Bind : Runtime.Method_Cache;

   function Map_Get_Path
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Map               : Godot.RID;
      Origin            : Godot.Vector3;
      Destination       : Godot.Vector3;
      Optimize          : Boolean;
      Navigation_Layers : Interfaces.Unsigned_32 := 1) return Godot.PackedVector3Array is
      Map_Argument : aliased constant Godot.RID := Map;
      Origin_Argument : aliased constant Godot.Vector3 := Origin;
      Destination_Argument : aliased constant Godot.Vector3 := Destination;
      Optimize_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Optimize);
      Navigation_Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Navigation_Layers);
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Map_Get_Path_Bind, "NavigationServer3D", "map_get_path", 276783190, Godot.Handle (Self),
         [Map_Argument'Address, Origin_Argument'Address, Destination_Argument'Address, Optimize_Argument'Address,
         Navigation_Layers_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Map_Get_Path;

   Map_Get_Closest_Point_To_Segment_Bind : Runtime.Method_Cache;

   function Map_Get_Closest_Point_To_Segment
     (Self          : Godot.NavigationServer3D.NavigationServer3D;
      Map           : Godot.RID;
      Start         : Godot.Vector3;
      End_Value     : Godot.Vector3;
      Use_Collision : Boolean := False) return Godot.Vector3 is
      Map_Argument : aliased constant Godot.RID := Map;
      Start_Argument : aliased constant Godot.Vector3 := Start;
      End_Value_Argument : aliased constant Godot.Vector3 := End_Value;
      Use_Collision_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Collision);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Map_Get_Closest_Point_To_Segment_Bind, "NavigationServer3D", "map_get_closest_point_to_segment",
         3830095642, Godot.Handle (Self), [Map_Argument'Address, Start_Argument'Address, End_Value_Argument'Address,
         Use_Collision_Argument'Address], Result'Address);
      return Result;
   end Map_Get_Closest_Point_To_Segment;

   Map_Get_Closest_Point_Bind : Runtime.Method_Cache;

   function Map_Get_Closest_Point
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Map      : Godot.RID;
      To_Point : Godot.Vector3) return Godot.Vector3 is
      Map_Argument : aliased constant Godot.RID := Map;
      To_Point_Argument : aliased constant Godot.Vector3 := To_Point;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Map_Get_Closest_Point_Bind, "NavigationServer3D", "map_get_closest_point", 2056183332,
         Godot.Handle (Self), [Map_Argument'Address, To_Point_Argument'Address], Result'Address);
      return Result;
   end Map_Get_Closest_Point;

   Map_Get_Closest_Point_Normal_Bind : Runtime.Method_Cache;

   function Map_Get_Closest_Point_Normal
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Map      : Godot.RID;
      To_Point : Godot.Vector3) return Godot.Vector3 is
      Map_Argument : aliased constant Godot.RID := Map;
      To_Point_Argument : aliased constant Godot.Vector3 := To_Point;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Map_Get_Closest_Point_Normal_Bind, "NavigationServer3D", "map_get_closest_point_normal",
         2056183332, Godot.Handle (Self), [Map_Argument'Address, To_Point_Argument'Address], Result'Address);
      return Result;
   end Map_Get_Closest_Point_Normal;

   Map_Get_Closest_Point_Owner_Bind : Runtime.Method_Cache;

   function Map_Get_Closest_Point_Owner
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Map      : Godot.RID;
      To_Point : Godot.Vector3) return Godot.RID is
      Map_Argument : aliased constant Godot.RID := Map;
      To_Point_Argument : aliased constant Godot.Vector3 := To_Point;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Map_Get_Closest_Point_Owner_Bind, "NavigationServer3D", "map_get_closest_point_owner", 553364610,
         Godot.Handle (Self), [Map_Argument'Address, To_Point_Argument'Address], Result'Address);
      return Result;
   end Map_Get_Closest_Point_Owner;

   Map_Get_Links_Bind : Runtime.Method_Cache;

   function Map_Get_Links (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Godot.GArray is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Map_Get_Links_Bind, "NavigationServer3D", "map_get_links", 2684255073, Godot.Handle (Self),
         [Map_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Map_Get_Links;

   Map_Get_Regions_Bind : Runtime.Method_Cache;

   function Map_Get_Regions (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Godot.GArray is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Map_Get_Regions_Bind, "NavigationServer3D", "map_get_regions", 2684255073, Godot.Handle (Self),
         [Map_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Map_Get_Regions;

   Map_Get_Agents_Bind : Runtime.Method_Cache;

   function Map_Get_Agents (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) return Godot.GArray is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Map_Get_Agents_Bind, "NavigationServer3D", "map_get_agents", 2684255073, Godot.Handle (Self),
         [Map_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Map_Get_Agents;

   Map_Get_Obstacles_Bind : Runtime.Method_Cache;

   function Map_Get_Obstacles
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Godot.GArray is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Map_Get_Obstacles_Bind, "NavigationServer3D", "map_get_obstacles", 2684255073,
         Godot.Handle (Self), [Map_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Map_Get_Obstacles;

   Map_Force_Update_Bind : Runtime.Method_Cache;

   procedure Map_Force_Update (Self : Godot.NavigationServer3D.NavigationServer3D; Map : Godot.RID) is
      Map_Argument : aliased constant Godot.RID := Map;
   begin
      Runtime.Call (Map_Force_Update_Bind, "NavigationServer3D", "map_force_update", 2722037293, Godot.Handle (Self),
         [Map_Argument'Address], System.Null_Address);
   end Map_Force_Update;

   Map_Get_Iteration_Id_Bind : Runtime.Method_Cache;

   function Map_Get_Iteration_Id
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Interfaces.Unsigned_32 is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Map_Get_Iteration_Id_Bind, "NavigationServer3D", "map_get_iteration_id", 2198884583,
         Godot.Handle (Self), [Map_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Map_Get_Iteration_Id;

   Map_Set_Use_Async_Iterations_Bind : Runtime.Method_Cache;

   procedure Map_Set_Use_Async_Iterations
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Map     : Godot.RID;
      Enabled : Boolean) is
      Map_Argument : aliased constant Godot.RID := Map;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Map_Set_Use_Async_Iterations_Bind, "NavigationServer3D", "map_set_use_async_iterations",
         1265174801, Godot.Handle (Self), [Map_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Map_Set_Use_Async_Iterations;

   Map_Get_Use_Async_Iterations_Bind : Runtime.Method_Cache;

   function Map_Get_Use_Async_Iterations
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Map  : Godot.RID) return Boolean is
      Map_Argument : aliased constant Godot.RID := Map;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Map_Get_Use_Async_Iterations_Bind, "NavigationServer3D", "map_get_use_async_iterations",
         4155700596, Godot.Handle (Self), [Map_Argument'Address], Result'Address);
      return Result /= 0;
   end Map_Get_Use_Async_Iterations;

   Map_Get_Random_Point_Bind : Runtime.Method_Cache;

   function Map_Get_Random_Point
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Map               : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32;
      Uniformly         : Boolean) return Godot.Vector3 is
      Map_Argument : aliased constant Godot.RID := Map;
      Navigation_Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Navigation_Layers);
      Uniformly_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Uniformly);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Map_Get_Random_Point_Bind, "NavigationServer3D", "map_get_random_point", 722801526,
         Godot.Handle (Self), [Map_Argument'Address, Navigation_Layers_Argument'Address, Uniformly_Argument'Address],
         Result'Address);
      return Result;
   end Map_Get_Random_Point;

   Query_Path_Bind : Runtime.Method_Cache;

   procedure Query_Path
     (Self         : Godot.NavigationServer3D.NavigationServer3D;
      Parameters   : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D'Class;
      Result_Value : Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D'Class;
      Callback     : Godot.Callable := Godot.Empty) is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
   begin
      Runtime.Call (Query_Path_Bind, "NavigationServer3D", "query_path", 2146930868, Godot.Handle (Self),
         [Parameters_Argument'Address, Result_Value_Argument'Address, Callback.Value.Native'Address],
         System.Null_Address);
   end Query_Path;

   Region_Create_Bind : Runtime.Method_Cache;

   function Region_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Region_Create_Bind, "NavigationServer3D", "region_create", 529393457, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Region_Create;

   Region_Get_Iteration_Id_Bind : Runtime.Method_Cache;

   function Region_Get_Iteration_Id
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Interfaces.Unsigned_32 is
      Region_Argument : aliased constant Godot.RID := Region;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Region_Get_Iteration_Id_Bind, "NavigationServer3D", "region_get_iteration_id", 2198884583,
         Godot.Handle (Self), [Region_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Region_Get_Iteration_Id;

   Region_Set_Use_Async_Iterations_Bind : Runtime.Method_Cache;

   procedure Region_Set_Use_Async_Iterations
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Region  : Godot.RID;
      Enabled : Boolean) is
      Region_Argument : aliased constant Godot.RID := Region;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Region_Set_Use_Async_Iterations_Bind, "NavigationServer3D", "region_set_use_async_iterations",
         1265174801, Godot.Handle (Self), [Region_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Region_Set_Use_Async_Iterations;

   Region_Get_Use_Async_Iterations_Bind : Runtime.Method_Cache;

   function Region_Get_Use_Async_Iterations
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Boolean is
      Region_Argument : aliased constant Godot.RID := Region;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Region_Get_Use_Async_Iterations_Bind, "NavigationServer3D", "region_get_use_async_iterations",
         4155700596, Godot.Handle (Self), [Region_Argument'Address], Result'Address);
      return Result /= 0;
   end Region_Get_Use_Async_Iterations;

   Region_Set_Enabled_Bind : Runtime.Method_Cache;

   procedure Region_Set_Enabled
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Region  : Godot.RID;
      Enabled : Boolean) is
      Region_Argument : aliased constant Godot.RID := Region;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Region_Set_Enabled_Bind, "NavigationServer3D", "region_set_enabled", 1265174801,
         Godot.Handle (Self), [Region_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Region_Set_Enabled;

   Region_Get_Enabled_Bind : Runtime.Method_Cache;

   function Region_Get_Enabled
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Boolean is
      Region_Argument : aliased constant Godot.RID := Region;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Region_Get_Enabled_Bind, "NavigationServer3D", "region_get_enabled", 4155700596,
         Godot.Handle (Self), [Region_Argument'Address], Result'Address);
      return Result /= 0;
   end Region_Get_Enabled;

   Region_Set_Use_Edge_Connections_Bind : Runtime.Method_Cache;

   procedure Region_Set_Use_Edge_Connections
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Region  : Godot.RID;
      Enabled : Boolean) is
      Region_Argument : aliased constant Godot.RID := Region;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Region_Set_Use_Edge_Connections_Bind, "NavigationServer3D", "region_set_use_edge_connections",
         1265174801, Godot.Handle (Self), [Region_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Region_Set_Use_Edge_Connections;

   Region_Get_Use_Edge_Connections_Bind : Runtime.Method_Cache;

   function Region_Get_Use_Edge_Connections
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Boolean is
      Region_Argument : aliased constant Godot.RID := Region;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Region_Get_Use_Edge_Connections_Bind, "NavigationServer3D", "region_get_use_edge_connections",
         4155700596, Godot.Handle (Self), [Region_Argument'Address], Result'Address);
      return Result /= 0;
   end Region_Get_Use_Edge_Connections;

   Region_Set_Enter_Cost_Bind : Runtime.Method_Cache;

   procedure Region_Set_Enter_Cost
     (Self       : Godot.NavigationServer3D.NavigationServer3D;
      Region     : Godot.RID;
      Enter_Cost : Float) is
      Region_Argument : aliased constant Godot.RID := Region;
      Enter_Cost_Argument : aliased constant Long_Float := Long_Float (Enter_Cost);
   begin
      Runtime.Call (Region_Set_Enter_Cost_Bind, "NavigationServer3D", "region_set_enter_cost", 1794382983,
         Godot.Handle (Self), [Region_Argument'Address, Enter_Cost_Argument'Address], System.Null_Address);
   end Region_Set_Enter_Cost;

   Region_Get_Enter_Cost_Bind : Runtime.Method_Cache;

   function Region_Get_Enter_Cost
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Float is
      Region_Argument : aliased constant Godot.RID := Region;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Region_Get_Enter_Cost_Bind, "NavigationServer3D", "region_get_enter_cost", 866169185,
         Godot.Handle (Self), [Region_Argument'Address], Result'Address);
      return Float (Result);
   end Region_Get_Enter_Cost;

   Region_Set_Travel_Cost_Bind : Runtime.Method_Cache;

   procedure Region_Set_Travel_Cost
     (Self        : Godot.NavigationServer3D.NavigationServer3D;
      Region      : Godot.RID;
      Travel_Cost : Float) is
      Region_Argument : aliased constant Godot.RID := Region;
      Travel_Cost_Argument : aliased constant Long_Float := Long_Float (Travel_Cost);
   begin
      Runtime.Call (Region_Set_Travel_Cost_Bind, "NavigationServer3D", "region_set_travel_cost", 1794382983,
         Godot.Handle (Self), [Region_Argument'Address, Travel_Cost_Argument'Address], System.Null_Address);
   end Region_Set_Travel_Cost;

   Region_Get_Travel_Cost_Bind : Runtime.Method_Cache;

   function Region_Get_Travel_Cost
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Float is
      Region_Argument : aliased constant Godot.RID := Region;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Region_Get_Travel_Cost_Bind, "NavigationServer3D", "region_get_travel_cost", 866169185,
         Godot.Handle (Self), [Region_Argument'Address], Result'Address);
      return Float (Result);
   end Region_Get_Travel_Cost;

   Region_Set_Owner_Id_Bind : Runtime.Method_Cache;

   procedure Region_Set_Owner_Id
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Region   : Godot.RID;
      Owner_Id : Interfaces.Unsigned_64) is
      Region_Argument : aliased constant Godot.RID := Region;
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Owner_Id);
   begin
      Runtime.Call (Region_Set_Owner_Id_Bind, "NavigationServer3D", "region_set_owner_id", 3411492887,
         Godot.Handle (Self), [Region_Argument'Address, Owner_Id_Argument'Address], System.Null_Address);
   end Region_Set_Owner_Id;

   Region_Get_Owner_Id_Bind : Runtime.Method_Cache;

   function Region_Get_Owner_Id
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Interfaces.Unsigned_64 is
      Region_Argument : aliased constant Godot.RID := Region;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Region_Get_Owner_Id_Bind, "NavigationServer3D", "region_get_owner_id", 2198884583,
         Godot.Handle (Self), [Region_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Region_Get_Owner_Id;

   Region_Owns_Point_Bind : Runtime.Method_Cache;

   function Region_Owns_Point
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID;
      Point  : Godot.Vector3) return Boolean is
      Region_Argument : aliased constant Godot.RID := Region;
      Point_Argument : aliased constant Godot.Vector3 := Point;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Region_Owns_Point_Bind, "NavigationServer3D", "region_owns_point", 2360011153,
         Godot.Handle (Self), [Region_Argument'Address, Point_Argument'Address], Result'Address);
      return Result /= 0;
   end Region_Owns_Point;

   Region_Set_Map_Bind : Runtime.Method_Cache;

   procedure Region_Set_Map
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID;
      Map    : Godot.RID) is
      Region_Argument : aliased constant Godot.RID := Region;
      Map_Argument : aliased constant Godot.RID := Map;
   begin
      Runtime.Call (Region_Set_Map_Bind, "NavigationServer3D", "region_set_map", 395945892, Godot.Handle (Self),
         [Region_Argument'Address, Map_Argument'Address], System.Null_Address);
   end Region_Set_Map;

   Region_Get_Map_Bind : Runtime.Method_Cache;

   function Region_Get_Map (Self : Godot.NavigationServer3D.NavigationServer3D; Region : Godot.RID) return Godot.RID is
      Region_Argument : aliased constant Godot.RID := Region;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Region_Get_Map_Bind, "NavigationServer3D", "region_get_map", 3814569979, Godot.Handle (Self),
         [Region_Argument'Address], Result'Address);
      return Result;
   end Region_Get_Map;

   Region_Set_Navigation_Layers_Bind : Runtime.Method_Cache;

   procedure Region_Set_Navigation_Layers
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Region            : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32) is
      Region_Argument : aliased constant Godot.RID := Region;
      Navigation_Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Navigation_Layers);
   begin
      Runtime.Call (Region_Set_Navigation_Layers_Bind, "NavigationServer3D", "region_set_navigation_layers",
         3411492887, Godot.Handle (Self), [Region_Argument'Address, Navigation_Layers_Argument'Address],
         System.Null_Address);
   end Region_Set_Navigation_Layers;

   Region_Get_Navigation_Layers_Bind : Runtime.Method_Cache;

   function Region_Get_Navigation_Layers
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Interfaces.Unsigned_32 is
      Region_Argument : aliased constant Godot.RID := Region;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Region_Get_Navigation_Layers_Bind, "NavigationServer3D", "region_get_navigation_layers",
         2198884583, Godot.Handle (Self), [Region_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Region_Get_Navigation_Layers;

   Region_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Region_Set_Transform
     (Self      : Godot.NavigationServer3D.NavigationServer3D;
      Region    : Godot.RID;
      Transform : Godot.Transform3D) is
      Region_Argument : aliased constant Godot.RID := Region;
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Region_Set_Transform_Bind, "NavigationServer3D", "region_set_transform", 3935195649,
         Godot.Handle (Self), [Region_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Region_Set_Transform;

   Region_Get_Transform_Bind : Runtime.Method_Cache;

   function Region_Get_Transform
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Godot.Transform3D is
      Region_Argument : aliased constant Godot.RID := Region;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Region_Get_Transform_Bind, "NavigationServer3D", "region_get_transform", 1128465797,
         Godot.Handle (Self), [Region_Argument'Address], Result'Address);
      return Result;
   end Region_Get_Transform;

   Region_Set_Navigation_Mesh_Bind : Runtime.Method_Cache;

   procedure Region_Set_Navigation_Mesh
     (Self            : Godot.NavigationServer3D.NavigationServer3D;
      Region          : Godot.RID;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class) is
      Region_Argument : aliased constant Godot.RID := Region;
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
   begin
      Runtime.Call (Region_Set_Navigation_Mesh_Bind, "NavigationServer3D", "region_set_navigation_mesh", 2764952978,
         Godot.Handle (Self), [Region_Argument'Address, Navigation_Mesh_Argument'Address], System.Null_Address);
   end Region_Set_Navigation_Mesh;

   Region_Bake_Navigation_Mesh_Bind : Runtime.Method_Cache;

   procedure Region_Bake_Navigation_Mesh
     (Self            : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class;
      Root_Node       : Godot.Node.Node'Class) is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
      Root_Node_Argument : aliased constant System.Address := Godot.Handle (Root_Node);
   begin
      Runtime.Call (Region_Bake_Navigation_Mesh_Bind, "NavigationServer3D", "region_bake_navigation_mesh", 1401173477,
         Godot.Handle (Self), [Navigation_Mesh_Argument'Address, Root_Node_Argument'Address], System.Null_Address);
   end Region_Bake_Navigation_Mesh;

   Region_Get_Connections_Count_Bind : Runtime.Method_Cache;

   function Region_Get_Connections_Count
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Integer is
      Region_Argument : aliased constant Godot.RID := Region;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Region_Get_Connections_Count_Bind, "NavigationServer3D", "region_get_connections_count",
         2198884583, Godot.Handle (Self), [Region_Argument'Address], Result'Address);
      return Integer (Result);
   end Region_Get_Connections_Count;

   Region_Get_Connection_Pathway_Start_Bind : Runtime.Method_Cache;

   function Region_Get_Connection_Pathway_Start
     (Self       : Godot.NavigationServer3D.NavigationServer3D;
      Region     : Godot.RID;
      Connection : Integer) return Godot.Vector3 is
      Region_Argument : aliased constant Godot.RID := Region;
      Connection_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Connection);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Region_Get_Connection_Pathway_Start_Bind, "NavigationServer3D",
         "region_get_connection_pathway_start", 3440143363, Godot.Handle (Self), [Region_Argument'Address,
         Connection_Argument'Address], Result'Address);
      return Result;
   end Region_Get_Connection_Pathway_Start;

   Region_Get_Connection_Pathway_End_Bind : Runtime.Method_Cache;

   function Region_Get_Connection_Pathway_End
     (Self       : Godot.NavigationServer3D.NavigationServer3D;
      Region     : Godot.RID;
      Connection : Integer) return Godot.Vector3 is
      Region_Argument : aliased constant Godot.RID := Region;
      Connection_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Connection);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Region_Get_Connection_Pathway_End_Bind, "NavigationServer3D", "region_get_connection_pathway_end",
         3440143363, Godot.Handle (Self), [Region_Argument'Address, Connection_Argument'Address], Result'Address);
      return Result;
   end Region_Get_Connection_Pathway_End;

   Region_Get_Closest_Point_To_Segment_Bind : Runtime.Method_Cache;

   function Region_Get_Closest_Point_To_Segment
     (Self          : Godot.NavigationServer3D.NavigationServer3D;
      Region        : Godot.RID;
      Start         : Godot.Vector3;
      End_Value     : Godot.Vector3;
      Use_Collision : Boolean := False) return Godot.Vector3 is
      Region_Argument : aliased constant Godot.RID := Region;
      Start_Argument : aliased constant Godot.Vector3 := Start;
      End_Value_Argument : aliased constant Godot.Vector3 := End_Value;
      Use_Collision_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Collision);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Region_Get_Closest_Point_To_Segment_Bind, "NavigationServer3D",
         "region_get_closest_point_to_segment", 3830095642, Godot.Handle (Self), [Region_Argument'Address,
         Start_Argument'Address, End_Value_Argument'Address, Use_Collision_Argument'Address], Result'Address);
      return Result;
   end Region_Get_Closest_Point_To_Segment;

   Region_Get_Closest_Point_Bind : Runtime.Method_Cache;

   function Region_Get_Closest_Point
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Region   : Godot.RID;
      To_Point : Godot.Vector3) return Godot.Vector3 is
      Region_Argument : aliased constant Godot.RID := Region;
      To_Point_Argument : aliased constant Godot.Vector3 := To_Point;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Region_Get_Closest_Point_Bind, "NavigationServer3D", "region_get_closest_point", 2056183332,
         Godot.Handle (Self), [Region_Argument'Address, To_Point_Argument'Address], Result'Address);
      return Result;
   end Region_Get_Closest_Point;

   Region_Get_Closest_Point_Normal_Bind : Runtime.Method_Cache;

   function Region_Get_Closest_Point_Normal
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Region   : Godot.RID;
      To_Point : Godot.Vector3) return Godot.Vector3 is
      Region_Argument : aliased constant Godot.RID := Region;
      To_Point_Argument : aliased constant Godot.Vector3 := To_Point;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Region_Get_Closest_Point_Normal_Bind, "NavigationServer3D", "region_get_closest_point_normal",
         2056183332, Godot.Handle (Self), [Region_Argument'Address, To_Point_Argument'Address], Result'Address);
      return Result;
   end Region_Get_Closest_Point_Normal;

   Region_Get_Random_Point_Bind : Runtime.Method_Cache;

   function Region_Get_Random_Point
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Region            : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32;
      Uniformly         : Boolean) return Godot.Vector3 is
      Region_Argument : aliased constant Godot.RID := Region;
      Navigation_Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Navigation_Layers);
      Uniformly_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Uniformly);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Region_Get_Random_Point_Bind, "NavigationServer3D", "region_get_random_point", 722801526,
         Godot.Handle (Self), [Region_Argument'Address, Navigation_Layers_Argument'Address,
         Uniformly_Argument'Address], Result'Address);
      return Result;
   end Region_Get_Random_Point;

   Region_Get_Bounds_Bind : Runtime.Method_Cache;

   function Region_Get_Bounds
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Region : Godot.RID) return Godot.AABB is
      Region_Argument : aliased constant Godot.RID := Region;
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Region_Get_Bounds_Bind, "NavigationServer3D", "region_get_bounds", 974181306, Godot.Handle (Self),
         [Region_Argument'Address], Result'Address);
      return Result;
   end Region_Get_Bounds;

   Link_Create_Bind : Runtime.Method_Cache;

   function Link_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Link_Create_Bind, "NavigationServer3D", "link_create", 529393457, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Link_Create;

   Link_Get_Iteration_Id_Bind : Runtime.Method_Cache;

   function Link_Get_Iteration_Id
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Interfaces.Unsigned_32 is
      Link_Argument : aliased constant Godot.RID := Link;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Link_Get_Iteration_Id_Bind, "NavigationServer3D", "link_get_iteration_id", 2198884583,
         Godot.Handle (Self), [Link_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Link_Get_Iteration_Id;

   Link_Set_Map_Bind : Runtime.Method_Cache;

   procedure Link_Set_Map
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID;
      Map  : Godot.RID) is
      Link_Argument : aliased constant Godot.RID := Link;
      Map_Argument : aliased constant Godot.RID := Map;
   begin
      Runtime.Call (Link_Set_Map_Bind, "NavigationServer3D", "link_set_map", 395945892, Godot.Handle (Self),
         [Link_Argument'Address, Map_Argument'Address], System.Null_Address);
   end Link_Set_Map;

   Link_Get_Map_Bind : Runtime.Method_Cache;

   function Link_Get_Map (Self : Godot.NavigationServer3D.NavigationServer3D; Link : Godot.RID) return Godot.RID is
      Link_Argument : aliased constant Godot.RID := Link;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Link_Get_Map_Bind, "NavigationServer3D", "link_get_map", 3814569979, Godot.Handle (Self),
         [Link_Argument'Address], Result'Address);
      return Result;
   end Link_Get_Map;

   Link_Set_Enabled_Bind : Runtime.Method_Cache;

   procedure Link_Set_Enabled
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Link    : Godot.RID;
      Enabled : Boolean) is
      Link_Argument : aliased constant Godot.RID := Link;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Link_Set_Enabled_Bind, "NavigationServer3D", "link_set_enabled", 1265174801, Godot.Handle (Self),
         [Link_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Link_Set_Enabled;

   Link_Get_Enabled_Bind : Runtime.Method_Cache;

   function Link_Get_Enabled (Self : Godot.NavigationServer3D.NavigationServer3D; Link : Godot.RID) return Boolean is
      Link_Argument : aliased constant Godot.RID := Link;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Link_Get_Enabled_Bind, "NavigationServer3D", "link_get_enabled", 4155700596, Godot.Handle (Self),
         [Link_Argument'Address], Result'Address);
      return Result /= 0;
   end Link_Get_Enabled;

   Link_Set_Bidirectional_Bind : Runtime.Method_Cache;

   procedure Link_Set_Bidirectional
     (Self          : Godot.NavigationServer3D.NavigationServer3D;
      Link          : Godot.RID;
      Bidirectional : Boolean) is
      Link_Argument : aliased constant Godot.RID := Link;
      Bidirectional_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Bidirectional);
   begin
      Runtime.Call (Link_Set_Bidirectional_Bind, "NavigationServer3D", "link_set_bidirectional", 1265174801,
         Godot.Handle (Self), [Link_Argument'Address, Bidirectional_Argument'Address], System.Null_Address);
   end Link_Set_Bidirectional;

   Link_Is_Bidirectional_Bind : Runtime.Method_Cache;

   function Link_Is_Bidirectional
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Boolean is
      Link_Argument : aliased constant Godot.RID := Link;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Link_Is_Bidirectional_Bind, "NavigationServer3D", "link_is_bidirectional", 4155700596,
         Godot.Handle (Self), [Link_Argument'Address], Result'Address);
      return Result /= 0;
   end Link_Is_Bidirectional;

   Link_Set_Navigation_Layers_Bind : Runtime.Method_Cache;

   procedure Link_Set_Navigation_Layers
     (Self              : Godot.NavigationServer3D.NavigationServer3D;
      Link              : Godot.RID;
      Navigation_Layers : Interfaces.Unsigned_32) is
      Link_Argument : aliased constant Godot.RID := Link;
      Navigation_Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Navigation_Layers);
   begin
      Runtime.Call (Link_Set_Navigation_Layers_Bind, "NavigationServer3D", "link_set_navigation_layers", 3411492887,
         Godot.Handle (Self), [Link_Argument'Address, Navigation_Layers_Argument'Address], System.Null_Address);
   end Link_Set_Navigation_Layers;

   Link_Get_Navigation_Layers_Bind : Runtime.Method_Cache;

   function Link_Get_Navigation_Layers
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Interfaces.Unsigned_32 is
      Link_Argument : aliased constant Godot.RID := Link;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Link_Get_Navigation_Layers_Bind, "NavigationServer3D", "link_get_navigation_layers", 2198884583,
         Godot.Handle (Self), [Link_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Link_Get_Navigation_Layers;

   Link_Set_Start_Position_Bind : Runtime.Method_Cache;

   procedure Link_Set_Start_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Link     : Godot.RID;
      Position : Godot.Vector3) is
      Link_Argument : aliased constant Godot.RID := Link;
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Link_Set_Start_Position_Bind, "NavigationServer3D", "link_set_start_position", 3227306858,
         Godot.Handle (Self), [Link_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Link_Set_Start_Position;

   Link_Get_Start_Position_Bind : Runtime.Method_Cache;

   function Link_Get_Start_Position
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Godot.Vector3 is
      Link_Argument : aliased constant Godot.RID := Link;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Link_Get_Start_Position_Bind, "NavigationServer3D", "link_get_start_position", 531438156,
         Godot.Handle (Self), [Link_Argument'Address], Result'Address);
      return Result;
   end Link_Get_Start_Position;

   Link_Set_End_Position_Bind : Runtime.Method_Cache;

   procedure Link_Set_End_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Link     : Godot.RID;
      Position : Godot.Vector3) is
      Link_Argument : aliased constant Godot.RID := Link;
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Link_Set_End_Position_Bind, "NavigationServer3D", "link_set_end_position", 3227306858,
         Godot.Handle (Self), [Link_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Link_Set_End_Position;

   Link_Get_End_Position_Bind : Runtime.Method_Cache;

   function Link_Get_End_Position
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Godot.Vector3 is
      Link_Argument : aliased constant Godot.RID := Link;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Link_Get_End_Position_Bind, "NavigationServer3D", "link_get_end_position", 531438156,
         Godot.Handle (Self), [Link_Argument'Address], Result'Address);
      return Result;
   end Link_Get_End_Position;

   Link_Set_Enter_Cost_Bind : Runtime.Method_Cache;

   procedure Link_Set_Enter_Cost
     (Self       : Godot.NavigationServer3D.NavigationServer3D;
      Link       : Godot.RID;
      Enter_Cost : Float) is
      Link_Argument : aliased constant Godot.RID := Link;
      Enter_Cost_Argument : aliased constant Long_Float := Long_Float (Enter_Cost);
   begin
      Runtime.Call (Link_Set_Enter_Cost_Bind, "NavigationServer3D", "link_set_enter_cost", 1794382983,
         Godot.Handle (Self), [Link_Argument'Address, Enter_Cost_Argument'Address], System.Null_Address);
   end Link_Set_Enter_Cost;

   Link_Get_Enter_Cost_Bind : Runtime.Method_Cache;

   function Link_Get_Enter_Cost (Self : Godot.NavigationServer3D.NavigationServer3D; Link : Godot.RID) return Float is
      Link_Argument : aliased constant Godot.RID := Link;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Link_Get_Enter_Cost_Bind, "NavigationServer3D", "link_get_enter_cost", 866169185,
         Godot.Handle (Self), [Link_Argument'Address], Result'Address);
      return Float (Result);
   end Link_Get_Enter_Cost;

   Link_Set_Travel_Cost_Bind : Runtime.Method_Cache;

   procedure Link_Set_Travel_Cost
     (Self        : Godot.NavigationServer3D.NavigationServer3D;
      Link        : Godot.RID;
      Travel_Cost : Float) is
      Link_Argument : aliased constant Godot.RID := Link;
      Travel_Cost_Argument : aliased constant Long_Float := Long_Float (Travel_Cost);
   begin
      Runtime.Call (Link_Set_Travel_Cost_Bind, "NavigationServer3D", "link_set_travel_cost", 1794382983,
         Godot.Handle (Self), [Link_Argument'Address, Travel_Cost_Argument'Address], System.Null_Address);
   end Link_Set_Travel_Cost;

   Link_Get_Travel_Cost_Bind : Runtime.Method_Cache;

   function Link_Get_Travel_Cost (Self : Godot.NavigationServer3D.NavigationServer3D; Link : Godot.RID) return Float is
      Link_Argument : aliased constant Godot.RID := Link;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Link_Get_Travel_Cost_Bind, "NavigationServer3D", "link_get_travel_cost", 866169185,
         Godot.Handle (Self), [Link_Argument'Address], Result'Address);
      return Float (Result);
   end Link_Get_Travel_Cost;

   Link_Set_Owner_Id_Bind : Runtime.Method_Cache;

   procedure Link_Set_Owner_Id
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Link     : Godot.RID;
      Owner_Id : Interfaces.Unsigned_64) is
      Link_Argument : aliased constant Godot.RID := Link;
      Owner_Id_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Owner_Id);
   begin
      Runtime.Call (Link_Set_Owner_Id_Bind, "NavigationServer3D", "link_set_owner_id", 3411492887,
         Godot.Handle (Self), [Link_Argument'Address, Owner_Id_Argument'Address], System.Null_Address);
   end Link_Set_Owner_Id;

   Link_Get_Owner_Id_Bind : Runtime.Method_Cache;

   function Link_Get_Owner_Id
     (Self : Godot.NavigationServer3D.NavigationServer3D;
      Link : Godot.RID) return Interfaces.Unsigned_64 is
      Link_Argument : aliased constant Godot.RID := Link;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Link_Get_Owner_Id_Bind, "NavigationServer3D", "link_get_owner_id", 2198884583,
         Godot.Handle (Self), [Link_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Link_Get_Owner_Id;

   Agent_Create_Bind : Runtime.Method_Cache;

   function Agent_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Agent_Create_Bind, "NavigationServer3D", "agent_create", 529393457, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Agent_Create;

   Agent_Set_Avoidance_Enabled_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Avoidance_Enabled
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Agent   : Godot.RID;
      Enabled : Boolean) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Agent_Set_Avoidance_Enabled_Bind, "NavigationServer3D", "agent_set_avoidance_enabled", 1265174801,
         Godot.Handle (Self), [Agent_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Agent_Set_Avoidance_Enabled;

   Agent_Get_Avoidance_Enabled_Bind : Runtime.Method_Cache;

   function Agent_Get_Avoidance_Enabled
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Boolean is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Agent_Get_Avoidance_Enabled_Bind, "NavigationServer3D", "agent_get_avoidance_enabled", 4155700596,
         Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Result /= 0;
   end Agent_Get_Avoidance_Enabled;

   Agent_Set_Use_3d_Avoidance_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Use_3d_Avoidance
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Agent   : Godot.RID;
      Enabled : Boolean) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Agent_Set_Use_3d_Avoidance_Bind, "NavigationServer3D", "agent_set_use_3d_avoidance", 1265174801,
         Godot.Handle (Self), [Agent_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Agent_Set_Use_3d_Avoidance;

   Agent_Get_Use_3d_Avoidance_Bind : Runtime.Method_Cache;

   function Agent_Get_Use_3d_Avoidance
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Boolean is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Agent_Get_Use_3d_Avoidance_Bind, "NavigationServer3D", "agent_get_use_3d_avoidance", 4155700596,
         Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Result /= 0;
   end Agent_Get_Use_3d_Avoidance;

   Agent_Set_Map_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Map
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID;
      Map   : Godot.RID) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Map_Argument : aliased constant Godot.RID := Map;
   begin
      Runtime.Call (Agent_Set_Map_Bind, "NavigationServer3D", "agent_set_map", 395945892, Godot.Handle (Self),
         [Agent_Argument'Address, Map_Argument'Address], System.Null_Address);
   end Agent_Set_Map;

   Agent_Get_Map_Bind : Runtime.Method_Cache;

   function Agent_Get_Map (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Godot.RID is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Agent_Get_Map_Bind, "NavigationServer3D", "agent_get_map", 3814569979, Godot.Handle (Self),
         [Agent_Argument'Address], Result'Address);
      return Result;
   end Agent_Get_Map;

   Agent_Set_Paused_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Paused
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Agent  : Godot.RID;
      Paused : Boolean) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Paused_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Paused);
   begin
      Runtime.Call (Agent_Set_Paused_Bind, "NavigationServer3D", "agent_set_paused", 1265174801, Godot.Handle (Self),
         [Agent_Argument'Address, Paused_Argument'Address], System.Null_Address);
   end Agent_Set_Paused;

   Agent_Get_Paused_Bind : Runtime.Method_Cache;

   function Agent_Get_Paused (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Boolean is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Agent_Get_Paused_Bind, "NavigationServer3D", "agent_get_paused", 4155700596, Godot.Handle (Self),
         [Agent_Argument'Address], Result'Address);
      return Result /= 0;
   end Agent_Get_Paused;

   Agent_Set_Neighbor_Distance_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Neighbor_Distance
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Distance : Float) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Agent_Set_Neighbor_Distance_Bind, "NavigationServer3D", "agent_set_neighbor_distance", 1794382983,
         Godot.Handle (Self), [Agent_Argument'Address, Distance_Argument'Address], System.Null_Address);
   end Agent_Set_Neighbor_Distance;

   Agent_Get_Neighbor_Distance_Bind : Runtime.Method_Cache;

   function Agent_Get_Neighbor_Distance
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Float is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Agent_Get_Neighbor_Distance_Bind, "NavigationServer3D", "agent_get_neighbor_distance", 866169185,
         Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Float (Result);
   end Agent_Get_Neighbor_Distance;

   Agent_Set_Max_Neighbors_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Max_Neighbors
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID;
      Count : Integer) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Agent_Set_Max_Neighbors_Bind, "NavigationServer3D", "agent_set_max_neighbors", 3411492887,
         Godot.Handle (Self), [Agent_Argument'Address, Count_Argument'Address], System.Null_Address);
   end Agent_Set_Max_Neighbors;

   Agent_Get_Max_Neighbors_Bind : Runtime.Method_Cache;

   function Agent_Get_Max_Neighbors
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Integer is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Agent_Get_Max_Neighbors_Bind, "NavigationServer3D", "agent_get_max_neighbors", 2198884583,
         Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Integer (Result);
   end Agent_Get_Max_Neighbors;

   Agent_Set_Time_Horizon_Agents_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Time_Horizon_Agents
     (Self         : Godot.NavigationServer3D.NavigationServer3D;
      Agent        : Godot.RID;
      Time_Horizon : Float) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Time_Horizon_Argument : aliased constant Long_Float := Long_Float (Time_Horizon);
   begin
      Runtime.Call (Agent_Set_Time_Horizon_Agents_Bind, "NavigationServer3D", "agent_set_time_horizon_agents",
         1794382983, Godot.Handle (Self), [Agent_Argument'Address, Time_Horizon_Argument'Address], System.Null_Address);
   end Agent_Set_Time_Horizon_Agents;

   Agent_Get_Time_Horizon_Agents_Bind : Runtime.Method_Cache;

   function Agent_Get_Time_Horizon_Agents
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Float is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Agent_Get_Time_Horizon_Agents_Bind, "NavigationServer3D", "agent_get_time_horizon_agents",
         866169185, Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Float (Result);
   end Agent_Get_Time_Horizon_Agents;

   Agent_Set_Time_Horizon_Obstacles_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Time_Horizon_Obstacles
     (Self         : Godot.NavigationServer3D.NavigationServer3D;
      Agent        : Godot.RID;
      Time_Horizon : Float) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Time_Horizon_Argument : aliased constant Long_Float := Long_Float (Time_Horizon);
   begin
      Runtime.Call (Agent_Set_Time_Horizon_Obstacles_Bind, "NavigationServer3D", "agent_set_time_horizon_obstacles",
         1794382983, Godot.Handle (Self), [Agent_Argument'Address, Time_Horizon_Argument'Address], System.Null_Address);
   end Agent_Set_Time_Horizon_Obstacles;

   Agent_Get_Time_Horizon_Obstacles_Bind : Runtime.Method_Cache;

   function Agent_Get_Time_Horizon_Obstacles
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Float is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Agent_Get_Time_Horizon_Obstacles_Bind, "NavigationServer3D", "agent_get_time_horizon_obstacles",
         866169185, Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Float (Result);
   end Agent_Get_Time_Horizon_Obstacles;

   Agent_Set_Radius_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Radius
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Agent  : Godot.RID;
      Radius : Float) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Agent_Set_Radius_Bind, "NavigationServer3D", "agent_set_radius", 1794382983, Godot.Handle (Self),
         [Agent_Argument'Address, Radius_Argument'Address], System.Null_Address);
   end Agent_Set_Radius;

   Agent_Get_Radius_Bind : Runtime.Method_Cache;

   function Agent_Get_Radius (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Float is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Agent_Get_Radius_Bind, "NavigationServer3D", "agent_get_radius", 866169185, Godot.Handle (Self),
         [Agent_Argument'Address], Result'Address);
      return Float (Result);
   end Agent_Get_Radius;

   Agent_Set_Height_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Height
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Agent  : Godot.RID;
      Height : Float) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
   begin
      Runtime.Call (Agent_Set_Height_Bind, "NavigationServer3D", "agent_set_height", 1794382983, Godot.Handle (Self),
         [Agent_Argument'Address, Height_Argument'Address], System.Null_Address);
   end Agent_Set_Height;

   Agent_Get_Height_Bind : Runtime.Method_Cache;

   function Agent_Get_Height (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Float is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Agent_Get_Height_Bind, "NavigationServer3D", "agent_get_height", 866169185, Godot.Handle (Self),
         [Agent_Argument'Address], Result'Address);
      return Float (Result);
   end Agent_Get_Height;

   Agent_Set_Max_Speed_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Max_Speed
     (Self      : Godot.NavigationServer3D.NavigationServer3D;
      Agent     : Godot.RID;
      Max_Speed : Float) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Max_Speed_Argument : aliased constant Long_Float := Long_Float (Max_Speed);
   begin
      Runtime.Call (Agent_Set_Max_Speed_Bind, "NavigationServer3D", "agent_set_max_speed", 1794382983,
         Godot.Handle (Self), [Agent_Argument'Address, Max_Speed_Argument'Address], System.Null_Address);
   end Agent_Set_Max_Speed;

   Agent_Get_Max_Speed_Bind : Runtime.Method_Cache;

   function Agent_Get_Max_Speed (Self : Godot.NavigationServer3D.NavigationServer3D; Agent : Godot.RID) return Float is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Agent_Get_Max_Speed_Bind, "NavigationServer3D", "agent_get_max_speed", 866169185,
         Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Float (Result);
   end Agent_Get_Max_Speed;

   Agent_Set_Velocity_Forced_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Velocity_Forced
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Velocity : Godot.Vector3) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Velocity_Argument : aliased constant Godot.Vector3 := Velocity;
   begin
      Runtime.Call (Agent_Set_Velocity_Forced_Bind, "NavigationServer3D", "agent_set_velocity_forced", 3227306858,
         Godot.Handle (Self), [Agent_Argument'Address, Velocity_Argument'Address], System.Null_Address);
   end Agent_Set_Velocity_Forced;

   Agent_Set_Velocity_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Velocity
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Velocity : Godot.Vector3) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Velocity_Argument : aliased constant Godot.Vector3 := Velocity;
   begin
      Runtime.Call (Agent_Set_Velocity_Bind, "NavigationServer3D", "agent_set_velocity", 3227306858,
         Godot.Handle (Self), [Agent_Argument'Address, Velocity_Argument'Address], System.Null_Address);
   end Agent_Set_Velocity;

   Agent_Get_Velocity_Bind : Runtime.Method_Cache;

   function Agent_Get_Velocity
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Godot.Vector3 is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Agent_Get_Velocity_Bind, "NavigationServer3D", "agent_get_velocity", 531438156,
         Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Result;
   end Agent_Get_Velocity;

   Agent_Set_Position_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Position : Godot.Vector3) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Agent_Set_Position_Bind, "NavigationServer3D", "agent_set_position", 3227306858,
         Godot.Handle (Self), [Agent_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Agent_Set_Position;

   Agent_Get_Position_Bind : Runtime.Method_Cache;

   function Agent_Get_Position
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Godot.Vector3 is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Agent_Get_Position_Bind, "NavigationServer3D", "agent_get_position", 531438156,
         Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Result;
   end Agent_Get_Position;

   Agent_Is_Map_Changed_Bind : Runtime.Method_Cache;

   function Agent_Is_Map_Changed
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Boolean is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Agent_Is_Map_Changed_Bind, "NavigationServer3D", "agent_is_map_changed", 4155700596,
         Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Result /= 0;
   end Agent_Is_Map_Changed;

   Agent_Set_Avoidance_Callback_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Avoidance_Callback
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Callback : Godot.Callable) is
      Agent_Argument : aliased constant Godot.RID := Agent;
   begin
      Runtime.Call (Agent_Set_Avoidance_Callback_Bind, "NavigationServer3D", "agent_set_avoidance_callback",
         3379118538, Godot.Handle (Self), [Agent_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
   end Agent_Set_Avoidance_Callback;

   Agent_Has_Avoidance_Callback_Bind : Runtime.Method_Cache;

   function Agent_Has_Avoidance_Callback
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Boolean is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Agent_Has_Avoidance_Callback_Bind, "NavigationServer3D", "agent_has_avoidance_callback",
         4155700596, Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Result /= 0;
   end Agent_Has_Avoidance_Callback;

   Agent_Set_Avoidance_Layers_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Avoidance_Layers
     (Self   : Godot.NavigationServer3D.NavigationServer3D;
      Agent  : Godot.RID;
      Layers : Interfaces.Unsigned_32) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
   begin
      Runtime.Call (Agent_Set_Avoidance_Layers_Bind, "NavigationServer3D", "agent_set_avoidance_layers", 3411492887,
         Godot.Handle (Self), [Agent_Argument'Address, Layers_Argument'Address], System.Null_Address);
   end Agent_Set_Avoidance_Layers;

   Agent_Get_Avoidance_Layers_Bind : Runtime.Method_Cache;

   function Agent_Get_Avoidance_Layers
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Interfaces.Unsigned_32 is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Agent_Get_Avoidance_Layers_Bind, "NavigationServer3D", "agent_get_avoidance_layers", 2198884583,
         Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Agent_Get_Avoidance_Layers;

   Agent_Set_Avoidance_Mask_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Avoidance_Mask
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID;
      Mask  : Interfaces.Unsigned_32) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Agent_Set_Avoidance_Mask_Bind, "NavigationServer3D", "agent_set_avoidance_mask", 3411492887,
         Godot.Handle (Self), [Agent_Argument'Address, Mask_Argument'Address], System.Null_Address);
   end Agent_Set_Avoidance_Mask;

   Agent_Get_Avoidance_Mask_Bind : Runtime.Method_Cache;

   function Agent_Get_Avoidance_Mask
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Interfaces.Unsigned_32 is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Agent_Get_Avoidance_Mask_Bind, "NavigationServer3D", "agent_get_avoidance_mask", 2198884583,
         Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Agent_Get_Avoidance_Mask;

   Agent_Set_Avoidance_Priority_Bind : Runtime.Method_Cache;

   procedure Agent_Set_Avoidance_Priority
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Agent    : Godot.RID;
      Priority : Float) is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Priority_Argument : aliased constant Long_Float := Long_Float (Priority);
   begin
      Runtime.Call (Agent_Set_Avoidance_Priority_Bind, "NavigationServer3D", "agent_set_avoidance_priority",
         1794382983, Godot.Handle (Self), [Agent_Argument'Address, Priority_Argument'Address], System.Null_Address);
   end Agent_Set_Avoidance_Priority;

   Agent_Get_Avoidance_Priority_Bind : Runtime.Method_Cache;

   function Agent_Get_Avoidance_Priority
     (Self  : Godot.NavigationServer3D.NavigationServer3D;
      Agent : Godot.RID) return Float is
      Agent_Argument : aliased constant Godot.RID := Agent;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Agent_Get_Avoidance_Priority_Bind, "NavigationServer3D", "agent_get_avoidance_priority",
         866169185, Godot.Handle (Self), [Agent_Argument'Address], Result'Address);
      return Float (Result);
   end Agent_Get_Avoidance_Priority;

   Obstacle_Create_Bind : Runtime.Method_Cache;

   function Obstacle_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Obstacle_Create_Bind, "NavigationServer3D", "obstacle_create", 529393457, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Obstacle_Create;

   Obstacle_Set_Avoidance_Enabled_Bind : Runtime.Method_Cache;

   procedure Obstacle_Set_Avoidance_Enabled
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Enabled  : Boolean) is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Obstacle_Set_Avoidance_Enabled_Bind, "NavigationServer3D", "obstacle_set_avoidance_enabled",
         1265174801, Godot.Handle (Self), [Obstacle_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Obstacle_Set_Avoidance_Enabled;

   Obstacle_Get_Avoidance_Enabled_Bind : Runtime.Method_Cache;

   function Obstacle_Get_Avoidance_Enabled
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Boolean is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Obstacle_Get_Avoidance_Enabled_Bind, "NavigationServer3D", "obstacle_get_avoidance_enabled",
         4155700596, Godot.Handle (Self), [Obstacle_Argument'Address], Result'Address);
      return Result /= 0;
   end Obstacle_Get_Avoidance_Enabled;

   Obstacle_Set_Use_3d_Avoidance_Bind : Runtime.Method_Cache;

   procedure Obstacle_Set_Use_3d_Avoidance
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Enabled  : Boolean) is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Obstacle_Set_Use_3d_Avoidance_Bind, "NavigationServer3D", "obstacle_set_use_3d_avoidance",
         1265174801, Godot.Handle (Self), [Obstacle_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Obstacle_Set_Use_3d_Avoidance;

   Obstacle_Get_Use_3d_Avoidance_Bind : Runtime.Method_Cache;

   function Obstacle_Get_Use_3d_Avoidance
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Boolean is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Obstacle_Get_Use_3d_Avoidance_Bind, "NavigationServer3D", "obstacle_get_use_3d_avoidance",
         4155700596, Godot.Handle (Self), [Obstacle_Argument'Address], Result'Address);
      return Result /= 0;
   end Obstacle_Get_Use_3d_Avoidance;

   Obstacle_Set_Map_Bind : Runtime.Method_Cache;

   procedure Obstacle_Set_Map
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Map      : Godot.RID) is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Map_Argument : aliased constant Godot.RID := Map;
   begin
      Runtime.Call (Obstacle_Set_Map_Bind, "NavigationServer3D", "obstacle_set_map", 395945892, Godot.Handle (Self),
         [Obstacle_Argument'Address, Map_Argument'Address], System.Null_Address);
   end Obstacle_Set_Map;

   Obstacle_Get_Map_Bind : Runtime.Method_Cache;

   function Obstacle_Get_Map
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Godot.RID is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Obstacle_Get_Map_Bind, "NavigationServer3D", "obstacle_get_map", 3814569979, Godot.Handle (Self),
         [Obstacle_Argument'Address], Result'Address);
      return Result;
   end Obstacle_Get_Map;

   Obstacle_Set_Paused_Bind : Runtime.Method_Cache;

   procedure Obstacle_Set_Paused
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Paused   : Boolean) is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Paused_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Paused);
   begin
      Runtime.Call (Obstacle_Set_Paused_Bind, "NavigationServer3D", "obstacle_set_paused", 1265174801,
         Godot.Handle (Self), [Obstacle_Argument'Address, Paused_Argument'Address], System.Null_Address);
   end Obstacle_Set_Paused;

   Obstacle_Get_Paused_Bind : Runtime.Method_Cache;

   function Obstacle_Get_Paused
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Boolean is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Obstacle_Get_Paused_Bind, "NavigationServer3D", "obstacle_get_paused", 4155700596,
         Godot.Handle (Self), [Obstacle_Argument'Address], Result'Address);
      return Result /= 0;
   end Obstacle_Get_Paused;

   Obstacle_Set_Radius_Bind : Runtime.Method_Cache;

   procedure Obstacle_Set_Radius
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Radius   : Float) is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Obstacle_Set_Radius_Bind, "NavigationServer3D", "obstacle_set_radius", 1794382983,
         Godot.Handle (Self), [Obstacle_Argument'Address, Radius_Argument'Address], System.Null_Address);
   end Obstacle_Set_Radius;

   Obstacle_Get_Radius_Bind : Runtime.Method_Cache;

   function Obstacle_Get_Radius
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Float is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Obstacle_Get_Radius_Bind, "NavigationServer3D", "obstacle_get_radius", 866169185,
         Godot.Handle (Self), [Obstacle_Argument'Address], Result'Address);
      return Float (Result);
   end Obstacle_Get_Radius;

   Obstacle_Set_Height_Bind : Runtime.Method_Cache;

   procedure Obstacle_Set_Height
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Height   : Float) is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
   begin
      Runtime.Call (Obstacle_Set_Height_Bind, "NavigationServer3D", "obstacle_set_height", 1794382983,
         Godot.Handle (Self), [Obstacle_Argument'Address, Height_Argument'Address], System.Null_Address);
   end Obstacle_Set_Height;

   Obstacle_Get_Height_Bind : Runtime.Method_Cache;

   function Obstacle_Get_Height
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Float is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Obstacle_Get_Height_Bind, "NavigationServer3D", "obstacle_get_height", 866169185,
         Godot.Handle (Self), [Obstacle_Argument'Address], Result'Address);
      return Float (Result);
   end Obstacle_Get_Height;

   Obstacle_Set_Velocity_Bind : Runtime.Method_Cache;

   procedure Obstacle_Set_Velocity
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Velocity : Godot.Vector3) is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Velocity_Argument : aliased constant Godot.Vector3 := Velocity;
   begin
      Runtime.Call (Obstacle_Set_Velocity_Bind, "NavigationServer3D", "obstacle_set_velocity", 3227306858,
         Godot.Handle (Self), [Obstacle_Argument'Address, Velocity_Argument'Address], System.Null_Address);
   end Obstacle_Set_Velocity;

   Obstacle_Get_Velocity_Bind : Runtime.Method_Cache;

   function Obstacle_Get_Velocity
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Godot.Vector3 is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Obstacle_Get_Velocity_Bind, "NavigationServer3D", "obstacle_get_velocity", 531438156,
         Godot.Handle (Self), [Obstacle_Argument'Address], Result'Address);
      return Result;
   end Obstacle_Get_Velocity;

   Obstacle_Set_Position_Bind : Runtime.Method_Cache;

   procedure Obstacle_Set_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Position : Godot.Vector3) is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Obstacle_Set_Position_Bind, "NavigationServer3D", "obstacle_set_position", 3227306858,
         Godot.Handle (Self), [Obstacle_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Obstacle_Set_Position;

   Obstacle_Get_Position_Bind : Runtime.Method_Cache;

   function Obstacle_Get_Position
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Godot.Vector3 is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Obstacle_Get_Position_Bind, "NavigationServer3D", "obstacle_get_position", 531438156,
         Godot.Handle (Self), [Obstacle_Argument'Address], Result'Address);
      return Result;
   end Obstacle_Get_Position;

   Obstacle_Set_Vertices_Bind : Runtime.Method_Cache;

   procedure Obstacle_Set_Vertices
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Vertices : Godot.PackedVector3Array) is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
   begin
      Runtime.Call (Obstacle_Set_Vertices_Bind, "NavigationServer3D", "obstacle_set_vertices", 4030257846,
         Godot.Handle (Self), [Obstacle_Argument'Address, Vertices.Value.Native'Address], System.Null_Address);
   end Obstacle_Set_Vertices;

   Obstacle_Get_Vertices_Bind : Runtime.Method_Cache;

   function Obstacle_Get_Vertices
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Godot.PackedVector3Array is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Obstacle_Get_Vertices_Bind, "NavigationServer3D", "obstacle_get_vertices", 808965560,
         Godot.Handle (Self), [Obstacle_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Obstacle_Get_Vertices;

   Obstacle_Set_Avoidance_Layers_Bind : Runtime.Method_Cache;

   procedure Obstacle_Set_Avoidance_Layers
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID;
      Layers   : Interfaces.Unsigned_32) is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
   begin
      Runtime.Call (Obstacle_Set_Avoidance_Layers_Bind, "NavigationServer3D", "obstacle_set_avoidance_layers",
         3411492887, Godot.Handle (Self), [Obstacle_Argument'Address, Layers_Argument'Address], System.Null_Address);
   end Obstacle_Set_Avoidance_Layers;

   Obstacle_Get_Avoidance_Layers_Bind : Runtime.Method_Cache;

   function Obstacle_Get_Avoidance_Layers
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Obstacle : Godot.RID) return Interfaces.Unsigned_32 is
      Obstacle_Argument : aliased constant Godot.RID := Obstacle;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Obstacle_Get_Avoidance_Layers_Bind, "NavigationServer3D", "obstacle_get_avoidance_layers",
         2198884583, Godot.Handle (Self), [Obstacle_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Obstacle_Get_Avoidance_Layers;

   Parse_Source_Geometry_Data_Bind : Runtime.Method_Cache;

   procedure Parse_Source_Geometry_Data
     (Self                 : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Root_Node            : Godot.Node.Node'Class;
      Callback             : Godot.Callable := Godot.Empty) is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
      Source_Geometry_Data_Argument : aliased constant System.Address := Godot.Handle (Source_Geometry_Data);
      Root_Node_Argument : aliased constant System.Address := Godot.Handle (Root_Node);
   begin
      Runtime.Call (Parse_Source_Geometry_Data_Bind, "NavigationServer3D", "parse_source_geometry_data", 3172802542,
         Godot.Handle (Self), [Navigation_Mesh_Argument'Address, Source_Geometry_Data_Argument'Address,
         Root_Node_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
   end Parse_Source_Geometry_Data;

   Bake_From_Source_Geometry_Data_Bind : Runtime.Method_Cache;

   procedure Bake_From_Source_Geometry_Data
     (Self                 : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty) is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
      Source_Geometry_Data_Argument : aliased constant System.Address := Godot.Handle (Source_Geometry_Data);
   begin
      Runtime.Call (Bake_From_Source_Geometry_Data_Bind, "NavigationServer3D", "bake_from_source_geometry_data",
         1286748856, Godot.Handle (Self), [Navigation_Mesh_Argument'Address, Source_Geometry_Data_Argument'Address,
         Callback.Value.Native'Address], System.Null_Address);
   end Bake_From_Source_Geometry_Data;

   Bake_From_Source_Geometry_Data_Async_Bind : Runtime.Method_Cache;

   procedure Bake_From_Source_Geometry_Data_Async
     (Self                 : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty) is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
      Source_Geometry_Data_Argument : aliased constant System.Address := Godot.Handle (Source_Geometry_Data);
   begin
      Runtime.Call (Bake_From_Source_Geometry_Data_Async_Bind, "NavigationServer3D",
         "bake_from_source_geometry_data_async", 1286748856, Godot.Handle (Self), [Navigation_Mesh_Argument'Address,
         Source_Geometry_Data_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
   end Bake_From_Source_Geometry_Data_Async;

   Is_Baking_Navigation_Mesh_Bind : Runtime.Method_Cache;

   function Is_Baking_Navigation_Mesh
     (Self            : Godot.NavigationServer3D.NavigationServer3D;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class) return Boolean is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Baking_Navigation_Mesh_Bind, "NavigationServer3D", "is_baking_navigation_mesh", 3142026141,
         Godot.Handle (Self), [Navigation_Mesh_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Baking_Navigation_Mesh;

   Source_Geometry_Parser_Create_Bind : Runtime.Method_Cache;

   function Source_Geometry_Parser_Create (Self : Godot.NavigationServer3D.NavigationServer3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Source_Geometry_Parser_Create_Bind, "NavigationServer3D", "source_geometry_parser_create",
         529393457, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Source_Geometry_Parser_Create;

   Source_Geometry_Parser_Set_Callback_Bind : Runtime.Method_Cache;

   procedure Source_Geometry_Parser_Set_Callback
     (Self     : Godot.NavigationServer3D.NavigationServer3D;
      Parser   : Godot.RID;
      Callback : Godot.Callable) is
      Parser_Argument : aliased constant Godot.RID := Parser;
   begin
      Runtime.Call (Source_Geometry_Parser_Set_Callback_Bind, "NavigationServer3D",
         "source_geometry_parser_set_callback", 3379118538, Godot.Handle (Self), [Parser_Argument'Address,
         Callback.Value.Native'Address], System.Null_Address);
   end Source_Geometry_Parser_Set_Callback;

   Simplify_Path_Bind : Runtime.Method_Cache;

   function Simplify_Path
     (Self    : Godot.NavigationServer3D.NavigationServer3D;
      Path    : Godot.PackedVector3Array;
      Epsilon : Float) return Godot.PackedVector3Array is
      Epsilon_Argument : aliased constant Long_Float := Long_Float (Epsilon);
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Simplify_Path_Bind, "NavigationServer3D", "simplify_path", 2344122170, Godot.Handle (Self),
         [Path.Value.Native'Address, Epsilon_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Simplify_Path;

   Free_Rid_Bind : Runtime.Method_Cache;

   procedure Free_Rid (Self : Godot.NavigationServer3D.NavigationServer3D; Rid_Value : Godot.RID) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Free_Rid_Bind, "NavigationServer3D", "free_rid", 2722037293, Godot.Handle (Self),
         [Rid_Value_Argument'Address], System.Null_Address);
   end Free_Rid;

   Set_Active_Bind : Runtime.Method_Cache;

   procedure Set_Active (Self : Godot.NavigationServer3D.NavigationServer3D; Active : Boolean) is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Set_Active_Bind, "NavigationServer3D", "set_active", 2586408642, Godot.Handle (Self),
         [Active_Argument'Address], System.Null_Address);
   end Set_Active;

   Set_Debug_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Debug_Enabled (Self : Godot.NavigationServer3D.NavigationServer3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Debug_Enabled_Bind, "NavigationServer3D", "set_debug_enabled", 2586408642,
         Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Debug_Enabled;

   Get_Debug_Enabled_Bind : Runtime.Method_Cache;

   function Get_Debug_Enabled (Self : Godot.NavigationServer3D.NavigationServer3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Debug_Enabled_Bind, "NavigationServer3D", "get_debug_enabled", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Debug_Enabled;

   Get_Process_Info_Bind : Runtime.Method_Cache;

   function Get_Process_Info
     (Self         : Godot.NavigationServer3D.NavigationServer3D;
      Process_Info : Godot.NavigationServer3D.ProcessInfo) return Integer is
      Process_Info_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NavigationServer3D.ProcessInfo'Enum_Rep (Process_Info);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Info_Bind, "NavigationServer3D", "get_process_info", 1938440894, Godot.Handle (Self),
         [Process_Info_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Process_Info;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "NavigationServer3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("NavigationServer3D", Godot.NavigationServer3D.NavigationServer3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.NavigationServer3D;
