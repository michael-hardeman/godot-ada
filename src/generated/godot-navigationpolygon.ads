--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.NavigationMesh;

package Godot.NavigationPolygon is

   --  A 2D navigation mesh that describes a traversable surface for pathfinding.
   --
   --  A navigation mesh can be created either by baking it with the help of the NavigationServer2D, or by adding
   --  vertices and convex polygon indices arrays manually.
   --  To bake a navigation mesh at least one outline needs to be added that defines the outer bounds of the
   --  baked area.
   --
   --    var new_navigation_mesh = NavigationPolygon.new()
   --    var bounding_outline = PackedVector2Array([Vector2(0, 0), Vector2(0, 50), Vector2(50, 50), Vector2(50, 0)])
   --    new_navigation_mesh.add_outline(bounding_outline)
   --    NavigationServer2D.bake_from_source_geometry_data(new_navigation_mesh, NavigationMeshSourceGeometryData2D.new()
   --  );
   --    $NavigationRegion2D.navigation_polygon = new_navigation_mesh
   --
   --  Adding vertices and polygon indices manually.
   --
   --    var new_navigation_mesh = NavigationPolygon.new()
   --    var new_vertices = PackedVector2Array([Vector2(0, 0), Vector2(0, 50), Vector2(50, 50), Vector2(50, 0)])
   --    new_navigation_mesh.vertices = new_vertices
   --    var new_polygon_indices = PackedInt32Array([0, 1, 2, 3])
   --    new_navigation_mesh.add_polygon(new_polygon_indices)
   --    $NavigationRegion2D.navigation_polygon = new_navigation_mesh
   type NavigationPolygon is new Godot.Resource.Resource with null record;

   type SamplePartitionType is
      --  Convex partitioning that results in a navigation mesh with convex polygons.
     (SAMPLE_PARTITION_CONVEX_PARTITION,
      --  Triangulation partitioning that results in a navigation mesh with triangle polygons.
      SAMPLE_PARTITION_TRIANGULATE,
      --  Represents the size of the SamplePartitionType enum.
      SAMPLE_PARTITION_MAX);
   for SamplePartitionType use
     (SAMPLE_PARTITION_CONVEX_PARTITION => 0,
      SAMPLE_PARTITION_TRIANGULATE => 1,
      SAMPLE_PARTITION_MAX => 2);
   for SamplePartitionType'Size use 64;

   type ParsedGeometryType is
      --  Parses mesh instances as obstruction geometry. This includes Polygon2D, MeshInstance2D,
      --  MultiMeshInstance2D, and TileMap nodes.
      --  Meshes are only parsed when they use a 2D vertices surface format.
     (PARSED_GEOMETRY_MESH_INSTANCES,
      --  Parses StaticBody2D and TileMap colliders as obstruction geometry. The collider should be in any of
      --  the layers specified by parsed_collision_mask.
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
      --  source_geometry_group_name.
      SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN,
      --  Uses nodes in a group for geometry. The group is specified by source_geometry_group_name.
      SOURCE_GEOMETRY_GROUPS_EXPLICIT,
      --  Represents the size of the SourceGeometryMode enum.
      SOURCE_GEOMETRY_MAX);
   for SourceGeometryMode use
     (SOURCE_GEOMETRY_ROOT_NODE_CHILDREN => 0,
      SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN => 1,
      SOURCE_GEOMETRY_GROUPS_EXPLICIT => 2,
      SOURCE_GEOMETRY_MAX => 3);
   for SourceGeometryMode'Size use 64;

   --  A new NavigationPolygon, like NavigationPolygon.new () in GDScript.
   function Create return NavigationPolygon'Class;

   --  Sets the vertices that can be then indexed to create polygons with the Add_Polygon method.
   procedure Set_Vertices (Self : Godot.NavigationPolygon.NavigationPolygon; Vertices : Godot.PackedVector2Array);

   --  Returns a PackedVector2Array containing all the vertices being used to create the polygons.
   function Get_Vertices (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.PackedVector2Array;

   --  Adds a polygon using the indices of the vertices you get when calling Get_Vertices.
   procedure Add_Polygon (Self : Godot.NavigationPolygon.NavigationPolygon; Polygon : Godot.PackedInt32Array);

   --  Returns the count of all polygons.
   function Get_Polygon_Count (Self : Godot.NavigationPolygon.NavigationPolygon) return Integer;

   --  Returns a PackedInt32Array containing the indices of the vertices of a created polygon.
   function Get_Polygon
     (Self : Godot.NavigationPolygon.NavigationPolygon;
      Idx  : Integer) return Godot.PackedInt32Array;

   --  Clears the array of polygons, but it doesn't clear the array of outlines and vertices.
   procedure Clear_Polygons (Self : Godot.NavigationPolygon.NavigationPolygon);

   --  Returns the NavigationMesh resulting from this navigation polygon. This navigation mesh can be used to
   --  update the navigation mesh of a region with the NavigationServer3D.Region_Set_Navigation_Mesh API
   --  directly.
   function Get_Navigation_Mesh
     (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.NavigationMesh.NavigationMesh'Class;

   --  Appends a PackedVector2Array that contains the vertices of an outline to the internal array that contains
   --  all the outlines.
   procedure Add_Outline (Self : Godot.NavigationPolygon.NavigationPolygon; Outline : Godot.PackedVector2Array);

   --  Adds a PackedVector2Array that contains the vertices of an outline to the internal array that contains all
   --  the outlines at a fixed position.
   procedure Add_Outline_At_Index
     (Self    : Godot.NavigationPolygon.NavigationPolygon;
      Outline : Godot.PackedVector2Array;
      Index   : Integer);

   --  Returns the number of outlines that were created in the editor or by script.
   function Get_Outline_Count (Self : Godot.NavigationPolygon.NavigationPolygon) return Integer;

   --  Changes an outline created in the editor or by script. You have to call Make_Polygons_From_Outlines for
   --  the polygons to update.
   procedure Set_Outline
     (Self    : Godot.NavigationPolygon.NavigationPolygon;
      Idx     : Integer;
      Outline : Godot.PackedVector2Array);

   --  Returns a PackedVector2Array containing the vertices of an outline that was created in the editor or by
   --  script.
   function Get_Outline
     (Self : Godot.NavigationPolygon.NavigationPolygon;
      Idx  : Integer) return Godot.PackedVector2Array;

   --  Removes an outline created in the editor or by script. You have to call Make_Polygons_From_Outlines for
   --  the polygons to update.
   procedure Remove_Outline (Self : Godot.NavigationPolygon.NavigationPolygon; Idx : Integer);

   --  Clears the array of the outlines, but it doesn't clear the vertices and the polygons that were created by
   --  them.
   procedure Clear_Outlines (Self : Godot.NavigationPolygon.NavigationPolygon);

   --  Creates polygons from the outlines added in the editor or by script.
   procedure Make_Polygons_From_Outlines (Self : Godot.NavigationPolygon.NavigationPolygon);

   --  The cell size used to rasterize the navigation mesh vertices. Must match with the cell size on the
   --  navigation map.
   procedure Set_Cell_Size (Self : Godot.NavigationPolygon.NavigationPolygon; Cell_Size : Float);

   --  The cell size used to rasterize the navigation mesh vertices. Must match with the cell size on the
   --  navigation map.
   function Get_Cell_Size (Self : Godot.NavigationPolygon.NavigationPolygon) return Float;

   --  The size of the non-navigable border around the bake bounding area defined by the baking_rect Rect2.
   --  In conjunction with the baking_rect the border size can be used to bake tile aligned navigation meshes
   --  without the tile edges being shrunk by agent_radius.
   procedure Set_Border_Size (Self : Godot.NavigationPolygon.NavigationPolygon; Border_Size : Float);

   --  The size of the non-navigable border around the bake bounding area defined by the baking_rect Rect2.
   --  In conjunction with the baking_rect the border size can be used to bake tile aligned navigation meshes
   --  without the tile edges being shrunk by agent_radius.
   function Get_Border_Size (Self : Godot.NavigationPolygon.NavigationPolygon) return Float;

   --  Partitioning algorithm for creating the navigation mesh polys.
   procedure Set_Sample_Partition_Type
     (Self                  : Godot.NavigationPolygon.NavigationPolygon;
      Sample_Partition_Type : Godot.NavigationPolygon.SamplePartitionType);

   --  Partitioning algorithm for creating the navigation mesh polys.
   function Get_Sample_Partition_Type
     (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.NavigationPolygon.SamplePartitionType;

   --  Determines which type of nodes will be parsed as geometry.
   procedure Set_Parsed_Geometry_Type
     (Self          : Godot.NavigationPolygon.NavigationPolygon;
      Geometry_Type : Godot.NavigationPolygon.ParsedGeometryType);

   --  Determines which type of nodes will be parsed as geometry.
   function Get_Parsed_Geometry_Type
     (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.NavigationPolygon.ParsedGeometryType;

   --  The physics layers to scan for static colliders.
   --  Only used when parsed_geometry_type is PARSED_GEOMETRY_STATIC_COLLIDERS or PARSED_GEOMETRY_BOTH.
   procedure Set_Parsed_Collision_Mask
     (Self : Godot.NavigationPolygon.NavigationPolygon;
      Mask : Interfaces.Unsigned_32);

   --  The physics layers to scan for static colliders.
   --  Only used when parsed_geometry_type is PARSED_GEOMETRY_STATIC_COLLIDERS or PARSED_GEOMETRY_BOTH.
   function Get_Parsed_Collision_Mask
     (Self : Godot.NavigationPolygon.NavigationPolygon) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the parsed_collision_mask, given a Layer_Number
   --  between 1 and 32.
   procedure Set_Parsed_Collision_Mask_Value
     (Self         : Godot.NavigationPolygon.NavigationPolygon;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the parsed_collision_mask is enabled, given a Layer_Number
   --  between 1 and 32.
   function Get_Parsed_Collision_Mask_Value
     (Self         : Godot.NavigationPolygon.NavigationPolygon;
      Layer_Number : Integer) return Boolean;

   --  The source of the geometry used when baking.
   procedure Set_Source_Geometry_Mode
     (Self          : Godot.NavigationPolygon.NavigationPolygon;
      Geometry_Mode : Godot.NavigationPolygon.SourceGeometryMode);

   --  The source of the geometry used when baking.
   function Get_Source_Geometry_Mode
     (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.NavigationPolygon.SourceGeometryMode;

   --  The group name of nodes that should be parsed for baking source geometry.
   --  Only used when source_geometry_mode is SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN or
   --  SOURCE_GEOMETRY_GROUPS_EXPLICIT.
   procedure Set_Source_Geometry_Group_Name
     (Self       : Godot.NavigationPolygon.NavigationPolygon;
      Group_Name : Godot.StringName);

   --  The group name of nodes that should be parsed for baking source geometry.
   --  Only used when source_geometry_mode is SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN or
   --  SOURCE_GEOMETRY_GROUPS_EXPLICIT.
   function Get_Source_Geometry_Group_Name (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.StringName;

   --  The distance to erode/shrink the walkable surface when baking the navigation mesh.
   --  Note: The radius must be equal or higher than 0.0. If the radius is 0.0, it won't be possible to fix
   --  invalid outline overlaps and other precision errors during the baking process. As a result, some obstacles
   --  may be excluded incorrectly from the final navigation mesh, or may delete the navigation mesh's polygons.
   procedure Set_Agent_Radius (Self : Godot.NavigationPolygon.NavigationPolygon; Agent_Radius : Float);

   --  The distance to erode/shrink the walkable surface when baking the navigation mesh.
   --  Note: The radius must be equal or higher than 0.0. If the radius is 0.0, it won't be possible to fix
   --  invalid outline overlaps and other precision errors during the baking process. As a result, some obstacles
   --  may be excluded incorrectly from the final navigation mesh, or may delete the navigation mesh's polygons.
   function Get_Agent_Radius (Self : Godot.NavigationPolygon.NavigationPolygon) return Float;

   --  If the baking Rect2 has an area the navigation mesh baking will be restricted to its enclosing area.
   procedure Set_Baking_Rect (Self : Godot.NavigationPolygon.NavigationPolygon; Rect : Godot.Rect2);

   --  If the baking Rect2 has an area the navigation mesh baking will be restricted to its enclosing area.
   function Get_Baking_Rect (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.Rect2;

   --  The position offset applied to the baking_rect Rect2.
   procedure Set_Baking_Rect_Offset (Self : Godot.NavigationPolygon.NavigationPolygon; Rect_Offset : Godot.Vector2);

   --  The position offset applied to the baking_rect Rect2.
   function Get_Baking_Rect_Offset (Self : Godot.NavigationPolygon.NavigationPolygon) return Godot.Vector2;

   --  Clears the internal arrays for vertices and polygon indices.
   procedure Clear (Self : Godot.NavigationPolygon.NavigationPolygon);

   --  Make Extended, an Ada type derived from NavigationPolygon, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationPolygon.NavigationPolygon with private;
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
        (Extended, Name, "NavigationPolygon", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.NavigationPolygon;
