package body Delve.FOV is

   type Quadrant is (North, East, South, West);

   function Transform (Q : Quadrant; Origin : Point; Depth, Col : Integer) return Point is
     (case Q is
         when North => (Origin.X + Col, Origin.Y - Depth),
         when South => (Origin.X + Col, Origin.Y + Depth),
         when East  => (Origin.X + Depth, Origin.Y + Col),
         when West  => (Origin.X - Depth, Origin.Y + Col));

   --  Num / Den, kept exact; Den is positive.
   type Slope is record
      Num, Den : Integer;
   end record;

   --  Division rounding towards minus infinity: Ada's "/" rounds towards zero.
   function Floor_Div (A, B : Integer) return Integer is
     (if A mod B /= 0 and then (A < 0) /= (B < 0) then A / B - 1 else A / B);

   function Cell_Slope (Depth, Col : Integer) return Slope is ((2 * Col - 1, 2 * Depth));

   procedure Compute
     (Origin : Point;
      Radius : Natural;
      Opaque : not null access function (P : Point) return Boolean;
      See    : not null access procedure (P : Point))
   is
      Limit : constant Natural := Radius * Radius + Radius;  --  A rounder circle than Radius squared.

      procedure Scan (Q : Quadrant; Depth : Positive; First_Slope, Last_Slope : Slope) is
         Start     : Slope := First_Slope;
         Min_Col   : constant Integer := Floor_Div (2 * Depth * Start.Num + Start.Den, 2 * Start.Den);
         Max_Col   : constant Integer :=
           -Floor_Div (-(2 * Depth * Last_Slope.Num - Last_Slope.Den), 2 * Last_Slope.Den);
         Prev_Wall : Boolean := False;
         First     : Boolean := True;
      begin
         if Depth > Radius then
            return;
         end if;
         for Col in Min_Col .. Max_Col loop
            declare
               P         : constant Point := Transform (Q, Origin, Depth, Col);
               Wall      : constant Boolean := Opaque (P);
               Symmetric : constant Boolean :=
                 Col * Start.Den >= Depth * Start.Num and then Col * Last_Slope.Den <= Depth * Last_Slope.Num;
            begin
               if (Wall or else Symmetric) and then Depth * Depth + Col * Col <= Limit then
                  See (P);
               end if;
               if not First and then Prev_Wall and then not Wall then
                  Start := Cell_Slope (Depth, Col);  --  Leaving a wall: the visible part restarts here.
               end if;
               if not First and then not Prev_Wall and then Wall then
                  Scan (Q, Depth + 1, Start, Cell_Slope (Depth, Col));  --  Entering a wall: scan what was visible.
               end if;
               Prev_Wall := Wall;
               First := False;
            end;
         end loop;
         if not First and then not Prev_Wall then
            Scan (Q, Depth + 1, Start, Last_Slope);
         end if;
      end Scan;

   begin
      See (Origin);
      for Q in Quadrant loop
         Scan (Q, 1, (-1, 1), (1, 1));
      end loop;
   end Compute;

end Delve.FOV;
