with Ada.Strings.Unbounded;
with Interfaces;
with Colony_Economy; use Colony_Economy;
private with Ada.Containers.Vectors;

--  A colony on a grid: the player builds; haulers carry goods between buildings, and belts carry them on their own.
--  Logs and ore become planks and iron, and those become tools to sell at a market. Pure Ada, deterministic: the same
--  seed and the same orders always give the same colony, which is what the save test relies on.
package Colony_World is

   WIDTH  : constant := 64;
   HEIGHT : constant := 40;

   TICKS_PER_SECOND : constant := 60;
   START_MONEY      : constant Coins := 1_000.00;

   type Point is record
      X, Y : Integer;
   end record;

   function In_Map (P : Point) return Boolean is (P.X in 0 .. WIDTH - 1 and then P.Y in 0 .. HEIGHT - 1);

   --  The middle of every map is open grass, with a wood to its west (x 21 .. 24, y 15 .. 25) and an ore vein to its
   --  east (x 40 .. 42, y 19 .. 21), so a colony can always start there.

   type Terrain is (Grass, Forest, Stump, Ore_Vein, Rock, Water);

   type Structure is
     (Nothing, Road, Belt, Lumber_Camp, Mine, Sawmill, Smelter, Workshop, Market, Stockpile, House);

   subtype Building_Kind is Structure range Lumber_Camp .. House;

   type Direction is (North, East, South, West);

   OFFSET : constant array (Direction) of Point := [(0, -1), (1, 0), (0, 1), (-1, 0)];

   COSTS : constant array (Structure) of Coins :=
     [Nothing => 0.00, Road => 1.00, Belt => 4.00, Lumber_Camp => 40.00, Mine => 60.00, Sawmill => 60.00,
      Smelter => 100.00, Workshop => 140.00, Market => 80.00, Stockpile => 25.00, House => 50.00];

   WORKERS_PER_HOUSE : constant := 2;
   WAGE              : constant Coins := 0.50;  --  per worker, every WAGE_TICKS
   WAGE_TICKS        : constant := 5 * TICKS_PER_SECOND;

   type World is limited private;
   type World_Access is access World;

   function New_World (Seed : Interfaces.Unsigned_32) return World_Access;
   procedure Free (W : in out World_Access);

   ------------
   -- Orders --
   ------------

   type Build_Result is (Built, No_Money, Occupied, Out_Of_Bounds, Wrong_Ground, No_Access);

   --  Build Kind at Cell, paying for it. Facing is the way a belt carries goods. Roads and belts go on open ground
   --  (grass or stumps); a mine goes on an ore vein; other buildings on grass, with a walkable cell beside them.
   function Build (W : in out World; Kind : Structure; Cell : Point; Facing : Direction := East) return Build_Result
     with Pre => Kind /= Nothing;

   --  Pull down what is at Cell, for half its price back. Goods inside are lost, and so are a house's workers.
   function Demolish (W : in out World; Cell : Point) return Boolean;

   --  One tick of simulated time.
   procedure Step (W : in out World);

   -------------
   -- Queries --
   -------------

   function Tick (W : World) return Natural;
   function Money (W : World) return Coins;
   function Accounts (W : World) return Ledger;
   function Prices (W : World) return Price_List;
   function Ground (W : World; Cell : Point) return Terrain with Pre => In_Map (Cell);
   function Built (W : World; Cell : Point) return Structure with Pre => In_Map (Cell);
   function Facing (W : World; Cell : Point) return Direction with Pre => In_Map (Cell);
   function Has_Item (W : World; Cell : Point; Item : out Good) return Boolean with Pre => In_Map (Cell);
   function Progress (W : World; Cell : Point) return Float with Pre => In_Map (Cell);  --  0 .. 1 while working
   function Describe (W : World; Cell : Point) return String with Pre => In_Map (Cell);

   function Worker_Count (W : World) return Natural;
   --  Where worker I is, in cells (between two cells while walking), and what it carries.
   procedure Worker (W : World; I : Positive; X, Y : out Float; Loaded : out Boolean; Cargo : out Good)
     with Pre => I <= Worker_Count (W);

   --  Every good is accounted for: Produced - Consumed - Sold - Lost = In_World, good by good.
   function Produced (W : World) return Counts;
   function Consumed (W : World) return Counts;
   function Sold (W : World) return Counts;
   function Lost (W : World) return Counts;
   function In_World (W : World) return Counts;  --  in buildings, on belts and carried
   function Belt_Deliveries (W : World) return Natural;

   --  The cells whose look changed since the last call, for redrawing the tile map: every cell, the first time.
   type Cell_List is array (Positive range <>) of Point;
   function Take_Changes (W : in out World) return Cell_List;

   --------------------
   -- Saving, loading --
   --------------------

   --  The whole colony as text.
   function Save (W : World) return String;

   --  A colony from Save's text, or null with Error saying what was wrong: the text may come from a damaged or edited
   --  file, so every number is checked before use.
   function Load (Text : String; Error : out Ada.Strings.Unbounded.Unbounded_String) return World_Access;

private

   use Interfaces;

   type Tile is record
      Ground   : Terrain := Grass;
      Amount   : Natural := 0;  --  logs left in a tree, ore left in a vein
      Regrow   : Natural := 0;  --  ticks until a stump is a tree again
      Built    : Structure := Nothing;
      Facing   : Direction := East;
      Site     : Natural := 0;  --  the building here, by index
      Loaded   : Boolean := False;  --  a belt carrying Item
      Item     : Good := Log;
      Carried  : Natural := 0;  --  ticks Item has been on this belt cell
      Moved_At : Natural := 0;  --  the tick Item last moved, so it moves once a tick
      Changed  : Boolean := True;
   end record;

   type Tile_Map is array (0 .. WIDTH - 1, 0 .. HEIGHT - 1) of Tile;

   type Distance_Map is array (0 .. WIDTH - 1, 0 .. HEIGHT - 1) of Integer;
   type Distance_Access is access Distance_Map;

   type Building is record
      Kind         : Building_Kind;
      Pos          : Point;
      Alive        : Boolean := True;
      Input        : Store;
      Output       : Store;
      Work         : Natural := 0;  --  ticks left on the job in hand
      Reserved_In  : Counts := NONE;  --  goods on their way here
      Reserved_Out : Counts := NONE;  --  goods promised to a worker
      Field        : Distance_Access;  --  walking cost to here from every cell
      Field_Of     : Natural := 0;    --  the map version Field was computed for; 0 is never
   end record;

   package Building_Vectors is new Ada.Containers.Vectors (Positive, Building);

   type Worker_State is (Idle, Fetching, Delivering);

   type Hauler is record
      Pos, Next  : Point;
      Left, Span : Natural := 0;  --  ticks left of the step from Pos to Next, and its length
      State      : Worker_State := Idle;
      Source     : Natural := 0;
      Target     : Natural := 0;
      Loaded     : Boolean := False;
      Cargo      : Good := Log;
      Home       : Positive;
      Wait       : Natural := 0;  --  idle ticks before looking for work again
   end record;

   package Hauler_Vectors is new Ada.Containers.Vectors (Positive, Hauler);

   type World is limited record
      Seed            : Unsigned_32;
      Random          : Unsigned_32;
      Now             : Natural := 0;
      Tiles           : Tile_Map;
      Buildings       : Building_Vectors.Vector;
      Workers         : Hauler_Vectors.Vector;
      Market_Prices   : Colony_Economy.Market;
      Books           : Ledger;
      Made, Used      : Counts := NONE;
      Sales, Losses   : Counts := NONE;
      Belt_Delivered  : Natural := 0;
      Map_Version     : Positive := 1;  --  bumped whenever walking costs change
   end record;

end Colony_World;
