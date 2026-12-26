--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.NavigationPathQueryParameters3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return NavigationPathQueryParameters3D'Class is
   begin
      return NavigationPathQueryParameters3D'Class (Runtime.Construct_Object ("NavigationPathQueryParameters3D",
        NavigationPathQueryParameters3D'Tag, Counted => True));
   end Create;

   Set_Pathfinding_Algorithm_Bind : Runtime.Method_Cache;

   procedure Set_Pathfinding_Algorithm
     (Self                  : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Pathfinding_Algorithm : Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm) is
      Pathfinding_Algorithm_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm'Enum_Rep (Pathfinding_Algorithm);
   begin
      Runtime.Call (Set_Pathfinding_Algorithm_Bind, "NavigationPathQueryParameters3D", "set_pathfinding_algorithm",
         394560454, Godot.Handle (Self), [Pathfinding_Algorithm_Argument'Address], System.Null_Address);
   end Set_Pathfinding_Algorithm;

   Get_Pathfinding_Algorithm_Bind : Runtime.Method_Cache;

   function Get_Pathfinding_Algorithm
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D)
     return Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Pathfinding_Algorithm_Bind, "NavigationPathQueryParameters3D", "get_pathfinding_algorithm",
         3398491350, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm'Enum_Val (Result);
   end Get_Pathfinding_Algorithm;

   Set_Path_Postprocessing_Bind : Runtime.Method_Cache;

   procedure Set_Path_Postprocessing
     (Self                : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Path_Postprocessing : Godot.NavigationPathQueryParameters3D.PathPostProcessing) is
      Path_Postprocessing_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NavigationPathQueryParameters3D.PathPostProcessing'Enum_Rep (Path_Postprocessing);
   begin
      Runtime.Call (Set_Path_Postprocessing_Bind, "NavigationPathQueryParameters3D", "set_path_postprocessing",
         2267362344, Godot.Handle (Self), [Path_Postprocessing_Argument'Address], System.Null_Address);
   end Set_Path_Postprocessing;

   Get_Path_Postprocessing_Bind : Runtime.Method_Cache;

   function Get_Path_Postprocessing
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D)
     return Godot.NavigationPathQueryParameters3D.PathPostProcessing is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Path_Postprocessing_Bind, "NavigationPathQueryParameters3D", "get_path_postprocessing",
         3883858360, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPathQueryParameters3D.PathPostProcessing'Enum_Val (Result);
   end Get_Path_Postprocessing;

   Set_Map_Bind : Runtime.Method_Cache;

   procedure Set_Map (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D; Map : Godot.RID) is
      Map_Argument : aliased constant Godot.RID := Map;
   begin
      Runtime.Call (Set_Map_Bind, "NavigationPathQueryParameters3D", "set_map", 2722037293, Godot.Handle (Self),
         [Map_Argument'Address], System.Null_Address);
   end Set_Map;

   Get_Map_Bind : Runtime.Method_Cache;

   function Get_Map (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Map_Bind, "NavigationPathQueryParameters3D", "get_map", 2944877500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Map;

   Set_Start_Position_Bind : Runtime.Method_Cache;

   procedure Set_Start_Position
     (Self           : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Start_Position : Godot.Vector3) is
      Start_Position_Argument : aliased constant Godot.Vector3 := Start_Position;
   begin
      Runtime.Call (Set_Start_Position_Bind, "NavigationPathQueryParameters3D", "set_start_position", 3460891852,
         Godot.Handle (Self), [Start_Position_Argument'Address], System.Null_Address);
   end Set_Start_Position;

   Get_Start_Position_Bind : Runtime.Method_Cache;

   function Get_Start_Position
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Start_Position_Bind, "NavigationPathQueryParameters3D", "get_start_position", 3360562783,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Start_Position;

   Set_Target_Position_Bind : Runtime.Method_Cache;

   procedure Set_Target_Position
     (Self            : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Target_Position : Godot.Vector3) is
      Target_Position_Argument : aliased constant Godot.Vector3 := Target_Position;
   begin
      Runtime.Call (Set_Target_Position_Bind, "NavigationPathQueryParameters3D", "set_target_position", 3460891852,
         Godot.Handle (Self), [Target_Position_Argument'Address], System.Null_Address);
   end Set_Target_Position;

   Get_Target_Position_Bind : Runtime.Method_Cache;

   function Get_Target_Position
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Target_Position_Bind, "NavigationPathQueryParameters3D", "get_target_position", 3360562783,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Target_Position;

   Set_Navigation_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Navigation_Layers
     (Self              : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Navigation_Layers : Interfaces.Unsigned_32) is
      Navigation_Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Navigation_Layers);
   begin
      Runtime.Call (Set_Navigation_Layers_Bind, "NavigationPathQueryParameters3D", "set_navigation_layers",
         1286410249, Godot.Handle (Self), [Navigation_Layers_Argument'Address], System.Null_Address);
   end Set_Navigation_Layers;

   Get_Navigation_Layers_Bind : Runtime.Method_Cache;

   function Get_Navigation_Layers
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Navigation_Layers_Bind, "NavigationPathQueryParameters3D", "get_navigation_layers",
         3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Navigation_Layers;

   Set_Metadata_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Metadata_Flags
     (Self  : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Flags : Godot.NavigationPathQueryParameters3D.PathMetadataFlags) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Metadata_Flags_Bind, "NavigationPathQueryParameters3D", "set_metadata_flags", 2713846708,
         Godot.Handle (Self), [Flags_Argument'Address], System.Null_Address);
   end Set_Metadata_Flags;

   Get_Metadata_Flags_Bind : Runtime.Method_Cache;

   function Get_Metadata_Flags
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D)
     return Godot.NavigationPathQueryParameters3D.PathMetadataFlags is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Metadata_Flags_Bind, "NavigationPathQueryParameters3D", "get_metadata_flags", 1582332802,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPathQueryParameters3D.PathMetadataFlags (Runtime.To_Unsigned_64 (Result));
   end Get_Metadata_Flags;

   Set_Simplify_Path_Bind : Runtime.Method_Cache;

   procedure Set_Simplify_Path
     (Self    : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Simplify_Path_Bind, "NavigationPathQueryParameters3D", "set_simplify_path", 2586408642,
         Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Simplify_Path;

   Get_Simplify_Path_Bind : Runtime.Method_Cache;

   function Get_Simplify_Path
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Simplify_Path_Bind, "NavigationPathQueryParameters3D", "get_simplify_path", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Simplify_Path;

   Set_Simplify_Epsilon_Bind : Runtime.Method_Cache;

   procedure Set_Simplify_Epsilon
     (Self    : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Epsilon : Float) is
      Epsilon_Argument : aliased constant Long_Float := Long_Float (Epsilon);
   begin
      Runtime.Call (Set_Simplify_Epsilon_Bind, "NavigationPathQueryParameters3D", "set_simplify_epsilon", 373806689,
         Godot.Handle (Self), [Epsilon_Argument'Address], System.Null_Address);
   end Set_Simplify_Epsilon;

   Get_Simplify_Epsilon_Bind : Runtime.Method_Cache;

   function Get_Simplify_Epsilon
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Simplify_Epsilon_Bind, "NavigationPathQueryParameters3D", "get_simplify_epsilon", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Simplify_Epsilon;

   Set_Included_Regions_Bind : Runtime.Method_Cache;

   procedure Set_Included_Regions
     (Self    : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Regions : Godot.GArray) is
   begin
      Runtime.Call (Set_Included_Regions_Bind, "NavigationPathQueryParameters3D", "set_included_regions", 381264803,
         Godot.Handle (Self), [Regions.Value.Native'Address], System.Null_Address);
   end Set_Included_Regions;

   Get_Included_Regions_Bind : Runtime.Method_Cache;

   function Get_Included_Regions
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Included_Regions_Bind, "NavigationPathQueryParameters3D", "get_included_regions", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Included_Regions;

   Set_Excluded_Regions_Bind : Runtime.Method_Cache;

   procedure Set_Excluded_Regions
     (Self    : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Regions : Godot.GArray) is
   begin
      Runtime.Call (Set_Excluded_Regions_Bind, "NavigationPathQueryParameters3D", "set_excluded_regions", 381264803,
         Godot.Handle (Self), [Regions.Value.Native'Address], System.Null_Address);
   end Set_Excluded_Regions;

   Get_Excluded_Regions_Bind : Runtime.Method_Cache;

   function Get_Excluded_Regions
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Excluded_Regions_Bind, "NavigationPathQueryParameters3D", "get_excluded_regions", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Excluded_Regions;

   Set_Path_Return_Max_Length_Bind : Runtime.Method_Cache;

   procedure Set_Path_Return_Max_Length
     (Self   : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Length : Float) is
      Length_Argument : aliased constant Long_Float := Long_Float (Length);
   begin
      Runtime.Call (Set_Path_Return_Max_Length_Bind, "NavigationPathQueryParameters3D", "set_path_return_max_length",
         373806689, Godot.Handle (Self), [Length_Argument'Address], System.Null_Address);
   end Set_Path_Return_Max_Length;

   Get_Path_Return_Max_Length_Bind : Runtime.Method_Cache;

   function Get_Path_Return_Max_Length
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Return_Max_Length_Bind, "NavigationPathQueryParameters3D", "get_path_return_max_length",
         1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Return_Max_Length;

   Set_Path_Return_Max_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Path_Return_Max_Radius
     (Self   : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Path_Return_Max_Radius_Bind, "NavigationPathQueryParameters3D", "set_path_return_max_radius",
         373806689, Godot.Handle (Self), [Radius_Argument'Address], System.Null_Address);
   end Set_Path_Return_Max_Radius;

   Get_Path_Return_Max_Radius_Bind : Runtime.Method_Cache;

   function Get_Path_Return_Max_Radius
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Return_Max_Radius_Bind, "NavigationPathQueryParameters3D", "get_path_return_max_radius",
         1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Return_Max_Radius;

   Set_Path_Search_Max_Polygons_Bind : Runtime.Method_Cache;

   procedure Set_Path_Search_Max_Polygons
     (Self         : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Max_Polygons : Integer) is
      Max_Polygons_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Polygons);
   begin
      Runtime.Call (Set_Path_Search_Max_Polygons_Bind, "NavigationPathQueryParameters3D",
         "set_path_search_max_polygons", 1286410249, Godot.Handle (Self), [Max_Polygons_Argument'Address],
         System.Null_Address);
   end Set_Path_Search_Max_Polygons;

   Get_Path_Search_Max_Polygons_Bind : Runtime.Method_Cache;

   function Get_Path_Search_Max_Polygons
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Path_Search_Max_Polygons_Bind, "NavigationPathQueryParameters3D",
         "get_path_search_max_polygons", 3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Path_Search_Max_Polygons;

   Set_Path_Search_Max_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Path_Search_Max_Distance
     (Self     : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D;
      Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Path_Search_Max_Distance_Bind, "NavigationPathQueryParameters3D",
         "set_path_search_max_distance", 373806689, Godot.Handle (Self), [Distance_Argument'Address],
         System.Null_Address);
   end Set_Path_Search_Max_Distance;

   Get_Path_Search_Max_Distance_Bind : Runtime.Method_Cache;

   function Get_Path_Search_Max_Distance
     (Self : Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Search_Max_Distance_Bind, "NavigationPathQueryParameters3D",
         "get_path_search_max_distance", 1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Search_Max_Distance;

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
         Class := Registry.New_Class (Name, "NavigationPathQueryParameters3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("NavigationPathQueryParameters3D",
        Godot.NavigationPathQueryParameters3D.NavigationPathQueryParameters3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.NavigationPathQueryParameters3D;
