--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.NavigationMesh;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.NavigationPolygon is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationPolygon.NavigationPolygon do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return NavigationPolygon'Class is
   begin
      return NavigationPolygon'Class (Runtime.Construct_Object ("NavigationPolygon", NavigationPolygon'Tag,
        Counted => True));
   end Create;

   Set_Vertices_Bind : Runtime.Method_Cache;

   procedure Set_Vertices (Self : Godot.NavigationPolygon.NavigationPolygon; Vertices : Godot.PackedVector2Array) is
   begin
      Runtime.Call (Set_Vertices_Bind, "NavigationPolygon", "set_vertices", 1509147220, Godot.Handle (Self),
         [Vertices.Value.Native'Address], System.Null_Address);
   end Set_Vertices;

   Get_Vertices_Bind : Runtime.Method_Cache;

   function Get_Vertices (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Vertices_Bind, "NavigationPolygon", "get_vertices", 2961356807, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Vertices;

   Add_Polygon_Bind : Runtime.Method_Cache;

   procedure Add_Polygon (Self : Godot.NavigationPolygon.NavigationPolygon; Polygon : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Add_Polygon_Bind, "NavigationPolygon", "add_polygon", 3614634198, Godot.Handle (Self),
         [Polygon.Value.Native'Address], System.Null_Address);
   end Add_Polygon;

   Get_Polygon_Count_Bind : Runtime.Method_Cache;

   function Get_Polygon_Count (Self : Godot.NavigationPolygon.NavigationPolygon) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Polygon_Count_Bind, "NavigationPolygon", "get_polygon_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Polygon_Count;

   Get_Polygon_Bind : Runtime.Method_Cache;

   function Get_Polygon
     (Self : Godot.NavigationPolygon.NavigationPolygon;
      Idx  : Integer) return Godot.PackedInt32Array is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Polygon_Bind, "NavigationPolygon", "get_polygon", 3668444399, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Polygon;

   Clear_Polygons_Bind : Runtime.Method_Cache;

   procedure Clear_Polygons (Self : Godot.NavigationPolygon.NavigationPolygon) is
   begin
      Runtime.Call (Clear_Polygons_Bind, "NavigationPolygon", "clear_polygons", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Polygons;

   Get_Navigation_Mesh_Bind : Runtime.Method_Cache;

   function Get_Navigation_Mesh
     (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.NavigationMesh.NavigationMesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Navigation_Mesh_Bind, "NavigationPolygon", "get_navigation_mesh", 330232164,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationMesh.NavigationMesh'Class (Runtime.Wrap (Result, Godot.NavigationMesh.NavigationMesh'Tag,
         Counted => True, Owned => True));
   end Get_Navigation_Mesh;

   Add_Outline_Bind : Runtime.Method_Cache;

   procedure Add_Outline (Self : Godot.NavigationPolygon.NavigationPolygon; Outline : Godot.PackedVector2Array) is
   begin
      Runtime.Call (Add_Outline_Bind, "NavigationPolygon", "add_outline", 1509147220, Godot.Handle (Self),
         [Outline.Value.Native'Address], System.Null_Address);
   end Add_Outline;

   Add_Outline_At_Index_Bind : Runtime.Method_Cache;

   procedure Add_Outline_At_Index
     (Self    : Godot.NavigationPolygon.NavigationPolygon;
      Outline : Godot.PackedVector2Array;
      Index   : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Add_Outline_At_Index_Bind, "NavigationPolygon", "add_outline_at_index", 1569738947,
         Godot.Handle (Self), [Outline.Value.Native'Address, Index_Argument'Address], System.Null_Address);
   end Add_Outline_At_Index;

   Get_Outline_Count_Bind : Runtime.Method_Cache;

   function Get_Outline_Count (Self : Godot.NavigationPolygon.NavigationPolygon) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Outline_Count_Bind, "NavigationPolygon", "get_outline_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Outline_Count;

   Set_Outline_Bind : Runtime.Method_Cache;

   procedure Set_Outline
     (Self    : Godot.NavigationPolygon.NavigationPolygon;
      Idx     : Integer;
      Outline : Godot.PackedVector2Array) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Outline_Bind, "NavigationPolygon", "set_outline", 1201971903, Godot.Handle (Self),
         [Idx_Argument'Address, Outline.Value.Native'Address], System.Null_Address);
   end Set_Outline;

   Get_Outline_Bind : Runtime.Method_Cache;

   function Get_Outline
     (Self : Godot.NavigationPolygon.NavigationPolygon;
      Idx  : Integer) return Godot.PackedVector2Array is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Outline_Bind, "NavigationPolygon", "get_outline", 3946907486, Godot.Handle (Self),
         [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Outline;

   Remove_Outline_Bind : Runtime.Method_Cache;

   procedure Remove_Outline (Self : Godot.NavigationPolygon.NavigationPolygon; Idx : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Remove_Outline_Bind, "NavigationPolygon", "remove_outline", 1286410249, Godot.Handle (Self),
         [Idx_Argument'Address], System.Null_Address);
   end Remove_Outline;

   Clear_Outlines_Bind : Runtime.Method_Cache;

   procedure Clear_Outlines (Self : Godot.NavigationPolygon.NavigationPolygon) is
   begin
      Runtime.Call (Clear_Outlines_Bind, "NavigationPolygon", "clear_outlines", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Outlines;

   Make_Polygons_From_Outlines_Bind : Runtime.Method_Cache;

   procedure Make_Polygons_From_Outlines (Self : Godot.NavigationPolygon.NavigationPolygon) is
   begin
      Runtime.Call (Make_Polygons_From_Outlines_Bind, "NavigationPolygon", "make_polygons_from_outlines", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Make_Polygons_From_Outlines;

   Set_Cell_Size_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Size (Self : Godot.NavigationPolygon.NavigationPolygon; Cell_Size : Float) is
      Cell_Size_Argument : aliased constant Long_Float := Long_Float (Cell_Size);
   begin
      Runtime.Call (Set_Cell_Size_Bind, "NavigationPolygon", "set_cell_size", 373806689, Godot.Handle (Self),
         [Cell_Size_Argument'Address], System.Null_Address);
   end Set_Cell_Size;

   Get_Cell_Size_Bind : Runtime.Method_Cache;

   function Get_Cell_Size (Self : Godot.NavigationPolygon.NavigationPolygon) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Cell_Size_Bind, "NavigationPolygon", "get_cell_size", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Cell_Size;

   Set_Border_Size_Bind : Runtime.Method_Cache;

   procedure Set_Border_Size (Self : Godot.NavigationPolygon.NavigationPolygon; Border_Size : Float) is
      Border_Size_Argument : aliased constant Long_Float := Long_Float (Border_Size);
   begin
      Runtime.Call (Set_Border_Size_Bind, "NavigationPolygon", "set_border_size", 373806689, Godot.Handle (Self),
         [Border_Size_Argument'Address], System.Null_Address);
   end Set_Border_Size;

   Get_Border_Size_Bind : Runtime.Method_Cache;

   function Get_Border_Size (Self : Godot.NavigationPolygon.NavigationPolygon) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Border_Size_Bind, "NavigationPolygon", "get_border_size", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Border_Size;

   Set_Sample_Partition_Type_Bind : Runtime.Method_Cache;

   procedure Set_Sample_Partition_Type
     (Self                  : Godot.NavigationPolygon.NavigationPolygon;
      Sample_Partition_Type : Godot.NavigationPolygon.SamplePartitionType) is
      Sample_Partition_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NavigationPolygon.SamplePartitionType'Enum_Rep (Sample_Partition_Type);
   begin
      Runtime.Call (Set_Sample_Partition_Type_Bind, "NavigationPolygon", "set_sample_partition_type", 2441478482,
         Godot.Handle (Self), [Sample_Partition_Type_Argument'Address], System.Null_Address);
   end Set_Sample_Partition_Type;

   Get_Sample_Partition_Type_Bind : Runtime.Method_Cache;

   function Get_Sample_Partition_Type
     (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.NavigationPolygon.SamplePartitionType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sample_Partition_Type_Bind, "NavigationPolygon", "get_sample_partition_type", 3887422851,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPolygon.SamplePartitionType'Enum_Val (Result);
   end Get_Sample_Partition_Type;

   Set_Parsed_Geometry_Type_Bind : Runtime.Method_Cache;

   procedure Set_Parsed_Geometry_Type
     (Self          : Godot.NavigationPolygon.NavigationPolygon;
      Geometry_Type : Godot.NavigationPolygon.ParsedGeometryType) is
      Geometry_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NavigationPolygon.ParsedGeometryType'Enum_Rep (Geometry_Type);
   begin
      Runtime.Call (Set_Parsed_Geometry_Type_Bind, "NavigationPolygon", "set_parsed_geometry_type", 2507971764,
         Godot.Handle (Self), [Geometry_Type_Argument'Address], System.Null_Address);
   end Set_Parsed_Geometry_Type;

   Get_Parsed_Geometry_Type_Bind : Runtime.Method_Cache;

   function Get_Parsed_Geometry_Type
     (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.NavigationPolygon.ParsedGeometryType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Parsed_Geometry_Type_Bind, "NavigationPolygon", "get_parsed_geometry_type", 1073219508,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPolygon.ParsedGeometryType'Enum_Val (Result);
   end Get_Parsed_Geometry_Type;

   Set_Parsed_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Parsed_Collision_Mask
     (Self : Godot.NavigationPolygon.NavigationPolygon;
      Mask : Interfaces.Unsigned_32) is
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Set_Parsed_Collision_Mask_Bind, "NavigationPolygon", "set_parsed_collision_mask", 1286410249,
         Godot.Handle (Self), [Mask_Argument'Address], System.Null_Address);
   end Set_Parsed_Collision_Mask;

   Get_Parsed_Collision_Mask_Bind : Runtime.Method_Cache;

   function Get_Parsed_Collision_Mask
     (Self : Godot.NavigationPolygon.NavigationPolygon) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Parsed_Collision_Mask_Bind, "NavigationPolygon", "get_parsed_collision_mask", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Parsed_Collision_Mask;

   Set_Parsed_Collision_Mask_Value_Bind : Runtime.Method_Cache;

   procedure Set_Parsed_Collision_Mask_Value
     (Self         : Godot.NavigationPolygon.NavigationPolygon;
      Layer_Number : Integer;
      Value        : Boolean) is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Parsed_Collision_Mask_Value_Bind, "NavigationPolygon", "set_parsed_collision_mask_value",
         300928843, Godot.Handle (Self), [Layer_Number_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set_Parsed_Collision_Mask_Value;

   Get_Parsed_Collision_Mask_Value_Bind : Runtime.Method_Cache;

   function Get_Parsed_Collision_Mask_Value
     (Self         : Godot.NavigationPolygon.NavigationPolygon;
      Layer_Number : Integer) return Boolean is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Parsed_Collision_Mask_Value_Bind, "NavigationPolygon", "get_parsed_collision_mask_value",
         1116898809, Godot.Handle (Self), [Layer_Number_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Parsed_Collision_Mask_Value;

   Set_Source_Geometry_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Source_Geometry_Mode
     (Self          : Godot.NavigationPolygon.NavigationPolygon;
      Geometry_Mode : Godot.NavigationPolygon.SourceGeometryMode) is
      Geometry_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NavigationPolygon.SourceGeometryMode'Enum_Rep (Geometry_Mode);
   begin
      Runtime.Call (Set_Source_Geometry_Mode_Bind, "NavigationPolygon", "set_source_geometry_mode", 4002316705,
         Godot.Handle (Self), [Geometry_Mode_Argument'Address], System.Null_Address);
   end Set_Source_Geometry_Mode;

   Get_Source_Geometry_Mode_Bind : Runtime.Method_Cache;

   function Get_Source_Geometry_Mode
     (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.NavigationPolygon.SourceGeometryMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Source_Geometry_Mode_Bind, "NavigationPolygon", "get_source_geometry_mode", 459686762,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NavigationPolygon.SourceGeometryMode'Enum_Val (Result);
   end Get_Source_Geometry_Mode;

   Set_Source_Geometry_Group_Name_Bind : Runtime.Method_Cache;

   procedure Set_Source_Geometry_Group_Name
     (Self       : Godot.NavigationPolygon.NavigationPolygon;
      Group_Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Source_Geometry_Group_Name_Bind, "NavigationPolygon", "set_source_geometry_group_name",
         3304788590, Godot.Handle (Self), [Group_Name.Value.Native'Address], System.Null_Address);
   end Set_Source_Geometry_Group_Name;

   Get_Source_Geometry_Group_Name_Bind : Runtime.Method_Cache;

   function Get_Source_Geometry_Group_Name (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Source_Geometry_Group_Name_Bind, "NavigationPolygon", "get_source_geometry_group_name",
         2002593661, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Source_Geometry_Group_Name;

   Set_Agent_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Agent_Radius (Self : Godot.NavigationPolygon.NavigationPolygon; Agent_Radius : Float) is
      Agent_Radius_Argument : aliased constant Long_Float := Long_Float (Agent_Radius);
   begin
      Runtime.Call (Set_Agent_Radius_Bind, "NavigationPolygon", "set_agent_radius", 373806689, Godot.Handle (Self),
         [Agent_Radius_Argument'Address], System.Null_Address);
   end Set_Agent_Radius;

   Get_Agent_Radius_Bind : Runtime.Method_Cache;

   function Get_Agent_Radius (Self : Godot.NavigationPolygon.NavigationPolygon) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Agent_Radius_Bind, "NavigationPolygon", "get_agent_radius", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Agent_Radius;

   Set_Baking_Rect_Bind : Runtime.Method_Cache;

   procedure Set_Baking_Rect (Self : Godot.NavigationPolygon.NavigationPolygon; Rect : Godot.Rect2) is
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
   begin
      Runtime.Call (Set_Baking_Rect_Bind, "NavigationPolygon", "set_baking_rect", 2046264180, Godot.Handle (Self),
         [Rect_Argument'Address], System.Null_Address);
   end Set_Baking_Rect;

   Get_Baking_Rect_Bind : Runtime.Method_Cache;

   function Get_Baking_Rect (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Baking_Rect_Bind, "NavigationPolygon", "get_baking_rect", 1639390495, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Baking_Rect;

   Set_Baking_Rect_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Baking_Rect_Offset (Self : Godot.NavigationPolygon.NavigationPolygon; Rect_Offset : Godot.Vector2) is
      Rect_Offset_Argument : aliased constant Godot.Vector2 := Rect_Offset;
   begin
      Runtime.Call (Set_Baking_Rect_Offset_Bind, "NavigationPolygon", "set_baking_rect_offset", 743155724,
         Godot.Handle (Self), [Rect_Offset_Argument'Address], System.Null_Address);
   end Set_Baking_Rect_Offset;

   Get_Baking_Rect_Offset_Bind : Runtime.Method_Cache;

   function Get_Baking_Rect_Offset (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Baking_Rect_Offset_Bind, "NavigationPolygon", "get_baking_rect_offset", 3341600327,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Baking_Rect_Offset;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.NavigationPolygon.NavigationPolygon) is
   begin
      Runtime.Call (Clear_Bind, "NavigationPolygon", "clear", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear;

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
         Class := Registry.New_Class (Name, "NavigationPolygon", New_Instance'Unrestricted_Access,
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("NavigationPolygon", Godot.NavigationPolygon.NavigationPolygon'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.NavigationPolygon;
