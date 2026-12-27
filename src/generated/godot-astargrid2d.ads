--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.AStarGrid2D is

   --  An implementation of A* for finding the shortest path between two points on a partial 2D grid.
   --
   --  AStarGrid2D is a variant of AStar2D that is specialized for partial 2D grids. It is simpler to use because
   --  it doesn't require you to manually create points and connect them together. This class also supports
   --  multiple types of heuristics, modes for diagonal movement, and a jumping mode to speed up calculations.
   --  To use AStarGrid2D, you only need to set the region of the grid, optionally set the cell_size, and then
   --  call the Update method:
   --
   --    var astar_grid = AStarGrid2D.new()
   --    astar_grid.region = Rect2i(0, 0, 32, 32)
   --    astar_grid.cell_size = Vector2(16, 16)
   --    astar_grid.update()
   --    print(astar_grid.get_id_path(Vector2i(0, 0), Vector2i(3, 4))) # Prints [(0, 0), (1, 1), (2, 2), (3, 3), (3, 4)]
   --    print(astar_grid.get_point_path(Vector2i(0, 0), Vector2i(3, 4))) # Prints [(0, 0), (16, 16), (32, 32), (48, 48)
   --  , (48, 64)]
   --
   --  To remove a point from the pathfinding grid, it must be set as "solid" with Set_Point_Solid.
   type AStarGrid2D is new Godot.RefCounted.RefCounted with null record;

   type Heuristic is
      --  The Euclidean heuristic (https://en.wikipedia.org/wiki/Euclidean_distance) to be used for the
      --  pathfinding using the following formula:
      --
      --    dx = abs(to_id.x - from_id.x)
      --    dy = abs(to_id.y - from_id.y)
      --    result = sqrt(dx * dx + dy * dy)
      --
      --  Note: This is also the internal heuristic used in AStar3D and AStar2D by default (with the inclusion
      --  of possible z-axis coordinate).
     (HEURISTIC_EUCLIDEAN,
      --  The Manhattan heuristic (https://en.wikipedia.org/wiki/Taxicab_geometry) to be used for the
      --  pathfinding using the following formula:
      --
      --    dx = abs(to_id.x - from_id.x)
      --    dy = abs(to_id.y - from_id.y)
      --    result = dx + dy
      --
      --  Note: This heuristic is intended to be used with 4-side orthogonal movements, provided by setting
      --  the diagonal_mode to DIAGONAL_MODE_NEVER.
      HEURISTIC_MANHATTAN,
      --  The Octile heuristic to be used for the pathfinding using the following formula:
      --
      --    dx = abs(to_id.x - from_id.x)
      --    dy = abs(to_id.y - from_id.y)
      --    f = sqrt(2) - 1
      --    result = (dx < dy) ? f * dx + dy : f * dy + dx;
      HEURISTIC_OCTILE,
      --  The Chebyshev heuristic (https://en.wikipedia.org/wiki/Chebyshev_distance) to be used for the
      --  pathfinding using the following formula:
      --
      --    dx = abs(to_id.x - from_id.x)
      --    dy = abs(to_id.y - from_id.y)
      --    result = max(dx, dy)
      HEURISTIC_CHEBYSHEV,
      --  Represents the size of the Heuristic enum.
      HEURISTIC_MAX);
   for Heuristic use
     (HEURISTIC_EUCLIDEAN => 0,
      HEURISTIC_MANHATTAN => 1,
      HEURISTIC_OCTILE => 2,
      HEURISTIC_CHEBYSHEV => 3,
      HEURISTIC_MAX => 4);
   for Heuristic'Size use 64;

   type DiagonalMode is
      --  The pathfinding algorithm will ignore solid neighbors around the target cell and allow passing using
      --  diagonals.
     (DIAGONAL_MODE_ALWAYS,
      --  The pathfinding algorithm will ignore all diagonals and the way will be always orthogonal.
      DIAGONAL_MODE_NEVER,
      --  The pathfinding algorithm will avoid using diagonals if at least two obstacles have been placed
      --  around the neighboring cells of the specific path segment.
      DIAGONAL_MODE_AT_LEAST_ONE_WALKABLE,
      --  The pathfinding algorithm will avoid using diagonals if any obstacle has been placed around the
      --  neighboring cells of the specific path segment.
      DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES,
      --  Represents the size of the DiagonalMode enum.
      DIAGONAL_MODE_MAX);
   for DiagonalMode use
     (DIAGONAL_MODE_ALWAYS => 0,
      DIAGONAL_MODE_NEVER => 1,
      DIAGONAL_MODE_AT_LEAST_ONE_WALKABLE => 2,
      DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES => 3,
      DIAGONAL_MODE_MAX => 4);
   for DiagonalMode'Size use 64;

   type CellShape is
      --  Rectangular cell shape.
     (CELL_SHAPE_SQUARE,
      --  Diamond cell shape (for isometric look). Cell coordinates layout where the horizontal axis goes
      --  up-right, and the vertical one goes down-right.
      CELL_SHAPE_ISOMETRIC_RIGHT,
      --  Diamond cell shape (for isometric look). Cell coordinates layout where the horizontal axis goes
      --  down-right, and the vertical one goes down-left.
      CELL_SHAPE_ISOMETRIC_DOWN,
      --  Represents the size of the CellShape enum.
      CELL_SHAPE_MAX);
   for CellShape use
     (CELL_SHAPE_SQUARE => 0,
      CELL_SHAPE_ISOMETRIC_RIGHT => 1,
      CELL_SHAPE_ISOMETRIC_DOWN => 2,
      CELL_SHAPE_MAX => 3);
   for CellShape'Size use 64;

   --  A new AStarGrid2D, like AStarGrid2D.new () in GDScript.
   function Create return AStarGrid2D'Class;

   --  The region of grid cells available for pathfinding. If changed, Update needs to be called before finding
   --  the next path.
   procedure Set_Region (Self : Godot.AStarGrid2D.AStarGrid2D; Region : Godot.Rect2i);

   --  The region of grid cells available for pathfinding. If changed, Update needs to be called before finding
   --  the next path.
   function Get_Region (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Rect2i;

   --  The size of the grid (number of cells of size cell_size on each axis). If changed, Update needs to be
   --  called before finding the next path.
   procedure Set_Size (Self : Godot.AStarGrid2D.AStarGrid2D; Size : Godot.Vector2i);

   --  The size of the grid (number of cells of size cell_size on each axis). If changed, Update needs to be
   --  called before finding the next path.
   function Get_Size (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Vector2i;

   --  The offset of the grid which will be applied to calculate the resulting point position returned by
   --  Get_Point_Path. If changed, Update needs to be called before finding the next path.
   procedure Set_Offset (Self : Godot.AStarGrid2D.AStarGrid2D; Offset : Godot.Vector2);

   --  The offset of the grid which will be applied to calculate the resulting point position returned by
   --  Get_Point_Path. If changed, Update needs to be called before finding the next path.
   function Get_Offset (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Vector2;

   --  The size of the point cell which will be applied to calculate the resulting point position returned by
   --  Get_Point_Path. If changed, Update needs to be called before finding the next path.
   procedure Set_Cell_Size (Self : Godot.AStarGrid2D.AStarGrid2D; Cell_Size : Godot.Vector2);

   --  The size of the point cell which will be applied to calculate the resulting point position returned by
   --  Get_Point_Path. If changed, Update needs to be called before finding the next path.
   function Get_Cell_Size (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Vector2;

   --  The cell shape. Affects how the positions are placed in the grid. If changed, Update needs to be called
   --  before finding the next path.
   procedure Set_Cell_Shape (Self : Godot.AStarGrid2D.AStarGrid2D; Cell_Shape : Godot.AStarGrid2D.CellShape);

   --  The cell shape. Affects how the positions are placed in the grid. If changed, Update needs to be called
   --  before finding the next path.
   function Get_Cell_Shape (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.CellShape;

   --  Returns true if the X and Y is a valid grid coordinate (id), i.e. if it is inside region. Equivalent to
   --  region.has_point(Vector2i(x, y)).
   function Is_In_Bounds
     (Self : Godot.AStarGrid2D.AStarGrid2D;
      X    : Integer;
      Y    : Integer) return Boolean;

   --  Returns true if the Id vector is a valid grid coordinate, i.e. if it is inside region. Equivalent to
   --  region.has_point(id).
   function Is_In_Boundsv (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Boolean;

   --  Indicates that the grid parameters were changed and Update needs to be called.
   function Is_Dirty (Self : Godot.AStarGrid2D.AStarGrid2D) return Boolean;

   --  Updates the internal state of the grid according to the parameters to prepare it to search the path. Needs
   --  to be called if parameters like region, cell_size or offset are changed. Is_Dirty will return true if this
   --  is the case and this needs to be called.
   --  Note: All point data (solidity and weight scale) will be cleared.
   procedure Update (Self : Godot.AStarGrid2D.AStarGrid2D);

   --  Enables or disables jumping to skip up the intermediate points and speeds up the searching algorithm.
   --  Note: Currently, toggling it on disables the consideration of weight scaling in pathfinding.
   procedure Set_Jumping_Enabled (Self : Godot.AStarGrid2D.AStarGrid2D; Enabled : Boolean);

   --  Enables or disables jumping to skip up the intermediate points and speeds up the searching algorithm.
   --  Note: Currently, toggling it on disables the consideration of weight scaling in pathfinding.
   function Is_Jumping_Enabled (Self : Godot.AStarGrid2D.AStarGrid2D) return Boolean;

   --  A specific DiagonalMode mode which will force the path to avoid or accept the specified diagonals.
   procedure Set_Diagonal_Mode (Self : Godot.AStarGrid2D.AStarGrid2D; Mode : Godot.AStarGrid2D.DiagonalMode);

   --  A specific DiagonalMode mode which will force the path to avoid or accept the specified diagonals.
   function Get_Diagonal_Mode (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.DiagonalMode;

   --  The default Heuristic which will be used to calculate the cost between two points if Compute_Cost was not
   --  overridden.
   procedure Set_Default_Compute_Heuristic
     (Self            : Godot.AStarGrid2D.AStarGrid2D;
      Heuristic_Value : Godot.AStarGrid2D.Heuristic);

   --  The default Heuristic which will be used to calculate the cost between two points if Compute_Cost was not
   --  overridden.
   function Get_Default_Compute_Heuristic (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.Heuristic;

   --  The default Heuristic which will be used to calculate the cost between the point and the end point if
   --  Estimate_Cost was not overridden.
   procedure Set_Default_Estimate_Heuristic
     (Self            : Godot.AStarGrid2D.AStarGrid2D;
      Heuristic_Value : Godot.AStarGrid2D.Heuristic);

   --  The default Heuristic which will be used to calculate the cost between the point and the end point if
   --  Estimate_Cost was not overridden.
   function Get_Default_Estimate_Heuristic (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.Heuristic;

   --  Disables or enables the specified point for pathfinding. Useful for making an obstacle. By default, all
   --  points are enabled.
   --  Note: Calling Update is not needed after the call of this function.
   procedure Set_Point_Solid
     (Self  : Godot.AStarGrid2D.AStarGrid2D;
      Id    : Godot.Vector2i;
      Solid : Boolean := True);

   --  Returns true if a point is disabled for pathfinding. By default, all points are enabled.
   function Is_Point_Solid (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Boolean;

   --  Sets the Weight_Scale for the point with the given Id. The Weight_Scale is multiplied by the result of
   --  Compute_Cost when determining the overall cost of traveling across a segment from a neighboring point to
   --  this point.
   --  Note: Calling Update is not needed after the call of this function.
   procedure Set_Point_Weight_Scale
     (Self         : Godot.AStarGrid2D.AStarGrid2D;
      Id           : Godot.Vector2i;
      Weight_Scale : Float);

   --  Returns the weight scale of the point associated with the given Id.
   function Get_Point_Weight_Scale (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Float;

   --  Fills the given Region on the grid with the specified value for the solid flag.
   --  Note: Calling Update is not needed after the call of this function.
   procedure Fill_Solid_Region
     (Self   : Godot.AStarGrid2D.AStarGrid2D;
      Region : Godot.Rect2i;
      Solid  : Boolean := True);

   --  Fills the given Region on the grid with the specified value for the weight scale.
   --  Note: Calling Update is not needed after the call of this function.
   procedure Fill_Weight_Scale_Region
     (Self         : Godot.AStarGrid2D.AStarGrid2D;
      Region       : Godot.Rect2i;
      Weight_Scale : Float);

   --  Clears the grid and sets the region to Rect2i(0, 0, 0, 0).
   procedure Clear (Self : Godot.AStarGrid2D.AStarGrid2D);

   --  Returns the position of the point associated with the given Id.
   function Get_Point_Position (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Godot.Vector2;

   --  Returns an array of dictionaries with point data (id: Vector2i, position: Vector2, solid: bool,
   --  weight_scale: float) within a Region.
   --  Godot types: the result is Array[Dictionary].
   function Get_Point_Data_In_Region
     (Self   : Godot.AStarGrid2D.AStarGrid2D;
      Region : Godot.Rect2i) return Godot.GArray;

   --  Returns an array with the points that are in the path found by AStarGrid2D between the given points. The
   --  array is ordered from the starting point to the ending point of the path.
   --  If From_Id point is disabled, returns an empty array (even if from_id == to_id).
   --  If From_Id point is not disabled, there is no valid path to the target, and Allow_Partial_Path is true,
   --  returns a path to the point closest to the target that can be reached.
   --  Note: This method is not thread-safe; it can only be used from a single Thread at a given time. Consider
   --  using Mutex to ensure exclusive access to one thread to avoid race conditions.
   --  Additionally, when Allow_Partial_Path is true and To_Id is solid the search may take an unusually long
   --  time to finish.
   function Get_Point_Path
     (Self               : Godot.AStarGrid2D.AStarGrid2D;
      From_Id            : Godot.Vector2i;
      To_Id              : Godot.Vector2i;
      Allow_Partial_Path : Boolean := False) return Godot.PackedVector2Array;

   --  Returns an array with the IDs of the points that form the path found by AStar2D between the given points.
   --  The array is ordered from the starting point to the ending point of the path.
   --  If From_Id point is disabled, returns an empty array (even if from_id == to_id).
   --  If From_Id point is not disabled, there is no valid path to the target, and Allow_Partial_Path is true,
   --  returns a path to the point closest to the target that can be reached.
   --  Note: When Allow_Partial_Path is true and To_Id is solid the search may take an unusually long time to
   --  finish.
   --  Godot types: the result is Array[Vector2i].
   function Get_Id_Path
     (Self               : Godot.AStarGrid2D.AStarGrid2D;
      From_Id            : Godot.Vector2i;
      To_Id              : Godot.Vector2i;
      Allow_Partial_Path : Boolean := False) return Godot.GArray;

   --  Make Extended, an Ada type derived from AStarGrid2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AStarGrid2D.AStarGrid2D with private;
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
      --  Called when estimating the cost between a point and the path's ending point.
      --  Note that this function is hidden in the default AStarGrid2D class.
      Estimate_Cost :
        access function
          (Self    : in out Extended;
           From_Id : Godot.Vector2i;
           End_Id  : Godot.Vector2i)
          return Float := null;
      --  Called when computing the cost between two connected points.
      --  Note that this function is hidden in the default AStarGrid2D class.
      Compute_Cost :
        access function
          (Self    : in out Extended;
           From_Id : Godot.Vector2i;
           To_Id   : Godot.Vector2i)
          return Float := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "AStarGrid2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AStarGrid2D;
