with Delve.Heaps;

package body Delve.Pathfind is

   type Node is record
      P        : Point;
      Priority : Integer;  --  Estimated total cost through P (A*), or the cost so far (Dijkstra).
      Cost     : Integer;  --  The cost so far, breaking A*'s ties towards nodes nearer the goal.
   end record;

   function A_Star_Less (L, R : Node) return Boolean is
     (L.Priority < R.Priority or else (L.Priority = R.Priority and then L.Cost > R.Cost));
   function Dijkstra_Less (L, R : Node) return Boolean is (L.Priority < R.Priority);

   package A_Star_Heaps is new Delve.Heaps (Node, A_Star_Less);
   package Dijkstra_Heaps is new Delve.Heaps (Node, Dijkstra_Less);

   function In_Map (Map : Dist_Map; P : Point) return Boolean is
     (P.X in Map'Range (1) and then P.Y in Map'Range (2));

   function A_Star (Width, Height : Positive; Start, Goal : Point;
      Cost : not null access function (From, To : Point) return Integer) return Point_Vector is
      type Point_Map is array (0 .. Width - 1, 0 .. Height - 1) of Point;
      Best   : Dist_Map (0 .. Width - 1, 0 .. Height - 1) := [others => [others => UNREACHABLE]];
      From   : Point_Map;
      Open   : A_Star_Heaps.Heap;
      N      : Node;
      Path   : Point_Vector;
      Back   : Point;
   begin
      Best (Start.X, Start.Y) := 0;
      Open.Push ((Start, Chebyshev (Start, Goal), 0));
      while not Open.Is_Empty loop
         N := Open.Pop;
         if N.P = Goal then
            Back := Goal;
            while Back /= Start loop
               Path.Prepend (Back);
               Back := From (Back.X, Back.Y);
            end loop;
            return Path;
         end if;
         if N.Cost <= Best (N.P.X, N.P.Y) then  --  Otherwise stale: a cheaper way here was found since.
            for D of DIRS_8 loop
               declare
                  Next : constant Point := N.P + D;
                  Step : Integer;
                  C    : Integer;
               begin
                  if In_Map (Best, Next) then
                     Step := Cost (N.P, Next);
                     if Step >= 0 then
                        C := N.Cost + Step;
                        if C < Best (Next.X, Next.Y) then
                           Best (Next.X, Next.Y) := C;
                           From (Next.X, Next.Y) := N.P;
                           Open.Push ((Next, C + Chebyshev (Next, Goal), C));
                        end if;
                     end if;
                  end if;
               end;
            end loop;
         end if;
      end loop;
      return Path;
   end A_Star;

   procedure Dijkstra (Map : out Dist_Map; Goals : Point_Vector;
      Cost : not null access function (From, To : Point) return Integer) is
   begin
      Map := [others => [others => UNREACHABLE]];
      for G_Index in 1 .. Goals.Last_Index loop
         declare
            G : constant Point := Goals.Element (G_Index);
         begin
            if In_Map (Map, G) then
               Map (G.X, G.Y) := 0;
            end if;
         end;
      end loop;
      Rescan (Map, Cost);
   end Dijkstra;

   procedure Rescan (Map : in out Dist_Map;
      Cost : not null access function (From, To : Point) return Integer) is
      Open : Dijkstra_Heaps.Heap;
      N    : Node;
   begin
      for X in Map'Range (1) loop
         for Y in Map'Range (2) loop
            if Map (X, Y) < UNREACHABLE then
               Open.Push (((X, Y), Map (X, Y), 0));
            end if;
         end loop;
      end loop;
      while not Open.Is_Empty loop
         N := Open.Pop;
         if N.Priority <= Map (N.P.X, N.P.Y) then
            for D of DIRS_8 loop
               declare
                  Prev : constant Point := N.P + D;  --  A cell that could step onto N.P.
                  Step : Integer;
               begin
                  if In_Map (Map, Prev) then
                     Step := Cost (Prev, N.P);
                     if Step >= 0 and then N.Priority + Step < Map (Prev.X, Prev.Y) then
                        Map (Prev.X, Prev.Y) := N.Priority + Step;
                        Open.Push ((Prev, N.Priority + Step, 0));
                     end if;
                  end if;
               end;
            end loop;
         end if;
      end loop;
   end Rescan;

   procedure Flee_Map (Chase : Dist_Map; Flee : out Dist_Map;
      Cost : not null access function (From, To : Point) return Integer) is
   begin
      for X in Chase'Range (1) loop
         for Y in Chase'Range (2) loop
            Flee (X, Y) := (if Chase (X, Y) < UNREACHABLE then -Chase (X, Y) * 6 / 5 else Chase (X, Y));
         end loop;
      end loop;
      Rescan (Flee, Cost);
   end Flee_Map;

   function Downhill
     (Map     : Dist_Map;
      P       : Point;
      Allowed : not null access function (To : Point) return Boolean;
      Next    : out Point) return Boolean
   is
      Best_Value : Integer := Map (P.X, P.Y);
   begin
      Next := P;
      for D of DIRS_8 loop
         declare
            Q : constant Point := P + D;
         begin
            if In_Map (Map, Q) and then Map (Q.X, Q.Y) < Best_Value and then Allowed (Q) then
               Next := Q;
               Best_Value := Map (Q.X, Q.Y);
            end if;
         end;
      end loop;
      return Next /= P;
   end Downhill;

end Delve.Pathfind;
