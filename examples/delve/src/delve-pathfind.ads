with Delve.Geometry; use Delve.Geometry;

--  A* paths and Dijkstra distance maps, the "Dijkstra maps" Brogue's monsters and auto-explore follow downhill.
package Delve.Pathfind is

   --  Far beyond any real distance, yet adding a step to it cannot overflow.
   UNREACHABLE : constant := 2 ** 30;

   type Dist_Map is array (Natural range <>, Natural range <>) of Integer;

   --  Cost is the cost of stepping From one cell To an adjacent one, at least 1, or negative where the step is
   --  impossible.

   --  A cheapest path from Start to Goal on a Width by Height grid, without Start, with Goal; empty if there is none.
   function A_Star (Width, Height : Positive; Start, Goal : Point;
      Cost : not null access function (From, To : Point) return Integer) return Point_Vector;

   --  For every cell of Map, the cost of the cheapest route to the nearest of Goals, or UNREACHABLE.
   procedure Dijkstra (Map : out Dist_Map; Goals : Point_Vector;
      Cost : not null access function (From, To : Point) return Integer);

   --  Lower each cell of Map to the cheapest value reachable through its neighbours; cells keep their values
   --  otherwise, so a map can be seeded with anything, as Flee_Map does.
   procedure Rescan (Map : in out Dist_Map;
      Cost : not null access function (From, To : Point) return Integer);

   --  A map for running away from what Chase measures distance to. Negated distances alone lead into dead ends;
   --  scaling by a little more than one and rescanning lets a route past the threat win when it leads somewhere much
   --  farther ("The Incredible Power of Dijkstra Maps", RogueBasin).
   procedure Flee_Map (Chase : Dist_Map; Flee : out Dist_Map;
      Cost : not null access function (From, To : Point) return Integer)
     with Pre => Flee'First (1) = Chase'First (1) and then Flee'Last (1) = Chase'Last (1)
                 and then Flee'First (2) = Chase'First (2) and then Flee'Last (2) = Chase'Last (2);

   --  The neighbour of P lowest on Map that Allowed accepts, if it is lower than P itself.
   function Downhill
     (Map     : Dist_Map;
      P       : Point;
      Allowed : not null access function (To : Point) return Boolean;
      Next    : out Point) return Boolean;

end Delve.Pathfind;
