--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.NavigationPathQueryParameters2D is

   --  Provides parameters for 2D navigation path queries.
   --
   --  By changing various properties of this object, such as the start and target position, you can configure
   --  path queries to the NavigationServer2D.
   type NavigationPathQueryParameters2D is new Godot.RefCounted.RefCounted with null record;

   type PathfindingAlgorithm is
      --  The path query uses the default A* pathfinding algorithm.
     (PATHFINDING_ALGORITHM_ASTAR);
   for PathfindingAlgorithm use
     (PATHFINDING_ALGORITHM_ASTAR => 0);
   for PathfindingAlgorithm'Size use 64;

   type PathPostProcessing is
      --  Applies a funnel algorithm to the raw path corridor found by the pathfinding algorithm. This will
      --  result in the shortest path possible inside the path corridor. This postprocessing very much depends
      --  on the navigation mesh polygon layout and the created corridor. Especially tile- or gridbased
      --  layouts can face artificial corners with diagonal movement due to a jagged path corridor imposed by
      --  the cell shapes.
     (PATH_POSTPROCESSING_CORRIDORFUNNEL,
      --  Centers every position in the middle of the traveled navigation mesh's polygon edge. This creates
      --  better paths for tile- or grid-based layouts that restrict the movement to the cells' centers.
      PATH_POSTPROCESSING_EDGECENTERED,
      --  Applies no postprocessing and returns the raw path corridor as found by the pathfinding algorithm.
      PATH_POSTPROCESSING_NONE);
   for PathPostProcessing use
     (PATH_POSTPROCESSING_CORRIDORFUNNEL => 0,
      PATH_POSTPROCESSING_EDGECENTERED => 1,
      PATH_POSTPROCESSING_NONE => 2);
   for PathPostProcessing'Size use 64;

   type PathMetadataFlags is new Interfaces.Unsigned_64;
   --  Don't include any additional metadata about the returned path.
   PATH_METADATA_INCLUDE_NONE   : constant PathMetadataFlags := 0;
   --  Include the type of navigation primitive (region or link) that each point of the path goes through.
   PATH_METADATA_INCLUDE_TYPES  : constant PathMetadataFlags := 1;
   --  Include the RIDs of the regions and links that each point of the path goes through.
   PATH_METADATA_INCLUDE_RIDS   : constant PathMetadataFlags := 2;
   --  Include the ObjectIDs of the Objects which manage the regions and links each point of the path goes
   --  through.
   PATH_METADATA_INCLUDE_OWNERS : constant PathMetadataFlags := 4;
   --  Include all available metadata about the returned path.
   PATH_METADATA_INCLUDE_ALL    : constant PathMetadataFlags := 7;

   --  A new NavigationPathQueryParameters2D, like NavigationPathQueryParameters2D.new () in GDScript.
   function Create return NavigationPathQueryParameters2D'Class;

   --  The pathfinding algorithm used in the path query.
   procedure Set_Pathfinding_Algorithm
     (Self                  : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Pathfinding_Algorithm : Godot.NavigationPathQueryParameters2D.PathfindingAlgorithm);

   --  The pathfinding algorithm used in the path query.
   function Get_Pathfinding_Algorithm
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D)
     return Godot.NavigationPathQueryParameters2D.PathfindingAlgorithm;

   --  The path postprocessing applied to the raw path corridor found by the pathfinding_algorithm.
   procedure Set_Path_Postprocessing
     (Self                : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Path_Postprocessing : Godot.NavigationPathQueryParameters2D.PathPostProcessing);

   --  The path postprocessing applied to the raw path corridor found by the pathfinding_algorithm.
   function Get_Path_Postprocessing
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D)
     return Godot.NavigationPathQueryParameters2D.PathPostProcessing;

   --  The navigation map RID used in the path query.
   procedure Set_Map (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D; Map : Godot.RID);

   --  The navigation map RID used in the path query.
   function Get_Map (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Godot.RID;

   --  The pathfinding start position in global coordinates.
   procedure Set_Start_Position
     (Self           : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Start_Position : Godot.Vector2);

   --  The pathfinding start position in global coordinates.
   function Get_Start_Position
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Godot.Vector2;

   --  The pathfinding target position in global coordinates.
   procedure Set_Target_Position
     (Self            : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Target_Position : Godot.Vector2);

   --  The pathfinding target position in global coordinates.
   function Get_Target_Position
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Godot.Vector2;

   --  The navigation layers the query will use (as a bitmask).
   procedure Set_Navigation_Layers
     (Self              : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Navigation_Layers : Interfaces.Unsigned_32);

   --  The navigation layers the query will use (as a bitmask).
   function Get_Navigation_Layers
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Interfaces.Unsigned_32;

   --  Additional information to include with the navigation path.
   procedure Set_Metadata_Flags
     (Self  : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Flags : Godot.NavigationPathQueryParameters2D.PathMetadataFlags);

   --  Additional information to include with the navigation path.
   function Get_Metadata_Flags
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D)
     return Godot.NavigationPathQueryParameters2D.PathMetadataFlags;

   --  If true a simplified version of the path will be returned with less critical path points removed. The
   --  simplification amount is controlled by simplify_epsilon. The simplification uses a variant of
   --  Ramer-Douglas-Peucker algorithm for curve point decimation.
   --  Path simplification can be helpful to mitigate various path following issues that can arise with certain
   --  agent types and script behaviors. E.g. "steering" agents or avoidance in "open fields".
   procedure Set_Simplify_Path
     (Self    : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Enabled : Boolean);

   --  If true a simplified version of the path will be returned with less critical path points removed. The
   --  simplification amount is controlled by simplify_epsilon. The simplification uses a variant of
   --  Ramer-Douglas-Peucker algorithm for curve point decimation.
   --  Path simplification can be helpful to mitigate various path following issues that can arise with certain
   --  agent types and script behaviors. E.g. "steering" agents or avoidance in "open fields".
   function Get_Simplify_Path
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Boolean;

   --  The path simplification amount in world units.
   procedure Set_Simplify_Epsilon
     (Self    : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Epsilon : Float);

   --  The path simplification amount in world units.
   function Get_Simplify_Epsilon
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Float;

   --  The list of region RIDs that will be included by the path query. Use NavigationRegion2D.Get_Rid to get the
   --  RID associated with a NavigationRegion2D node. If left empty all regions are included. If a region ends up
   --  being both included and excluded at the same time it will be excluded.
   --  Note: The returned array is copied and any changes to it will not update the original property value. To
   --  update the value you need to modify the returned array, and then set it to the property again.
   --  Godot types: Regions is Array[RID].
   procedure Set_Included_Regions
     (Self    : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Regions : Godot.GArray);

   --  The list of region RIDs that will be included by the path query. Use NavigationRegion2D.Get_Rid to get the
   --  RID associated with a NavigationRegion2D node. If left empty all regions are included. If a region ends up
   --  being both included and excluded at the same time it will be excluded.
   --  Note: The returned array is copied and any changes to it will not update the original property value. To
   --  update the value you need to modify the returned array, and then set it to the property again.
   --  Godot types: the result is Array[RID].
   function Get_Included_Regions
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Godot.GArray;

   --  The list of region RIDs that will be excluded from the path query. Use NavigationRegion2D.Get_Rid to get
   --  the RID associated with a NavigationRegion2D node.
   --  Note: The returned array is copied and any changes to it will not update the original property value. To
   --  update the value you need to modify the returned array, and then set it to the property again.
   --  Godot types: Regions is Array[RID].
   procedure Set_Excluded_Regions
     (Self    : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Regions : Godot.GArray);

   --  The list of region RIDs that will be excluded from the path query. Use NavigationRegion2D.Get_Rid to get
   --  the RID associated with a NavigationRegion2D node.
   --  Note: The returned array is copied and any changes to it will not update the original property value. To
   --  update the value you need to modify the returned array, and then set it to the property again.
   --  Godot types: the result is Array[RID].
   function Get_Excluded_Regions
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Godot.GArray;

   --  The maximum allowed length of the returned path in world units. A path will be clipped when going over
   --  this length. A value of 0 or below counts as disabled.
   procedure Set_Path_Return_Max_Length
     (Self   : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Length : Float);

   --  The maximum allowed length of the returned path in world units. A path will be clipped when going over
   --  this length. A value of 0 or below counts as disabled.
   function Get_Path_Return_Max_Length
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Float;

   --  The maximum allowed radius in world units that the returned path can be from the path start. The path will
   --  be clipped when going over this radius. A value of 0 or below counts as disabled.
   --  Note: This will perform a circle shaped clip operation on the path with the first path position being the
   --  circle's center position.
   procedure Set_Path_Return_Max_Radius
     (Self   : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Radius : Float);

   --  The maximum allowed radius in world units that the returned path can be from the path start. The path will
   --  be clipped when going over this radius. A value of 0 or below counts as disabled.
   --  Note: This will perform a circle shaped clip operation on the path with the first path position being the
   --  circle's center position.
   function Get_Path_Return_Max_Radius
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Float;

   --  The maximum number of polygons that are searched before the pathfinding cancels the search for a path to
   --  the (possibly unreachable or very far away) target position polygon. In this case the pathfinding resets
   --  and builds a path from the start polygon to the polygon that was found closest to the target position so
   --  far. A value of 0 or below counts as unlimited. In case of unlimited the pathfinding will search all
   --  polygons connected with the start polygon until either the target position polygon is found or all
   --  available polygon search options are exhausted.
   procedure Set_Path_Search_Max_Polygons
     (Self         : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Max_Polygons : Integer);

   --  The maximum number of polygons that are searched before the pathfinding cancels the search for a path to
   --  the (possibly unreachable or very far away) target position polygon. In this case the pathfinding resets
   --  and builds a path from the start polygon to the polygon that was found closest to the target position so
   --  far. A value of 0 or below counts as unlimited. In case of unlimited the pathfinding will search all
   --  polygons connected with the start polygon until either the target position polygon is found or all
   --  available polygon search options are exhausted.
   function Get_Path_Search_Max_Polygons
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Integer;

   --  The maximum distance a searched polygon can be away from the start polygon before the pathfinding cancels
   --  the search for a path to the (possibly unreachable or very far away) target position polygon. In this case
   --  the pathfinding resets and builds a path from the start polygon to the polygon that was found closest to
   --  the target position so far. A value of 0 or below counts as unlimited. In case of unlimited the
   --  pathfinding will search all polygons connected with the start polygon until either the target position
   --  polygon is found or all available polygon search options are exhausted.
   procedure Set_Path_Search_Max_Distance
     (Self     : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D;
      Distance : Float);

   --  The maximum distance a searched polygon can be away from the start polygon before the pathfinding cancels
   --  the search for a path to the (possibly unreachable or very far away) target position polygon. In this case
   --  the pathfinding resets and builds a path from the start polygon to the polygon that was found closest to
   --  the target position so far. A value of 0 or below counts as unlimited. In case of unlimited the
   --  pathfinding will search all polygons connected with the start polygon until either the target position
   --  polygon is found or all available polygon search options are exhausted.
   function Get_Path_Search_Max_Distance
     (Self : Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D) return Float;

   --  Make Extended, an Ada type derived from NavigationPathQueryParameters2D, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationPathQueryParameters2D.NavigationPathQueryParameters2D with private;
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
        (Extended, Name, "NavigationPathQueryParameters2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual,
          Icon, Image,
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

end Godot.NavigationPathQueryParameters2D;
