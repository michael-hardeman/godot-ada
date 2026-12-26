--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.AStarGrid2D is

   type AStarGrid2D is new Godot.RefCounted.RefCounted with null record;

   type Heuristic is
     (HEURISTIC_EUCLIDEAN,
      HEURISTIC_MANHATTAN,
      HEURISTIC_OCTILE,
      HEURISTIC_CHEBYSHEV,
      HEURISTIC_MAX);
   for Heuristic use
     (HEURISTIC_EUCLIDEAN => 0,
      HEURISTIC_MANHATTAN => 1,
      HEURISTIC_OCTILE => 2,
      HEURISTIC_CHEBYSHEV => 3,
      HEURISTIC_MAX => 4);
   for Heuristic'Size use 64;

   type DiagonalMode is
     (DIAGONAL_MODE_ALWAYS,
      DIAGONAL_MODE_NEVER,
      DIAGONAL_MODE_AT_LEAST_ONE_WALKABLE,
      DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES,
      DIAGONAL_MODE_MAX);
   for DiagonalMode use
     (DIAGONAL_MODE_ALWAYS => 0,
      DIAGONAL_MODE_NEVER => 1,
      DIAGONAL_MODE_AT_LEAST_ONE_WALKABLE => 2,
      DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES => 3,
      DIAGONAL_MODE_MAX => 4);
   for DiagonalMode'Size use 64;

   type CellShape is
     (CELL_SHAPE_SQUARE,
      CELL_SHAPE_ISOMETRIC_RIGHT,
      CELL_SHAPE_ISOMETRIC_DOWN,
      CELL_SHAPE_MAX);
   for CellShape use
     (CELL_SHAPE_SQUARE => 0,
      CELL_SHAPE_ISOMETRIC_RIGHT => 1,
      CELL_SHAPE_ISOMETRIC_DOWN => 2,
      CELL_SHAPE_MAX => 3);
   for CellShape'Size use 64;

   --  A new AStarGrid2D, like AStarGrid2D.new () in GDScript.
   function Create return AStarGrid2D'Class;

   procedure Set_Region (Self : Godot.AStarGrid2D.AStarGrid2D; Region : Godot.Rect2i);

   function Get_Region (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Rect2i;

   procedure Set_Size (Self : Godot.AStarGrid2D.AStarGrid2D; Size : Godot.Vector2i);

   function Get_Size (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Vector2i;

   procedure Set_Offset (Self : Godot.AStarGrid2D.AStarGrid2D; Offset : Godot.Vector2);

   function Get_Offset (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Vector2;

   procedure Set_Cell_Size (Self : Godot.AStarGrid2D.AStarGrid2D; Cell_Size : Godot.Vector2);

   function Get_Cell_Size (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Vector2;

   procedure Set_Cell_Shape (Self : Godot.AStarGrid2D.AStarGrid2D; Cell_Shape : Godot.AStarGrid2D.CellShape);

   function Get_Cell_Shape (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.CellShape;

   function Is_In_Bounds
     (Self : Godot.AStarGrid2D.AStarGrid2D;
      X    : Integer;
      Y    : Integer) return Boolean;

   function Is_In_Boundsv (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Boolean;

   function Is_Dirty (Self : Godot.AStarGrid2D.AStarGrid2D) return Boolean;

   procedure Update (Self : Godot.AStarGrid2D.AStarGrid2D);

   procedure Set_Jumping_Enabled (Self : Godot.AStarGrid2D.AStarGrid2D; Enabled : Boolean);

   function Is_Jumping_Enabled (Self : Godot.AStarGrid2D.AStarGrid2D) return Boolean;

   procedure Set_Diagonal_Mode (Self : Godot.AStarGrid2D.AStarGrid2D; Mode : Godot.AStarGrid2D.DiagonalMode);

   function Get_Diagonal_Mode (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.DiagonalMode;

   procedure Set_Default_Compute_Heuristic
     (Self            : Godot.AStarGrid2D.AStarGrid2D;
      Heuristic_Value : Godot.AStarGrid2D.Heuristic);

   function Get_Default_Compute_Heuristic (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.Heuristic;

   procedure Set_Default_Estimate_Heuristic
     (Self            : Godot.AStarGrid2D.AStarGrid2D;
      Heuristic_Value : Godot.AStarGrid2D.Heuristic);

   function Get_Default_Estimate_Heuristic (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.Heuristic;

   procedure Set_Point_Solid
     (Self  : Godot.AStarGrid2D.AStarGrid2D;
      Id    : Godot.Vector2i;
      Solid : Boolean := True);

   function Is_Point_Solid (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Boolean;

   procedure Set_Point_Weight_Scale
     (Self         : Godot.AStarGrid2D.AStarGrid2D;
      Id           : Godot.Vector2i;
      Weight_Scale : Float);

   function Get_Point_Weight_Scale (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Float;

   procedure Fill_Solid_Region
     (Self   : Godot.AStarGrid2D.AStarGrid2D;
      Region : Godot.Rect2i;
      Solid  : Boolean := True);

   procedure Fill_Weight_Scale_Region
     (Self         : Godot.AStarGrid2D.AStarGrid2D;
      Region       : Godot.Rect2i;
      Weight_Scale : Float);

   procedure Clear (Self : Godot.AStarGrid2D.AStarGrid2D);

   function Get_Point_Position (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Godot.Vector2;

   function Get_Point_Data_In_Region
     (Self   : Godot.AStarGrid2D.AStarGrid2D;
      Region : Godot.Rect2i) return Godot.GArray;

   function Get_Point_Path
     (Self               : Godot.AStarGrid2D.AStarGrid2D;
      From_Id            : Godot.Vector2i;
      To_Id              : Godot.Vector2i;
      Allow_Partial_Path : Boolean := False) return Godot.PackedVector2Array;

   function Get_Id_Path
     (Self               : Godot.AStarGrid2D.AStarGrid2D;
      From_Id            : Godot.Vector2i;
      To_Id              : Godot.Vector2i;
      Allow_Partial_Path : Boolean := False) return Godot.GArray;

   --  Make Extended, an Ada type derived from AStarGrid2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AStarGrid2D.AStarGrid2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Estimate_Cost :
        access function
          (Self    : in out Extended;
           From_Id : Godot.Vector2i;
           End_Id  : Godot.Vector2i)
          return Float := null;
      Compute_Cost :
        access function
          (Self    : in out Extended;
           From_Id : Godot.Vector2i;
           To_Id   : Godot.Vector2i)
          return Float := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AStarGrid2D;
