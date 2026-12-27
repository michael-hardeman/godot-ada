with Interfaces;

--  The world of the race: rolling hills with a looping road and two shortcuts cut into them, checkpoint gates
--  along the road, and scenery beside it (a suburb, a downtown loop, trees, rocks, two landmarks). The road's
--  height profile has crests that throw a fast car into the air. Downtown the road turns into a C; the leap
--  crosses its mouth over a ramp and a house, for a car fast enough. The dirt shortcut skips the hairpin over
--  a ramp of its own. Pure Ada, no Godot: Race_Simulation drives on it, and the Godot class hands its meshes to
--  the scene.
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

   type Path_Kind is (Main, Shortcut, Leap);
   subtype Detour is Path_Kind range Shortcut .. Leap;

   function Width (Path : Path_Kind) return Float is
     (case Path is when Main => 14.0, when Shortcut => 9.0, when Leap => 12.0);

   type World is private;
   type World_Access is access World;

   --  Building takes a few tenths of a second: the terrain is carved to every road segment.
   function New_World return World_Access;
   procedure Free (Item : in out World_Access);

   --  The ground at (X, Z), smooth in its slope (bicubic over the grid), so a car leaves it only where the ground
   --  truly falls away faster than gravity can follow. Outside the map, the nearest edge's.
   function Height (Self : World; X, Z : Float) return Float;
   function Normal (Self : World; X, Z : Float) return Vec3;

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
   --  The leap's samples from its ramp's lip to the top of the landing, where a car should be in the air.
   function Gap_From (Self : World) return Natural;
   function Gap_To (Self : World) return Natural;

   --  The sample of Path nearest to (X, Z), searching Window samples either side of Hint, or every sample when
   --  Window is 0.
   function Nearest (Self : World; Path : Path_Kind; X, Z : Float; Hint, Window : Natural) return Natural;

   --  The main-road sample of gate Number. None lies on a stretch a detour skips.
   function Gate (Self : World; Number : Natural) return Natural
     with Pre => Number < GATES;

   type Prop_Kind is (Tree, Pine, Rock, House, Shop, Windmill, Water_Tower, Cone);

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

   procedure Fill_Terrain
     (Self     : World;
      Vertices : out Vec3_Array;
      Normals  : out Vec3_Array;
      Colors   : out Color_Array;
      Indices  : out Index_Array)
     with Pre => Vertices'Length = TERRAIN_VERTICES and Normals'Length = TERRAIN_VERTICES
                 and Colors'Length = TERRAIN_VERTICES and Indices'Length = TERRAIN_INDICES;

   --  The roads as one mesh, a little above the ground: asphalt with white edges and a chequered start line, the
   --  shortcut and the leap's gap dirt.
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
   type Path_Array is array (Path_Kind) of Path_Samples;
   type Branch_Array is array (Detour) of Natural;

   type World is record
      Heights     : Grid_Floats;
      Edges       : Grid_Floats;  --  Road_Edge at each grid point.
      Nearest     : Grid_Paths;
      Roads       : Path_Array;
      Branch_From : Branch_Array := [others => 0];
      Branch_To   : Branch_Array := [others => 0];
      Gap_From    : Natural := 0;
      Gap_To      : Natural := 0;
      Gates       : Gate_Array := [others => 0];
      Prop_Count  : Natural := 0;
      Props       : Prop_Array;
   end record;

end Track_World;
