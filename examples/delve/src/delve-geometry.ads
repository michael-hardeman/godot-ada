with Ada.Containers.Vectors;

--  Points, directions, rectangles and lines on the map grid.
package Delve.Geometry is

   type Point is record
      X, Y : Integer := 0;
   end record;

   function "+" (L, R : Point) return Point is ((L.X + R.X, L.Y + R.Y));
   function "-" (L, R : Point) return Point is ((L.X - R.X, L.Y - R.Y));
   function "*" (L : Point; K : Integer) return Point is ((L.X * K, L.Y * K));

   NORTH      : constant Point := (0, -1);
   NORTH_EAST : constant Point := (1, -1);
   EAST       : constant Point := (1, 0);
   SOUTH_EAST : constant Point := (1, 1);
   SOUTH      : constant Point := (0, 1);
   SOUTH_WEST : constant Point := (-1, 1);
   WEST       : constant Point := (-1, 0);
   NORTH_WEST : constant Point := (-1, -1);

   type Direction_List is array (Natural range <>) of Point;
   DIRS_4 : constant Direction_List := [NORTH, EAST, SOUTH, WEST];
   DIRS_8 : constant Direction_List := [NORTH, NORTH_EAST, EAST, SOUTH_EAST, SOUTH, SOUTH_WEST, WEST, NORTH_WEST];

   function Chebyshev (P, Q : Point) return Natural is (Integer'Max (abs (P.X - Q.X), abs (P.Y - Q.Y)));
   function Dist_Sq (P, Q : Point) return Natural is ((P.X - Q.X) ** 2 + (P.Y - Q.Y) ** 2);
   function Is_Diagonal (P : Point) return Boolean is (P.X /= 0 and then P.Y /= 0);
   function Sign (X : Integer) return Integer is (if X < 0 then -1 elsif X > 0 then 1 else 0);

   type Rect is record
      X, Y, W, H : Integer := 0;
   end record;

   function Contains (R : Rect; P : Point) return Boolean is
     (P.X >= R.X and then P.X < R.X + R.W and then P.Y >= R.Y and then P.Y < R.Y + R.H);
   function Center (R : Rect) return Point is ((R.X + R.W / 2, R.Y + R.H / 2));

   package Point_Vectors is new Ada.Containers.Vectors (Positive, Point);
   subtype Point_Vector is Point_Vectors.Vector;

   --  The cells from A to B by Bresenham's line, not including A but including B.
   function Line (A, B : Point) return Point_Vector;

   --  A grid of flags, indexed (X, Y), of any size.
   type Bool_Map is array (Natural range <>, Natural range <>) of Boolean;

   function In_Bounds (Map : Bool_Map; P : Point) return Boolean is
     (P.X in Map'Range (1) and then P.Y in Map'Range (2));

   --  The cells reachable from Start through cells Open accepts, moving in the four main directions, in breadth-first
   --  order; empty if Start itself is not open.
   function Flood_Fill
     (Width, Height : Positive;
      Start         : Point;
      Open          : not null access function (P : Point) return Boolean) return Point_Vector;

end Delve.Geometry;
