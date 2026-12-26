with Interfaces;
with Delve.Colors;   use Delve.Colors;
with Delve.Geometry; use Delve.Geometry;

--  The map of a level, and the generator that builds one.
package Delve.Dungeon is

   WIDTH  : constant := 79;
   HEIGHT : constant := 29;

   subtype X_Index is Natural range 0 .. WIDTH - 1;
   subtype Y_Index is Natural range 0 .. HEIGHT - 1;

   type Tile is
     (Granite, Wall, Floor, Door, Grass, Shallow_Water, Deep_Water, Lava, Stairs_Down, Stairs_Up, Torch_Wall, Fungus);

   type Tile_Info is record
      Glyph        : Character;
      Fg, Bg       : Color;
      Passable     : Boolean;
      Opaque       : Boolean;
      Light        : Color;    --  The colour of the light it gives off, at the source,
      Light_Radius : Natural;  --  fading to nothing this many cells away.
   end record;

   TILES : constant array (Tile) of Tile_Info :=
     [Granite       => (' ', BLACK, BLACK, False, True, BLACK, 0),
      Wall          => ('#', RGB (150, 140, 125), RGB (60, 55, 50), False, True, BLACK, 0),
      Floor         => ('.', RGB (110, 110, 110), RGB (22, 22, 26), True, False, BLACK, 0),
      Door          => ('+', RGB (210, 150, 70), RGB (70, 45, 20), True, True, BLACK, 0),
      Grass         => ('"', RGB (60, 150, 50), RGB (18, 28, 16), True, False, BLACK, 0),
      Shallow_Water => ('~', RGB (110, 160, 220), RGB (30, 60, 105), True, False, BLACK, 0),
      Deep_Water    => ('~', RGB (60, 100, 210), RGB (10, 25, 80), False, False, BLACK, 0),
      Lava          => ('~', RGB (255, 160, 40), RGB (170, 40, 0), False, False, RGB (150, 50, 10), 3),
      Stairs_Down   => ('>', RGB (230, 230, 230), RGB (55, 50, 70), True, False, BLACK, 0),
      Stairs_Up     => ('<', RGB (230, 230, 230), RGB (55, 50, 70), True, False, BLACK, 0),
      Torch_Wall    => ('#', RGB (255, 200, 80), RGB (110, 70, 30), False, True, RGB (210, 130, 50), 8),
      Fungus        => ('"', RGB (70, 230, 120), RGB (15, 40, 25), True, False, RGB (40, 140, 70), 3)];

   function Name (T : Tile) return String is
     (case T is
         when Granite       => "granite",
         when Wall          => "wall",
         when Floor         => "floor",
         when Door          => "door",
         when Grass         => "grass",
         when Shallow_Water => "shallow water",
         when Deep_Water    => "deep water",
         when Lava          => "lava",
         when Stairs_Down   => "downward staircase",
         when Stairs_Up     => "upward staircase",
         when Torch_Wall    => "torch",
         when Fungus        => "luminescent fungus");

   type Tile_Map is array (X_Index, Y_Index) of Tile;
   type Flag_Map is array (X_Index, Y_Index) of Boolean;

   type Level is record
      Depth      : Natural := 0;
      Tiles      : Tile_Map := [others => [others => Granite]];
      Start      : Point;  --  Where the player arrives from above, in front of the up stairs.
      Up, Down   : Point;  --  The staircases.
      Down_Start : Point;  --  Where the player arrives from below, in front of the down stairs.
      Explored   : Flag_Map := [others => [others => False]];  --  What the player remembers seeing.
   end record;

   type Level_Access is access Level;

   procedure Free (Item : in out Level_Access);

   function In_Bounds (P : Point) return Boolean is (P.X in X_Index and then P.Y in Y_Index);

   --  The tile at P; granite off the map.
   function At_Tile (L : Level; P : Point) return Tile is (if In_Bounds (P) then L.Tiles (P.X, P.Y) else Granite);

   function Passable (L : Level; P : Point) return Boolean is (TILES (At_Tile (L, P)).Passable);
   function Opaque (L : Level; P : Point) return Boolean is (TILES (At_Tile (L, P)).Opaque);

   --  Whether a creature may step From a cell To an adjacent one: not diagonally round the corner of a wall, nor
   --  diagonally into or out of a doorway, as in Brogue.
   function Can_Step (L : Level; From, To : Point) return Boolean;

   --  A new level. The same depth and seed always give the same level.
   function Generate (Depth : Positive; Seed : Interfaces.Unsigned_64) return Level_Access;

   --  The best of Candidates levels by Score, built in parallel on up to Workers tasks. The result depends only on
   --  the arguments: ties go to the lower candidate number, never to whichever task finished first.
   function Generate_Best
     (Depth : Positive; Seed : Interfaces.Unsigned_64; Candidates, Workers : Positive) return Level_Access;

   --  A long walk between the stairs means more to explore, and more floor more room to fight in.
   function Score (L : Level) return Integer;

end Delve.Dungeon;
