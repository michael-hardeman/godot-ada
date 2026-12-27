--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.AStar3D is

   --  An implementation of A* for finding the shortest path between two vertices on a connected graph in 3D
   --  space.
   --
   --  A* (A star) is a computer algorithm used in pathfinding and graph traversal, the process of plotting short
   --  paths among vertices (points), passing through a given set of edges (segments). It enjoys widespread use
   --  due to its performance and accuracy. Godot's A* implementation uses points in 3D space and Euclidean
   --  distances by default.
   --  You must add points manually with Add_Point and create segments manually with Connect_Points. Once done,
   --  you can test if there is a path between two points with the Are_Points_Connected function, get a path
   --  containing indices by Get_Id_Path, or one containing actual coordinates with Get_Point_Path.
   --  It is also possible to use non-Euclidean distances. To do so, create a script that extends AStar3D and
   --  override the methods Compute_Cost and Estimate_Cost. Both should take two point IDs and return the
   --  distance between the corresponding points.
   --  Example: Use Manhattan distance instead of Euclidean distance:
   --
   --    class_name MyAStar3D
   --    extends AStar3D
   --
   --    func _compute_cost(u, v):
   --        var u_pos = get_point_position(u)
   --        var v_pos = get_point_position(v)
   --        return abs(u_pos.x - v_pos.x) + abs(u_pos.y - v_pos.y) + abs(u_pos.z - v_pos.z)
   --
   --    func _estimate_cost(u, v):
   --        var u_pos = get_point_position(u)
   --        var v_pos = get_point_position(v)
   --        return abs(u_pos.x - v_pos.x) + abs(u_pos.y - v_pos.y) + abs(u_pos.z - v_pos.z)
   --
   --  Estimate_Cost should return a lower bound of the distance, i.e. _estimate_cost(u, v) <= _compute_cost(u,
   --  v). This serves as a hint to the algorithm because the custom Compute_Cost might be computation-heavy. If
   --  this is not the case, make Estimate_Cost return the same value as Compute_Cost to provide the algorithm
   --  with the most accurate information.
   --  If the default Estimate_Cost and Compute_Cost methods are used, or if the supplied Estimate_Cost method
   --  returns a lower bound of the cost, then the paths returned by A* will be the lowest-cost paths. Here, the
   --  cost of a path equals the sum of the Compute_Cost results of all segments in the path multiplied by the
   --  weight_scales of the endpoints of the respective segments. If the default methods are used and the
   --  weight_scales of all points are set to 1.0, then this equals the sum of Euclidean distances of all
   --  segments in the path.
   type AStar3D is new Godot.RefCounted.RefCounted with null record;

   --  A new AStar3D, like AStar3D.new () in GDScript.
   function Create return AStar3D'Class;

   --  Returns the next available point ID with no point associated to it.
   function Get_Available_Point_Id (Self : Godot.AStar3D.AStar3D) return Long_Long_Integer;

   --  Adds a new point at the given position with the given identifier. The Id must be 0 or larger, and the
   --  Weight_Scale must be 0.0 or greater.
   --  The Weight_Scale is multiplied by the result of Compute_Cost when determining the overall cost of
   --  traveling across a segment from a neighboring point to this point. Thus, all else being equal, the
   --  algorithm prefers points with lower Weight_Scales to form a path.
   --
   --    var astar = AStar3D.new()
   --    astar.add_point(1, Vector3(1, 0, 0), 4) # Adds the point (1, 0, 0) with weight_scale 4 and id 1
   --
   --  If there already exists a point for the given Id, its position and weight scale are updated to the given
   --  values.
   procedure Add_Point
     (Self         : Godot.AStar3D.AStar3D;
      Id           : Long_Long_Integer;
      Position     : Godot.Vector3;
      Weight_Scale : Float := 1.0);

   --  Returns the position of the point associated with the given Id.
   function Get_Point_Position (Self : Godot.AStar3D.AStar3D; Id : Long_Long_Integer) return Godot.Vector3;

   --  Sets the Position for the point with the given Id.
   procedure Set_Point_Position
     (Self     : Godot.AStar3D.AStar3D;
      Id       : Long_Long_Integer;
      Position : Godot.Vector3);

   --  Returns the weight scale of the point associated with the given Id.
   function Get_Point_Weight_Scale (Self : Godot.AStar3D.AStar3D; Id : Long_Long_Integer) return Float;

   --  Sets the Weight_Scale for the point with the given Id. The Weight_Scale is multiplied by the result of
   --  Compute_Cost when determining the overall cost of traveling across a segment from a neighboring point to
   --  this point.
   procedure Set_Point_Weight_Scale
     (Self         : Godot.AStar3D.AStar3D;
      Id           : Long_Long_Integer;
      Weight_Scale : Float);

   --  Removes the point associated with the given Id from the points pool.
   procedure Remove_Point (Self : Godot.AStar3D.AStar3D; Id : Long_Long_Integer);

   --  Returns whether a point associated with the given Id exists.
   function Has_Point (Self : Godot.AStar3D.AStar3D; Id : Long_Long_Integer) return Boolean;

   --  Returns an array with the IDs of the points that form the connection with the given point.
   --
   --    var astar = AStar3D.new()
   --    astar.add_point(1, Vector3(0, 0, 0))
   --    astar.add_point(2, Vector3(0, 1, 0))
   --    astar.add_point(3, Vector3(1, 1, 0))
   --    astar.add_point(4, Vector3(2, 0, 0))
   --
   --    astar.connect_points(1, 2, true)
   --    astar.connect_points(1, 3, true)
   --
   --    var neighbors = astar.get_point_connections(1) # Returns [2, 3]
   function Get_Point_Connections
     (Self : Godot.AStar3D.AStar3D;
      Id   : Long_Long_Integer) return Godot.PackedInt64Array;

   --  Returns an array of all point IDs.
   function Get_Point_Ids (Self : Godot.AStar3D.AStar3D) return Godot.PackedInt64Array;

   --  Disables or enables the specified point for pathfinding. Useful for making a temporary obstacle.
   procedure Set_Point_Disabled
     (Self     : Godot.AStar3D.AStar3D;
      Id       : Long_Long_Integer;
      Disabled : Boolean := True);

   --  Returns whether a point is disabled or not for pathfinding. By default, all points are enabled.
   function Is_Point_Disabled (Self : Godot.AStar3D.AStar3D; Id : Long_Long_Integer) return Boolean;

   --  If true enables the filtering of neighbors via Filter_Neighbor.
   procedure Set_Neighbor_Filter_Enabled (Self : Godot.AStar3D.AStar3D; Enabled : Boolean);

   --  If true enables the filtering of neighbors via Filter_Neighbor.
   function Is_Neighbor_Filter_Enabled (Self : Godot.AStar3D.AStar3D) return Boolean;

   --  Creates a segment between the given points. If Bidirectional is false, only movement from Id to To_Id is
   --  allowed, not the reverse direction.
   --
   --    var astar = AStar3D.new()
   --    astar.add_point(1, Vector3(1, 1, 0))
   --    astar.add_point(2, Vector3(0, 5, 0))
   --    astar.connect_points(1, 2, false)
   procedure Connect_Points
     (Self          : Godot.AStar3D.AStar3D;
      Id            : Long_Long_Integer;
      To_Id         : Long_Long_Integer;
      Bidirectional : Boolean := True);

   --  Deletes the segment between the given points. If Bidirectional is false, only movement from Id to To_Id is
   --  prevented, and a unidirectional segment possibly remains.
   procedure Disconnect_Points
     (Self          : Godot.AStar3D.AStar3D;
      Id            : Long_Long_Integer;
      To_Id         : Long_Long_Integer;
      Bidirectional : Boolean := True);

   --  Returns whether the two given points are directly connected by a segment. If Bidirectional is false,
   --  returns whether movement from Id to To_Id is possible through this segment.
   function Are_Points_Connected
     (Self          : Godot.AStar3D.AStar3D;
      Id            : Long_Long_Integer;
      To_Id         : Long_Long_Integer;
      Bidirectional : Boolean := True) return Boolean;

   --  Returns the number of points currently in the points pool.
   function Get_Point_Count (Self : Godot.AStar3D.AStar3D) return Long_Long_Integer;

   --  Returns the capacity of the structure backing the points, useful in conjunction with Reserve_Space.
   function Get_Point_Capacity (Self : Godot.AStar3D.AStar3D) return Long_Long_Integer;

   --  Reserves space internally for Num_Nodes points. Useful if you're adding a known large number of points at
   --  once, such as points on a grid.
   procedure Reserve_Space (Self : Godot.AStar3D.AStar3D; Num_Nodes : Long_Long_Integer);

   --  Clears all the points and segments.
   procedure Clear (Self : Godot.AStar3D.AStar3D);

   --  Returns the ID of the closest point to To_Position, optionally taking disabled points into account.
   --  Returns -1 if there are no points in the points pool.
   --  Note: If several points are the closest to To_Position, the one with the smallest ID will be returned,
   --  ensuring a deterministic result.
   function Get_Closest_Point
     (Self             : Godot.AStar3D.AStar3D;
      To_Position      : Godot.Vector3;
      Include_Disabled : Boolean := False) return Long_Long_Integer;

   --  Returns the closest position to To_Position that resides inside a segment between two connected points.
   --
   --    var astar = AStar3D.new()
   --    astar.add_point(1, Vector3(0, 0, 0))
   --    astar.add_point(2, Vector3(0, 5, 0))
   --    astar.connect_points(1, 2)
   --    var res = astar.get_closest_position_in_segment(Vector3(3, 3, 0)) # Returns (0, 3, 0)
   --
   --  The result is in the segment that goes from y = 0 to y = 5. It's the closest position in the segment to
   --  the given point.
   function Get_Closest_Position_In_Segment
     (Self        : Godot.AStar3D.AStar3D;
      To_Position : Godot.Vector3) return Godot.Vector3;

   --  Returns an array with the points that are in the path found by AStar3D between the given points. The array
   --  is ordered from the starting point to the ending point of the path.
   --  If From_Id point is disabled, returns an empty array (even if from_id == to_id).
   --  If From_Id point is not disabled, there is no valid path to the target, and Allow_Partial_Path is true,
   --  returns a path to the point closest to the target that can be reached.
   --  Note: This method is not thread-safe; it can only be used from a single Thread at a given time. Consider
   --  using Mutex to ensure exclusive access to one thread to avoid race conditions.
   --  Additionally, when Allow_Partial_Path is true and To_Id is disabled the search may take an unusually long
   --  time to finish.
   function Get_Point_Path
     (Self               : Godot.AStar3D.AStar3D;
      From_Id            : Long_Long_Integer;
      To_Id              : Long_Long_Integer;
      Allow_Partial_Path : Boolean := False) return Godot.PackedVector3Array;

   --  Returns an array with the IDs of the points that form the path found by AStar3D between the given points.
   --  The array is ordered from the starting point to the ending point of the path.
   --  If From_Id point is disabled, returns an empty array (even if from_id == to_id).
   --  If From_Id point is not disabled, there is no valid path to the target, and Allow_Partial_Path is true,
   --  returns a path to the point closest to the target that can be reached.
   --  Note: When Allow_Partial_Path is true and To_Id is disabled the search may take an unusually long time to
   --  finish.
   --
   --    var astar = AStar3D.new()
   --    astar.add_point(1, Vector3(0, 0, 0))
   --    astar.add_point(2, Vector3(0, 1, 0), 1) # Default weight is 1
   --    astar.add_point(3, Vector3(1, 1, 0))
   --    astar.add_point(4, Vector3(2, 0, 0))
   --
   --    astar.connect_points(1, 2, false)
   --    astar.connect_points(2, 3, false)
   --    astar.connect_points(4, 3, false)
   --    astar.connect_points(1, 4, false)
   --
   --    var res = astar.get_id_path(1, 3) # Returns [1, 2, 3]
   --
   --  If you change the 2nd point's weight to 3, then the result will be [1, 4, 3] instead, because now even
   --  though the distance is longer, it's "easier" to get through point 4 than through point 2.
   function Get_Id_Path
     (Self               : Godot.AStar3D.AStar3D;
      From_Id            : Long_Long_Integer;
      To_Id              : Long_Long_Integer;
      Allow_Partial_Path : Boolean := False) return Godot.PackedInt64Array;

   --  Make Extended, an Ada type derived from AStar3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AStar3D.AStar3D with private;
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
      --  Called when neighboring point enters processing and if neighbor_filter_enabled is true. If true is
      --  returned the point will not be processed.
      --  Note that this function is hidden in the default AStar3D class.
      Filter_Neighbor :
        access function
          (Self        : in out Extended;
           From_Id     : Long_Long_Integer;
           Neighbor_Id : Long_Long_Integer)
          return Boolean := null;
      --  Called when estimating the cost between a point and the path's ending point.
      --  Note that this function is hidden in the default AStar3D class.
      Estimate_Cost :
        access function
          (Self    : in out Extended;
           From_Id : Long_Long_Integer;
           End_Id  : Long_Long_Integer)
          return Float := null;
      --  Called when computing the cost between two connected points.
      --  Note that this function is hidden in the default AStar3D class.
      Compute_Cost :
        access function
          (Self    : in out Extended;
           From_Id : Long_Long_Integer;
           To_Id   : Long_Long_Integer)
          return Float := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "AStar3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AStar3D;
