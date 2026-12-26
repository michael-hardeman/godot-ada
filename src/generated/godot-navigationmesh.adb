--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Mesh;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.NavigationMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationMesh.NavigationMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return NavigationMesh'Class is
   begin
      return NavigationMesh'Class (Runtime.Construct_Object ("NavigationMesh", NavigationMesh'Tag));
   end Create;

   Set_Sample_Partition_Type_Bind : Runtime.Method_Cache;

   procedure Set_Sample_Partition_Type
     (Self                  : Godot.NavigationMesh.NavigationMesh;
      Sample_Partition_Type : Godot.NavigationMesh.SamplePartitionType) is
      Sample_Partition_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NavigationMesh.SamplePartitionType'Enum_Rep (Sample_Partition_Type);
   begin
      Runtime.Call (Set_Sample_Partition_Type_Bind, "NavigationMesh", "set_sample_partition_type", 2472437533,
         Runtime.Not_Null (Godot.Handle (Self)), [Sample_Partition_Type_Argument'Address], System.Null_Address);
   end Set_Sample_Partition_Type;

   Get_Sample_Partition_Type_Bind : Runtime.Method_Cache;

   function Get_Sample_Partition_Type
     (Self : Godot.NavigationMesh.NavigationMesh) return Godot.NavigationMesh.SamplePartitionType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sample_Partition_Type_Bind, "NavigationMesh", "get_sample_partition_type", 833513918,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationMesh.SamplePartitionType'Enum_Val (Result);
   end Get_Sample_Partition_Type;

   Set_Parsed_Geometry_Type_Bind : Runtime.Method_Cache;

   procedure Set_Parsed_Geometry_Type
     (Self          : Godot.NavigationMesh.NavigationMesh;
      Geometry_Type : Godot.NavigationMesh.ParsedGeometryType) is
      Geometry_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NavigationMesh.ParsedGeometryType'Enum_Rep (Geometry_Type);
   begin
      Runtime.Call (Set_Parsed_Geometry_Type_Bind, "NavigationMesh", "set_parsed_geometry_type", 3064713163,
         Runtime.Not_Null (Godot.Handle (Self)), [Geometry_Type_Argument'Address], System.Null_Address);
   end Set_Parsed_Geometry_Type;

   Get_Parsed_Geometry_Type_Bind : Runtime.Method_Cache;

   function Get_Parsed_Geometry_Type
     (Self : Godot.NavigationMesh.NavigationMesh) return Godot.NavigationMesh.ParsedGeometryType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Parsed_Geometry_Type_Bind, "NavigationMesh", "get_parsed_geometry_type", 3928011953,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationMesh.ParsedGeometryType'Enum_Val (Result);
   end Get_Parsed_Geometry_Type;

   Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mask (Self : Godot.NavigationMesh.NavigationMesh; Mask : Interfaces.Unsigned_32) is
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Set_Collision_Mask_Bind, "NavigationMesh", "set_collision_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Mask_Argument'Address], System.Null_Address);
   end Set_Collision_Mask;

   Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Get_Collision_Mask (Self : Godot.NavigationMesh.NavigationMesh) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Mask_Bind, "NavigationMesh", "get_collision_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Collision_Mask;

   Set_Collision_Mask_Value_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.NavigationMesh.NavigationMesh;
      Layer_Number : Integer;
      Value        : Boolean) is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Collision_Mask_Value_Bind, "NavigationMesh", "set_collision_mask_value", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Set_Collision_Mask_Value;

   Get_Collision_Mask_Value_Bind : Runtime.Method_Cache;

   function Get_Collision_Mask_Value
     (Self         : Godot.NavigationMesh.NavigationMesh;
      Layer_Number : Integer) return Boolean is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Collision_Mask_Value_Bind, "NavigationMesh", "get_collision_mask_value", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Collision_Mask_Value;

   Set_Source_Geometry_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Source_Geometry_Mode
     (Self : Godot.NavigationMesh.NavigationMesh;
      Mask : Godot.NavigationMesh.SourceGeometryMode) is
      Mask_Argument : aliased constant Interfaces.Integer_64 := Godot.NavigationMesh.SourceGeometryMode'Enum_Rep (Mask);
   begin
      Runtime.Call (Set_Source_Geometry_Mode_Bind, "NavigationMesh", "set_source_geometry_mode", 2700825194,
         Runtime.Not_Null (Godot.Handle (Self)), [Mask_Argument'Address], System.Null_Address);
   end Set_Source_Geometry_Mode;

   Get_Source_Geometry_Mode_Bind : Runtime.Method_Cache;

   function Get_Source_Geometry_Mode
     (Self : Godot.NavigationMesh.NavigationMesh) return Godot.NavigationMesh.SourceGeometryMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Source_Geometry_Mode_Bind, "NavigationMesh", "get_source_geometry_mode", 2770484141,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationMesh.SourceGeometryMode'Enum_Val (Result);
   end Get_Source_Geometry_Mode;

   Set_Source_Group_Name_Bind : Runtime.Method_Cache;

   procedure Set_Source_Group_Name (Self : Godot.NavigationMesh.NavigationMesh; Mask : Godot.StringName) is
   begin
      Runtime.Call (Set_Source_Group_Name_Bind, "NavigationMesh", "set_source_group_name", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Mask.Value.Native'Address], System.Null_Address);
   end Set_Source_Group_Name;

   Get_Source_Group_Name_Bind : Runtime.Method_Cache;

   function Get_Source_Group_Name (Self : Godot.NavigationMesh.NavigationMesh) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Source_Group_Name_Bind, "NavigationMesh", "get_source_group_name", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Source_Group_Name;

   Set_Cell_Size_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Size (Self : Godot.NavigationMesh.NavigationMesh; Cell_Size : Float) is
      Cell_Size_Argument : aliased constant Long_Float := Long_Float (Cell_Size);
   begin
      Runtime.Call (Set_Cell_Size_Bind, "NavigationMesh", "set_cell_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Cell_Size_Argument'Address], System.Null_Address);
   end Set_Cell_Size;

   Get_Cell_Size_Bind : Runtime.Method_Cache;

   function Get_Cell_Size (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Cell_Size_Bind, "NavigationMesh", "get_cell_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Cell_Size;

   Set_Cell_Height_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Height (Self : Godot.NavigationMesh.NavigationMesh; Cell_Height : Float) is
      Cell_Height_Argument : aliased constant Long_Float := Long_Float (Cell_Height);
   begin
      Runtime.Call (Set_Cell_Height_Bind, "NavigationMesh", "set_cell_height", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Cell_Height_Argument'Address], System.Null_Address);
   end Set_Cell_Height;

   Get_Cell_Height_Bind : Runtime.Method_Cache;

   function Get_Cell_Height (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Cell_Height_Bind, "NavigationMesh", "get_cell_height", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Cell_Height;

   Set_Border_Size_Bind : Runtime.Method_Cache;

   procedure Set_Border_Size (Self : Godot.NavigationMesh.NavigationMesh; Border_Size : Float) is
      Border_Size_Argument : aliased constant Long_Float := Long_Float (Border_Size);
   begin
      Runtime.Call (Set_Border_Size_Bind, "NavigationMesh", "set_border_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Border_Size_Argument'Address], System.Null_Address);
   end Set_Border_Size;

   Get_Border_Size_Bind : Runtime.Method_Cache;

   function Get_Border_Size (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Border_Size_Bind, "NavigationMesh", "get_border_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Border_Size;

   Set_Agent_Height_Bind : Runtime.Method_Cache;

   procedure Set_Agent_Height (Self : Godot.NavigationMesh.NavigationMesh; Agent_Height : Float) is
      Agent_Height_Argument : aliased constant Long_Float := Long_Float (Agent_Height);
   begin
      Runtime.Call (Set_Agent_Height_Bind, "NavigationMesh", "set_agent_height", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Agent_Height_Argument'Address], System.Null_Address);
   end Set_Agent_Height;

   Get_Agent_Height_Bind : Runtime.Method_Cache;

   function Get_Agent_Height (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Agent_Height_Bind, "NavigationMesh", "get_agent_height", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Agent_Height;

   Set_Agent_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Agent_Radius (Self : Godot.NavigationMesh.NavigationMesh; Agent_Radius : Float) is
      Agent_Radius_Argument : aliased constant Long_Float := Long_Float (Agent_Radius);
   begin
      Runtime.Call (Set_Agent_Radius_Bind, "NavigationMesh", "set_agent_radius", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Agent_Radius_Argument'Address], System.Null_Address);
   end Set_Agent_Radius;

   Get_Agent_Radius_Bind : Runtime.Method_Cache;

   function Get_Agent_Radius (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Agent_Radius_Bind, "NavigationMesh", "get_agent_radius", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Agent_Radius;

   Set_Agent_Max_Climb_Bind : Runtime.Method_Cache;

   procedure Set_Agent_Max_Climb (Self : Godot.NavigationMesh.NavigationMesh; Agent_Max_Climb : Float) is
      Agent_Max_Climb_Argument : aliased constant Long_Float := Long_Float (Agent_Max_Climb);
   begin
      Runtime.Call (Set_Agent_Max_Climb_Bind, "NavigationMesh", "set_agent_max_climb", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Agent_Max_Climb_Argument'Address], System.Null_Address);
   end Set_Agent_Max_Climb;

   Get_Agent_Max_Climb_Bind : Runtime.Method_Cache;

   function Get_Agent_Max_Climb (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Agent_Max_Climb_Bind, "NavigationMesh", "get_agent_max_climb", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Agent_Max_Climb;

   Set_Agent_Max_Slope_Bind : Runtime.Method_Cache;

   procedure Set_Agent_Max_Slope (Self : Godot.NavigationMesh.NavigationMesh; Agent_Max_Slope : Float) is
      Agent_Max_Slope_Argument : aliased constant Long_Float := Long_Float (Agent_Max_Slope);
   begin
      Runtime.Call (Set_Agent_Max_Slope_Bind, "NavigationMesh", "set_agent_max_slope", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Agent_Max_Slope_Argument'Address], System.Null_Address);
   end Set_Agent_Max_Slope;

   Get_Agent_Max_Slope_Bind : Runtime.Method_Cache;

   function Get_Agent_Max_Slope (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Agent_Max_Slope_Bind, "NavigationMesh", "get_agent_max_slope", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Agent_Max_Slope;

   Set_Region_Min_Size_Bind : Runtime.Method_Cache;

   procedure Set_Region_Min_Size (Self : Godot.NavigationMesh.NavigationMesh; Region_Min_Size : Float) is
      Region_Min_Size_Argument : aliased constant Long_Float := Long_Float (Region_Min_Size);
   begin
      Runtime.Call (Set_Region_Min_Size_Bind, "NavigationMesh", "set_region_min_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Region_Min_Size_Argument'Address], System.Null_Address);
   end Set_Region_Min_Size;

   Get_Region_Min_Size_Bind : Runtime.Method_Cache;

   function Get_Region_Min_Size (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Region_Min_Size_Bind, "NavigationMesh", "get_region_min_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Region_Min_Size;

   Set_Region_Merge_Size_Bind : Runtime.Method_Cache;

   procedure Set_Region_Merge_Size (Self : Godot.NavigationMesh.NavigationMesh; Region_Merge_Size : Float) is
      Region_Merge_Size_Argument : aliased constant Long_Float := Long_Float (Region_Merge_Size);
   begin
      Runtime.Call (Set_Region_Merge_Size_Bind, "NavigationMesh", "set_region_merge_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Region_Merge_Size_Argument'Address], System.Null_Address);
   end Set_Region_Merge_Size;

   Get_Region_Merge_Size_Bind : Runtime.Method_Cache;

   function Get_Region_Merge_Size (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Region_Merge_Size_Bind, "NavigationMesh", "get_region_merge_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Region_Merge_Size;

   Set_Edge_Max_Length_Bind : Runtime.Method_Cache;

   procedure Set_Edge_Max_Length (Self : Godot.NavigationMesh.NavigationMesh; Edge_Max_Length : Float) is
      Edge_Max_Length_Argument : aliased constant Long_Float := Long_Float (Edge_Max_Length);
   begin
      Runtime.Call (Set_Edge_Max_Length_Bind, "NavigationMesh", "set_edge_max_length", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Edge_Max_Length_Argument'Address], System.Null_Address);
   end Set_Edge_Max_Length;

   Get_Edge_Max_Length_Bind : Runtime.Method_Cache;

   function Get_Edge_Max_Length (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Edge_Max_Length_Bind, "NavigationMesh", "get_edge_max_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Edge_Max_Length;

   Set_Edge_Max_Error_Bind : Runtime.Method_Cache;

   procedure Set_Edge_Max_Error (Self : Godot.NavigationMesh.NavigationMesh; Edge_Max_Error : Float) is
      Edge_Max_Error_Argument : aliased constant Long_Float := Long_Float (Edge_Max_Error);
   begin
      Runtime.Call (Set_Edge_Max_Error_Bind, "NavigationMesh", "set_edge_max_error", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Edge_Max_Error_Argument'Address], System.Null_Address);
   end Set_Edge_Max_Error;

   Get_Edge_Max_Error_Bind : Runtime.Method_Cache;

   function Get_Edge_Max_Error (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Edge_Max_Error_Bind, "NavigationMesh", "get_edge_max_error", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Edge_Max_Error;

   Set_Vertices_Per_Polygon_Bind : Runtime.Method_Cache;

   procedure Set_Vertices_Per_Polygon (Self : Godot.NavigationMesh.NavigationMesh; Vertices_Per_Polygon : Float) is
      Vertices_Per_Polygon_Argument : aliased constant Long_Float := Long_Float (Vertices_Per_Polygon);
   begin
      Runtime.Call (Set_Vertices_Per_Polygon_Bind, "NavigationMesh", "set_vertices_per_polygon", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertices_Per_Polygon_Argument'Address], System.Null_Address);
   end Set_Vertices_Per_Polygon;

   Get_Vertices_Per_Polygon_Bind : Runtime.Method_Cache;

   function Get_Vertices_Per_Polygon (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Vertices_Per_Polygon_Bind, "NavigationMesh", "get_vertices_per_polygon", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Vertices_Per_Polygon;

   Set_Detail_Sample_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Detail_Sample_Distance (Self : Godot.NavigationMesh.NavigationMesh; Detail_Sample_Dist : Float) is
      Detail_Sample_Dist_Argument : aliased constant Long_Float := Long_Float (Detail_Sample_Dist);
   begin
      Runtime.Call (Set_Detail_Sample_Distance_Bind, "NavigationMesh", "set_detail_sample_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Detail_Sample_Dist_Argument'Address], System.Null_Address);
   end Set_Detail_Sample_Distance;

   Get_Detail_Sample_Distance_Bind : Runtime.Method_Cache;

   function Get_Detail_Sample_Distance (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Detail_Sample_Distance_Bind, "NavigationMesh", "get_detail_sample_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Detail_Sample_Distance;

   Set_Detail_Sample_Max_Error_Bind : Runtime.Method_Cache;

   procedure Set_Detail_Sample_Max_Error
     (Self                    : Godot.NavigationMesh.NavigationMesh;
      Detail_Sample_Max_Error : Float) is
      Detail_Sample_Max_Error_Argument : aliased constant Long_Float := Long_Float (Detail_Sample_Max_Error);
   begin
      Runtime.Call (Set_Detail_Sample_Max_Error_Bind, "NavigationMesh", "set_detail_sample_max_error", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Detail_Sample_Max_Error_Argument'Address], System.Null_Address);
   end Set_Detail_Sample_Max_Error;

   Get_Detail_Sample_Max_Error_Bind : Runtime.Method_Cache;

   function Get_Detail_Sample_Max_Error (Self : Godot.NavigationMesh.NavigationMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Detail_Sample_Max_Error_Bind, "NavigationMesh", "get_detail_sample_max_error", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Detail_Sample_Max_Error;

   Set_Filter_Low_Hanging_Obstacles_Bind : Runtime.Method_Cache;

   procedure Set_Filter_Low_Hanging_Obstacles
     (Self                         : Godot.NavigationMesh.NavigationMesh;
      Filter_Low_Hanging_Obstacles : Boolean) is
      Filter_Low_Hanging_Obstacles_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Filter_Low_Hanging_Obstacles);
   begin
      Runtime.Call (Set_Filter_Low_Hanging_Obstacles_Bind, "NavigationMesh", "set_filter_low_hanging_obstacles",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Filter_Low_Hanging_Obstacles_Argument'Address],
         System.Null_Address);
   end Set_Filter_Low_Hanging_Obstacles;

   Get_Filter_Low_Hanging_Obstacles_Bind : Runtime.Method_Cache;

   function Get_Filter_Low_Hanging_Obstacles (Self : Godot.NavigationMesh.NavigationMesh) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Filter_Low_Hanging_Obstacles_Bind, "NavigationMesh", "get_filter_low_hanging_obstacles",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Filter_Low_Hanging_Obstacles;

   Set_Filter_Ledge_Spans_Bind : Runtime.Method_Cache;

   procedure Set_Filter_Ledge_Spans (Self : Godot.NavigationMesh.NavigationMesh; Filter_Ledge_Spans : Boolean) is
      Filter_Ledge_Spans_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Filter_Ledge_Spans);
   begin
      Runtime.Call (Set_Filter_Ledge_Spans_Bind, "NavigationMesh", "set_filter_ledge_spans", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Filter_Ledge_Spans_Argument'Address], System.Null_Address);
   end Set_Filter_Ledge_Spans;

   Get_Filter_Ledge_Spans_Bind : Runtime.Method_Cache;

   function Get_Filter_Ledge_Spans (Self : Godot.NavigationMesh.NavigationMesh) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Filter_Ledge_Spans_Bind, "NavigationMesh", "get_filter_ledge_spans", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Filter_Ledge_Spans;

   Set_Filter_Walkable_Low_Height_Spans_Bind : Runtime.Method_Cache;

   procedure Set_Filter_Walkable_Low_Height_Spans
     (Self                             : Godot.NavigationMesh.NavigationMesh;
      Filter_Walkable_Low_Height_Spans : Boolean) is
      Filter_Walkable_Low_Height_Spans_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Filter_Walkable_Low_Height_Spans);
   begin
      Runtime.Call (Set_Filter_Walkable_Low_Height_Spans_Bind, "NavigationMesh",
         "set_filter_walkable_low_height_spans", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Filter_Walkable_Low_Height_Spans_Argument'Address], System.Null_Address);
   end Set_Filter_Walkable_Low_Height_Spans;

   Get_Filter_Walkable_Low_Height_Spans_Bind : Runtime.Method_Cache;

   function Get_Filter_Walkable_Low_Height_Spans (Self : Godot.NavigationMesh.NavigationMesh) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Filter_Walkable_Low_Height_Spans_Bind, "NavigationMesh",
         "get_filter_walkable_low_height_spans", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Filter_Walkable_Low_Height_Spans;

   Set_Filter_Baking_Aabb_Bind : Runtime.Method_Cache;

   procedure Set_Filter_Baking_Aabb (Self : Godot.NavigationMesh.NavigationMesh; Baking_Aabb : Godot.AABB) is
      Baking_Aabb_Argument : aliased constant Godot.AABB := Baking_Aabb;
   begin
      Runtime.Call (Set_Filter_Baking_Aabb_Bind, "NavigationMesh", "set_filter_baking_aabb", 259215842,
         Runtime.Not_Null (Godot.Handle (Self)), [Baking_Aabb_Argument'Address], System.Null_Address);
   end Set_Filter_Baking_Aabb;

   Get_Filter_Baking_Aabb_Bind : Runtime.Method_Cache;

   function Get_Filter_Baking_Aabb (Self : Godot.NavigationMesh.NavigationMesh) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Get_Filter_Baking_Aabb_Bind, "NavigationMesh", "get_filter_baking_aabb", 1068685055,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Filter_Baking_Aabb;

   Set_Filter_Baking_Aabb_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Filter_Baking_Aabb_Offset
     (Self               : Godot.NavigationMesh.NavigationMesh;
      Baking_Aabb_Offset : Godot.Vector3) is
      Baking_Aabb_Offset_Argument : aliased constant Godot.Vector3 := Baking_Aabb_Offset;
   begin
      Runtime.Call (Set_Filter_Baking_Aabb_Offset_Bind, "NavigationMesh", "set_filter_baking_aabb_offset", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Baking_Aabb_Offset_Argument'Address], System.Null_Address);
   end Set_Filter_Baking_Aabb_Offset;

   Get_Filter_Baking_Aabb_Offset_Bind : Runtime.Method_Cache;

   function Get_Filter_Baking_Aabb_Offset (Self : Godot.NavigationMesh.NavigationMesh) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Filter_Baking_Aabb_Offset_Bind, "NavigationMesh", "get_filter_baking_aabb_offset", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Filter_Baking_Aabb_Offset;

   Set_Vertices_Bind : Runtime.Method_Cache;

   procedure Set_Vertices (Self : Godot.NavigationMesh.NavigationMesh; Vertices : Godot.PackedVector3Array) is
   begin
      Runtime.Call (Set_Vertices_Bind, "NavigationMesh", "set_vertices", 334873810,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertices.Value.Native'Address], System.Null_Address);
   end Set_Vertices;

   Get_Vertices_Bind : Runtime.Method_Cache;

   function Get_Vertices (Self : Godot.NavigationMesh.NavigationMesh) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Get_Vertices_Bind, "NavigationMesh", "get_vertices", 497664490,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Vertices;

   Add_Polygon_Bind : Runtime.Method_Cache;

   procedure Add_Polygon (Self : Godot.NavigationMesh.NavigationMesh; Polygon : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Add_Polygon_Bind, "NavigationMesh", "add_polygon", 3614634198,
         Runtime.Not_Null (Godot.Handle (Self)), [Polygon.Value.Native'Address], System.Null_Address);
   end Add_Polygon;

   Get_Polygon_Count_Bind : Runtime.Method_Cache;

   function Get_Polygon_Count (Self : Godot.NavigationMesh.NavigationMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Polygon_Count_Bind, "NavigationMesh", "get_polygon_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Polygon_Count;

   Get_Polygon_Bind : Runtime.Method_Cache;

   function Get_Polygon (Self : Godot.NavigationMesh.NavigationMesh; Idx : Integer) return Godot.PackedInt32Array is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Polygon_Bind, "NavigationMesh", "get_polygon", 3668444399,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Polygon;

   Clear_Polygons_Bind : Runtime.Method_Cache;

   procedure Clear_Polygons (Self : Godot.NavigationMesh.NavigationMesh) is
   begin
      Runtime.Call (Clear_Polygons_Bind, "NavigationMesh", "clear_polygons", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Polygons;

   Create_From_Mesh_Bind : Runtime.Method_Cache;

   procedure Create_From_Mesh (Self : Godot.NavigationMesh.NavigationMesh; Mesh_Value : Godot.Mesh.Mesh'Class) is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
   begin
      Runtime.Call (Create_From_Mesh_Bind, "NavigationMesh", "create_from_mesh", 194775623,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Value_Argument'Address], System.Null_Address);
   end Create_From_Mesh;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.NavigationMesh.NavigationMesh) is
   begin
      Runtime.Call (Clear_Bind, "NavigationMesh", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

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
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "NavigationMesh", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("NavigationMesh", Godot.NavigationMesh.NavigationMesh'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.NavigationMesh;
