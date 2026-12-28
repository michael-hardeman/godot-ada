with Interfaces;

--  The world of the race: rolling hills with a looping road and two shortcuts cut into them, checkpoint gates
--  along the road, and scenery beside it (a suburb, a downtown loop, trees, rocks, two landmarks). The road's
--  height profile has crests that throw a fast car into the air. Downtown the road runs a loop that crosses
--  itself: the later stretch jumps a gap over the earlier one, and a car that falls short lands on the earlier
--  stretch and drives the loop again. A chicane follows. The underpass skips the suburb's S-bends under a bridge:
--  it starts across a gully from the main road, reached by jumping off a crest at an angle. The dirt shortcut
--  skips the hairpin over a ramp. Houses and shops have walls to hit and roofs to land on. Pure Ada, no Godot:
--  Race_Simulation drives on it, and the Godot class hands its meshes to the scene.
package Track_World is

   --  Laid out as Godot's Vector3 and Color, so meshes are filled in place.
   type Vec3 is record
      X, Y, Z : Float := 0.0;
   end record
     with Convention => C;

   type Color is record
      R, G, B, A : Float := 1.0;
   end record
     with Convention => C;

   type Vec3_Array is array (Natural range <>) of Vec3;
   type Color_Array is array (Natural range <>) of Color;
   type Index_Array is array (Natural range <>) of Interfaces.Integer_32;

   GRID     : constant := 256;  --  Terrain cells per side.
   CELL     : constant := 2.0;  --  Metres per cell.
   HALF     : constant := GRID * CELL / 2.0;  --  The map spans -HALF .. HALF in X and Z.
   GATES    : constant := 8;    --  Checkpoint gates; gate 0 is the start and finish line.

   TERRAIN_VERTICES : constant := (GRID + 1) ** 2;
   TERRAIN_INDICES  : constant := GRID * GRID * 6;

   type Path_Kind is (Main, Shortcut, Underpass);
   subtype Detour is Path_Kind range Shortcut .. Underpass;

   function Width (Path : Path_Kind) return Float is
     (case Path is when Main => 14.0, when Shortcut => 9.0, when Underpass => 12.0);

   type World is private;
   type World_Access is access World;

   --  Building takes a few tenths of a second: the terrain is carved to every road segment.
   function New_World return World_Access;
   procedure Free (Item : in out World_Access);

   --  The ground at (X, Z), smooth in its slope (bicubic over the grid), so a car leaves it only where the ground
   --  truly falls away faster than gravity can follow. Outside the map, the nearest edge's.
   function Height (Self : World; X, Z : Float) return Float;
   function Normal (Self : World; X, Z : Float) return Vec3;

   --  What a car at height Y stands on at (X, Z): the bridge's deck if it is over the deck and no more than a
   --  little below it, else the ground.
   function Ground (Self : World; X, Z, Y : Float) return Float;
   function Ground_Normal (Self : World; X, Z, Y : Float) return Vec3;

   --  How far (X, Z) is outside the nearest road's edge (negative on the road), and which road that is.
   function Road_Edge (Self : World; X, Z : Float) return Float;
   function Nearest_Road (Self : World; X, Z : Float) return Path_Kind;

   --  The roads as samples about 2.5 m apart. The main road is a closed loop, sample 0 at the start line, in the
   --  direction of the race. Each detour runs from the main road's sample Branch_From to its sample Branch_To.
   function Samples (Self : World; Path : Path_Kind) return Positive;
   function Point (Self : World; Path : Path_Kind; Index : Natural) return Vec3;
   --  The unit direction of travel along the ground at Index.
   function Tangent (Self : World; Path : Path_Kind; Index : Natural) return Vec3;
   function Length (Self : World; Path : Path_Kind) return Float;
   function Spacing (Self : World; Path : Path_Kind) return Float;
   function Branch_From (Self : World; Path : Detour) return Natural;
   function Branch_To (Self : World; Path : Detour) return Natural;
   --  The main road's samples at the downtown jump: its ramp's lip and the top of its landing, on the later
   --  stretch, where a car should be in the air; and the earlier stretch's sample under the jump.
   function Jump_Lip (Self : World) return Natural;
   function Jump_Landing (Self : World) return Natural;
   function Jump_Under (Self : World) return Natural;
   --  The main road's samples across the bridge over the underpass, and the point under the bridge's middle on
   --  the underpass's road.
   function Deck_From (Self : World) return Natural;
   function Deck_To (Self : World) return Natural;
   function Under_Bridge (Self : World) return Vec3;

   --  The sample of Path nearest to (X, Z), searching Window samples either side of Hint, or every sample when
   --  Window is 0.
   function Nearest (Self : World; Path : Path_Kind; X, Z : Float; Hint, Window : Natural) return Natural;

   --  The main-road sample of gate Number. None lies on a stretch a detour skips.
   function Gate (Self : World; Number : Natural) return Natural
     with Pre => Number < GATES;

   type Prop_Kind is (Tree, Pine, Rock, House, Shop, Windmill, Water_Tower);

   type Prop is record
      Kind     : Prop_Kind := Tree;
      Variant  : Natural := 0;    --  Which model of its kind.
      Position : Vec3;            --  Its base, on the ground.
      Yaw      : Float := 0.0;    --  Turn about Y, radians; 0 faces +Z.
      Scale    : Float := 1.0;
      Radius   : Float := 0.0;    --  For collisions; 0 for none.
      Top      : Float := 0.0;    --  A car higher than this passes over it.
   end record;

   function Props (Self : World) return Natural;
   function Get_Prop (Self : World; Number : Natural) return Prop;

   --  Houses and shops stand on a box, their walls, under roofs a car can land on (and Radius just bounds them).
   function Is_Building (Item : Prop) return Boolean is (Item.Kind in House | Shop);
   --  (X, Z) in a building's own frame, metres along its X and its Z.
   procedure To_Local (Item : Prop; X, Z : Float; Along_X, Along_Z : out Float)
     with Pre => Is_Building (Item);
   --  Its box in its own frame.
   procedure Footprint (Item : Prop; X0, X1, Z0, Z1 : out Float)
     with Pre => Is_Building (Item);
   --  The height of its roof over the point of its box nearest (Along_X, Along_Z), in its own frame.
   function Roof (Item : Prop; Along_X, Along_Z : Float) return Float
     with Pre => Is_Building (Item);

   --  Where the things a car can knock about (see Loose_Bodies) stand when a race starts: cones across the start of
   --  the shortcut's dirt road and the end of the underpass, and along the bridge's edges; a wall of cardboard boxes
   --  across the underpass, under the bridge; and stacks of tyres round the outside of three bends.
   type Loose_Kind is (Cone, Box, Tyre);

   type Loose is record
      Kind     : Loose_Kind := Cone;
      Position : Vec3;          --  Its centre of mass.
      Yaw      : Float := 0.0;
   end record;

   --  By Loose_Kind: how much larger than its model it is, and how high its centre of mass is over the model's origin.
   LOOSE_SCALE  : constant array (Loose_Kind) of Float := [Cone => 2.0, Box => 1.8, Tyre => 2.0];
   LOOSE_CENTRE : constant array (Loose_Kind) of Float := [Cone => 0.4, Box => 0.64, Tyre => 0.0];

   function Loose_Count (Self : World) return Natural;
   function Get_Loose (Self : World; Number : Natural) return Loose;

   procedure Fill_Terrain
     (Self     : World;
      Vertices : out Vec3_Array;
      Normals  : out Vec3_Array;
      Colors   : out Color_Array;
      Indices  : out Index_Array)
     with Pre => Vertices'Length = TERRAIN_VERTICES and Normals'Length = TERRAIN_VERTICES
                 and Colors'Length = TERRAIN_VERTICES and Indices'Length = TERRAIN_INDICES;

   --  The roads as one mesh, a little above the ground: asphalt with white edges and a chequered start line, the
   --  shortcut dirt, and the bridge's deck with its sides and underside.
   function Road_Vertices (Self : World) return Natural;
   function Road_Indices (Self : World) return Natural;
   procedure Fill_Road
     (Self     : World;
      Vertices : out Vec3_Array;
      Normals  : out Vec3_Array;
      Colors   : out Color_Array;
      Indices  : out Index_Array)
     with Pre => Vertices'Length = Road_Vertices (Self) and Normals'Length = Road_Vertices (Self)
                 and Colors'Length = Road_Vertices (Self) and Indices'Length = Road_Indices (Self);

private

   MAX_SAMPLES : constant := 1_200;
   MAX_PROPS   : constant := 1_000;
   MAX_LOOSE   : constant := 200;

   type Vec3_Samples is array (Natural range 0 .. MAX_SAMPLES - 1) of Vec3;

   type Path_Samples is record
      Count   : Natural := 0;
      Points  : Vec3_Samples;
      Length  : Float := 0.0;
      Spacing : Float := 0.0;
   end record;

   type Grid_Floats is array (0 .. GRID, 0 .. GRID) of Float;
   type Grid_Paths is array (0 .. GRID, 0 .. GRID) of Path_Kind;
   type Gate_Array is array (0 .. GATES - 1) of Natural;
   type Prop_Array is array (0 .. MAX_PROPS - 1) of Prop;
   type Loose_Array is array (0 .. MAX_LOOSE - 1) of Loose;
   type Prop_Numbers is array (0 .. MAX_PROPS - 1) of Natural;
   type Path_Array is array (Path_Kind) of Path_Samples;
   type Branch_Array is array (Detour) of Natural;

   type World is record
      Heights     : Grid_Floats;
      Edges       : Grid_Floats;  --  Road_Edge at each grid point.
      Nearest     : Grid_Paths;
      Roads       : Path_Array;
      Branch_From : Branch_Array := [others => 0];
      Branch_To   : Branch_Array := [others => 0];
      Jump_Lip     : Natural := 0;
      Jump_Landing : Natural := 0;
      Jump_Under   : Natural := 0;
      Deck_From    : Natural := 0;
      Deck_To      : Natural := 0;
      Under_Bridge : Vec3;
      Gates       : Gate_Array := [others => 0];
      Prop_Count  : Natural := 0;
      Props       : Prop_Array;
      Buildings   : Natural := 0;  --  How many props are buildings, and which: their numbers.
      Building_At : Prop_Numbers;
      Loose_Total : Natural := 0;
      Loose_Items : Loose_Array;
   end record;

end Track_World;
