--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.Mesh;

package Godot.NavigationMesh is

   --  A navigation mesh that defines traversable areas and obstacles.
   --
   --  A navigation mesh is a collection of polygons that define which areas of an environment are traversable to
   --  aid agents in pathfinding through complicated spaces.
   type NavigationMesh is new Godot.Resource.Resource with null record;

   type SamplePartitionType is
      --  Watershed partitioning. Generally the best choice if you precompute the navigation mesh, use this if
      --  you have large open areas.
     (SAMPLE_PARTITION_WATERSHED,
      --  Monotone partitioning. Use this if you want fast navigation mesh generation.
      SAMPLE_PARTITION_MONOTONE,
      --  Layer partitioning. Good choice to use for tiled navigation mesh with medium and small sized tiles.
      SAMPLE_PARTITION_LAYERS,
      --  Represents the size of the SamplePartitionType enum.
      SAMPLE_PARTITION_MAX);
   for SamplePartitionType use
     (SAMPLE_PARTITION_WATERSHED => 0,
      SAMPLE_PARTITION_MONOTONE => 1,
      SAMPLE_PARTITION_LAYERS => 2,
      SAMPLE_PARTITION_MAX => 3);
   for SamplePartitionType'Size use 64;

   type ParsedGeometryType is
      --  Parses mesh instances as geometry. This includes MeshInstance3D, CSGShape3D, and GridMap nodes.
     (PARSED_GEOMETRY_MESH_INSTANCES,
      --  Parses StaticBody3D colliders as geometry. The collider should be in any of the layers specified by
      --  geometry_collision_mask.
      PARSED_GEOMETRY_STATIC_COLLIDERS,
      --  Both PARSED_GEOMETRY_MESH_INSTANCES and PARSED_GEOMETRY_STATIC_COLLIDERS.
      PARSED_GEOMETRY_BOTH,
      --  Represents the size of the ParsedGeometryType enum.
      PARSED_GEOMETRY_MAX);
   for ParsedGeometryType use
     (PARSED_GEOMETRY_MESH_INSTANCES => 0,
      PARSED_GEOMETRY_STATIC_COLLIDERS => 1,
      PARSED_GEOMETRY_BOTH => 2,
      PARSED_GEOMETRY_MAX => 3);
   for ParsedGeometryType'Size use 64;

   type SourceGeometryMode is
      --  Scans the child nodes of the root node recursively for geometry.
     (SOURCE_GEOMETRY_ROOT_NODE_CHILDREN,
      --  Scans nodes in a group and their child nodes recursively for geometry. The group is specified by
      --  geometry_source_group_name.
      SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN,
      --  Uses nodes in a group for geometry. The group is specified by geometry_source_group_name.
      SOURCE_GEOMETRY_GROUPS_EXPLICIT,
      --  Represents the size of the SourceGeometryMode enum.
      SOURCE_GEOMETRY_MAX);
   for SourceGeometryMode use
     (SOURCE_GEOMETRY_ROOT_NODE_CHILDREN => 0,
      SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN => 1,
      SOURCE_GEOMETRY_GROUPS_EXPLICIT => 2,
      SOURCE_GEOMETRY_MAX => 3);
   for SourceGeometryMode'Size use 64;

   --  A new NavigationMesh, like NavigationMesh.new () in GDScript.
   function Create return NavigationMesh'Class;

   --  Partitioning algorithm for creating the navigation mesh polys.
   procedure Set_Sample_Partition_Type
     (Self                  : Godot.NavigationMesh.NavigationMesh;
      Sample_Partition_Type : Godot.NavigationMesh.SamplePartitionType);

   --  Partitioning algorithm for creating the navigation mesh polys.
   function Get_Sample_Partition_Type
     (Self : Godot.NavigationMesh.NavigationMesh) return Godot.NavigationMesh.SamplePartitionType;

   --  Determines which type of nodes will be parsed as geometry.
   procedure Set_Parsed_Geometry_Type
     (Self          : Godot.NavigationMesh.NavigationMesh;
      Geometry_Type : Godot.NavigationMesh.ParsedGeometryType);

   --  Determines which type of nodes will be parsed as geometry.
   function Get_Parsed_Geometry_Type
     (Self : Godot.NavigationMesh.NavigationMesh) return Godot.NavigationMesh.ParsedGeometryType;

   --  The physics layers to scan for static colliders.
   --  Only used when geometry_parsed_geometry_type is PARSED_GEOMETRY_STATIC_COLLIDERS or PARSED_GEOMETRY_BOTH.
   procedure Set_Collision_Mask (Self : Godot.NavigationMesh.NavigationMesh; Mask : Interfaces.Unsigned_32);

   --  The physics layers to scan for static colliders.
   --  Only used when geometry_parsed_geometry_type is PARSED_GEOMETRY_STATIC_COLLIDERS or PARSED_GEOMETRY_BOTH.
   function Get_Collision_Mask (Self : Godot.NavigationMesh.NavigationMesh) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the geometry_collision_mask, given a
   --  Layer_Number between 1 and 32.
   procedure Set_Collision_Mask_Value
     (Self         : Godot.NavigationMesh.NavigationMesh;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the geometry_collision_mask is enabled, given a Layer_Number
   --  between 1 and 32.
   function Get_Collision_Mask_Value
     (Self         : Godot.NavigationMesh.NavigationMesh;
      Layer_Number : Integer) return Boolean;

   --  The source of the geometry used when baking.
   procedure Set_Source_Geometry_Mode
     (Self : Godot.NavigationMesh.NavigationMesh;
      Mask : Godot.NavigationMesh.SourceGeometryMode);

   --  The source of the geometry used when baking.
   function Get_Source_Geometry_Mode
     (Self : Godot.NavigationMesh.NavigationMesh) return Godot.NavigationMesh.SourceGeometryMode;

   --  The name of the group to scan for geometry.
   --  Only used when geometry_source_geometry_mode is SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN or
   --  SOURCE_GEOMETRY_GROUPS_EXPLICIT.
   procedure Set_Source_Group_Name (Self : Godot.NavigationMesh.NavigationMesh; Mask : Godot.StringName);

   --  The name of the group to scan for geometry.
   --  Only used when geometry_source_geometry_mode is SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN or
   --  SOURCE_GEOMETRY_GROUPS_EXPLICIT.
   function Get_Source_Group_Name (Self : Godot.NavigationMesh.NavigationMesh) return Godot.StringName;

   --  The cell size used to rasterize the navigation mesh vertices on the XZ plane. Must match with the cell
   --  size on the navigation map.
   procedure Set_Cell_Size (Self : Godot.NavigationMesh.NavigationMesh; Cell_Size : Float);

   --  The cell size used to rasterize the navigation mesh vertices on the XZ plane. Must match with the cell
   --  size on the navigation map.
   function Get_Cell_Size (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  The cell height used to rasterize the navigation mesh vertices on the Y axis. Must match with the cell
   --  height on the navigation map.
   procedure Set_Cell_Height (Self : Godot.NavigationMesh.NavigationMesh; Cell_Height : Float);

   --  The cell height used to rasterize the navigation mesh vertices on the Y axis. Must match with the cell
   --  height on the navigation map.
   function Get_Cell_Height (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  The size of the non-navigable border around the bake bounding area.
   --  In conjunction with the filter_baking_aabb and a edge_max_error value at 1.0 or below the border size can
   --  be used to bake tile aligned navigation meshes without the tile edges being shrunk by agent_radius.
   --  Note: If this value is not 0.0, it will be rounded up to the nearest multiple of cell_size during baking.
   procedure Set_Border_Size (Self : Godot.NavigationMesh.NavigationMesh; Border_Size : Float);

   --  The size of the non-navigable border around the bake bounding area.
   --  In conjunction with the filter_baking_aabb and a edge_max_error value at 1.0 or below the border size can
   --  be used to bake tile aligned navigation meshes without the tile edges being shrunk by agent_radius.
   --  Note: If this value is not 0.0, it will be rounded up to the nearest multiple of cell_size during baking.
   function Get_Border_Size (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  The minimum floor to ceiling height that will still allow the floor area to be considered walkable.
   --  Note: While baking, this value will be rounded up to the nearest multiple of cell_height.
   procedure Set_Agent_Height (Self : Godot.NavigationMesh.NavigationMesh; Agent_Height : Float);

   --  The minimum floor to ceiling height that will still allow the floor area to be considered walkable.
   --  Note: While baking, this value will be rounded up to the nearest multiple of cell_height.
   function Get_Agent_Height (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  The distance to erode/shrink the walkable area of the heightfield away from obstructions.
   --  Note: While baking, this value will be rounded up to the nearest multiple of cell_size.
   --  Note: The radius must be equal or higher than 0.0. If the radius is 0.0, it won't be possible to fix
   --  invalid outline overlaps and other precision errors during the baking process. As a result, some obstacles
   --  may be excluded incorrectly from the final navigation mesh, or may delete the navigation mesh's polygons.
   procedure Set_Agent_Radius (Self : Godot.NavigationMesh.NavigationMesh; Agent_Radius : Float);

   --  The distance to erode/shrink the walkable area of the heightfield away from obstructions.
   --  Note: While baking, this value will be rounded up to the nearest multiple of cell_size.
   --  Note: The radius must be equal or higher than 0.0. If the radius is 0.0, it won't be possible to fix
   --  invalid outline overlaps and other precision errors during the baking process. As a result, some obstacles
   --  may be excluded incorrectly from the final navigation mesh, or may delete the navigation mesh's polygons.
   function Get_Agent_Radius (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  The minimum ledge height that is considered to still be traversable.
   --  Note: While baking, this value will be rounded down to the nearest multiple of cell_height.
   procedure Set_Agent_Max_Climb (Self : Godot.NavigationMesh.NavigationMesh; Agent_Max_Climb : Float);

   --  The minimum ledge height that is considered to still be traversable.
   --  Note: While baking, this value will be rounded down to the nearest multiple of cell_height.
   function Get_Agent_Max_Climb (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  The maximum slope that is considered walkable, in degrees.
   procedure Set_Agent_Max_Slope (Self : Godot.NavigationMesh.NavigationMesh; Agent_Max_Slope : Float);

   --  The maximum slope that is considered walkable, in degrees.
   function Get_Agent_Max_Slope (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  The minimum size of a region for it to be created.
   --  Note: This value will be squared to calculate the minimum number of cells allowed to form isolated island
   --  areas. For example, a value of 8 will set the number of cells to 64.
   procedure Set_Region_Min_Size (Self : Godot.NavigationMesh.NavigationMesh; Region_Min_Size : Float);

   --  The minimum size of a region for it to be created.
   --  Note: This value will be squared to calculate the minimum number of cells allowed to form isolated island
   --  areas. For example, a value of 8 will set the number of cells to 64.
   function Get_Region_Min_Size (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  Any regions with a size smaller than this will be merged with larger regions if possible.
   --  Note: This value will be squared to calculate the number of cells. For example, a value of 20 will set the
   --  number of cells to 400.
   procedure Set_Region_Merge_Size (Self : Godot.NavigationMesh.NavigationMesh; Region_Merge_Size : Float);

   --  Any regions with a size smaller than this will be merged with larger regions if possible.
   --  Note: This value will be squared to calculate the number of cells. For example, a value of 20 will set the
   --  number of cells to 400.
   function Get_Region_Merge_Size (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  The maximum allowed length for contour edges along the border of the mesh. A value of 0.0 disables this
   --  feature.
   --  Note: While baking, this value will be rounded up to the nearest multiple of cell_size.
   procedure Set_Edge_Max_Length (Self : Godot.NavigationMesh.NavigationMesh; Edge_Max_Length : Float);

   --  The maximum allowed length for contour edges along the border of the mesh. A value of 0.0 disables this
   --  feature.
   --  Note: While baking, this value will be rounded up to the nearest multiple of cell_size.
   function Get_Edge_Max_Length (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  The maximum distance a simplified contour's border edges should deviate the original raw contour.
   procedure Set_Edge_Max_Error (Self : Godot.NavigationMesh.NavigationMesh; Edge_Max_Error : Float);

   --  The maximum distance a simplified contour's border edges should deviate the original raw contour.
   function Get_Edge_Max_Error (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  The maximum number of vertices allowed for polygons generated during the contour to polygon conversion
   --  process.
   procedure Set_Vertices_Per_Polygon (Self : Godot.NavigationMesh.NavigationMesh; Vertices_Per_Polygon : Float);

   --  The maximum number of vertices allowed for polygons generated during the contour to polygon conversion
   --  process.
   function Get_Vertices_Per_Polygon (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  The sampling distance to use when generating the detail mesh, in cell unit.
   procedure Set_Detail_Sample_Distance (Self : Godot.NavigationMesh.NavigationMesh; Detail_Sample_Dist : Float);

   --  The sampling distance to use when generating the detail mesh, in cell unit.
   function Get_Detail_Sample_Distance (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  The maximum distance the detail mesh surface should deviate from heightfield, in cell unit.
   procedure Set_Detail_Sample_Max_Error
     (Self                    : Godot.NavigationMesh.NavigationMesh;
      Detail_Sample_Max_Error : Float);

   --  The maximum distance the detail mesh surface should deviate from heightfield, in cell unit.
   function Get_Detail_Sample_Max_Error (Self : Godot.NavigationMesh.NavigationMesh) return Float;

   --  If true, marks non-walkable spans as walkable if their maximum is within agent_max_climb of a walkable
   --  neighbor.
   procedure Set_Filter_Low_Hanging_Obstacles
     (Self                         : Godot.NavigationMesh.NavigationMesh;
      Filter_Low_Hanging_Obstacles : Boolean);

   --  If true, marks non-walkable spans as walkable if their maximum is within agent_max_climb of a walkable
   --  neighbor.
   function Get_Filter_Low_Hanging_Obstacles (Self : Godot.NavigationMesh.NavigationMesh) return Boolean;

   --  If true, marks spans that are ledges as non-walkable.
   procedure Set_Filter_Ledge_Spans (Self : Godot.NavigationMesh.NavigationMesh; Filter_Ledge_Spans : Boolean);

   --  If true, marks spans that are ledges as non-walkable.
   function Get_Filter_Ledge_Spans (Self : Godot.NavigationMesh.NavigationMesh) return Boolean;

   --  If true, marks walkable spans as not walkable if the clearance above the span is less than agent_height.
   procedure Set_Filter_Walkable_Low_Height_Spans
     (Self                             : Godot.NavigationMesh.NavigationMesh;
      Filter_Walkable_Low_Height_Spans : Boolean);

   --  If true, marks walkable spans as not walkable if the clearance above the span is less than agent_height.
   function Get_Filter_Walkable_Low_Height_Spans (Self : Godot.NavigationMesh.NavigationMesh) return Boolean;

   --  If the baking AABB has a volume the navigation mesh baking will be restricted to its enclosing area.
   procedure Set_Filter_Baking_Aabb (Self : Godot.NavigationMesh.NavigationMesh; Baking_Aabb : Godot.AABB);

   --  If the baking AABB has a volume the navigation mesh baking will be restricted to its enclosing area.
   function Get_Filter_Baking_Aabb (Self : Godot.NavigationMesh.NavigationMesh) return Godot.AABB;

   --  The position offset applied to the filter_baking_aabb AABB.
   procedure Set_Filter_Baking_Aabb_Offset
     (Self               : Godot.NavigationMesh.NavigationMesh;
      Baking_Aabb_Offset : Godot.Vector3);

   --  The position offset applied to the filter_baking_aabb AABB.
   function Get_Filter_Baking_Aabb_Offset (Self : Godot.NavigationMesh.NavigationMesh) return Godot.Vector3;

   --  Sets the vertices that can be then indexed to create polygons with the Add_Polygon method.
   procedure Set_Vertices (Self : Godot.NavigationMesh.NavigationMesh; Vertices : Godot.PackedVector3Array);

   --  Returns a PackedVector3Array containing all the vertices being used to create the polygons.
   function Get_Vertices (Self : Godot.NavigationMesh.NavigationMesh) return Godot.PackedVector3Array;

   --  Adds a polygon using the indices of the vertices you get when calling Get_Vertices.
   procedure Add_Polygon (Self : Godot.NavigationMesh.NavigationMesh; Polygon : Godot.PackedInt32Array);

   --  Returns the number of polygons in the navigation mesh.
   function Get_Polygon_Count (Self : Godot.NavigationMesh.NavigationMesh) return Integer;

   --  Returns a PackedInt32Array containing the indices of the vertices of a created polygon.
   function Get_Polygon (Self : Godot.NavigationMesh.NavigationMesh; Idx : Integer) return Godot.PackedInt32Array;

   --  Clears the array of polygons, but it doesn't clear the array of vertices.
   procedure Clear_Polygons (Self : Godot.NavigationMesh.NavigationMesh);

   --  Initializes the navigation mesh by setting the vertices and indices according to a Mesh.
   --  Note: The given Mesh must be of type Mesh.PRIMITIVE_TRIANGLES and have an index array.
   procedure Create_From_Mesh (Self : Godot.NavigationMesh.NavigationMesh; Mesh_Value : Godot.Mesh.Mesh'Class);

   --  Clears the internal arrays for vertices and polygon indices.
   procedure Clear (Self : Godot.NavigationMesh.NavigationMesh);

   --  Make Extended, an Ada type derived from NavigationMesh, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationMesh.NavigationMesh with private;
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
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "NavigationMesh", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.NavigationMesh;
