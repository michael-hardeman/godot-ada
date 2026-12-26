with Interfaces;

--  Hold the beacon: waves of drones flock toward a beacon in the middle of the arena; the player's shots blow up the
--  drones near where they hit. Plain Ada with no Godot in it. Distances are pixels, times seconds.
package Swarm_Simulation is

   WIDTH  : constant := 1280.0;
   HEIGHT : constant := 720.0;

   MAX_DRONES  : constant := 4000;
   MAX_BULLETS : constant := 1024;

   FULL_HEALTH : constant := 100;  --  The beacon's, at the start.

   type Point is record
      X, Y : Float;
   end record
     with Convention => C;  --  Laid out as a Godot Vector2.

   type Point_Array is array (Natural range <>) of Point with Convention => C;

   BEACON : constant Point := (WIDTH / 2.0, HEIGHT / 2.0);

   type Game is private;
   type Game_Access is access Game;

   function New_Game (Seed : Interfaces.Unsigned_32) return Game_Access;
   procedure Free (Item : in out Game_Access);

   --  Advance by Dt seconds. Wave_Started and Ended then say whether this step began a wave or lost the beacon.
   procedure Step (Item : in out Game; Dt : Float);

   --  Three shots from Origin toward Direction. Nothing once the game has ended.
   procedure Fire (Item : in out Game; Origin, Direction : Point);

   --  Count more drones at the edges now, rather than over the coming steps; for benchmarks.
   procedure Spawn_Now (Item : in out Game; Count : Natural);

   --  The drones' positions, in order.
   procedure Fill_Positions (Item : Game; Buffer : out Point_Array) with Pre => Buffer'Length = Drones (Item);

   procedure Set_Player (Item : in out Game; Position : Point);
   function Player (Item : Game) return Point;

   --  The drone closest to From; From itself when there is none.
   function Nearest_Drone (Item : Game; From : Point) return Point;

   function Drones (Item : Game) return Natural;
   function Bullets (Item : Game) return Natural;
   function Score (Item : Game) return Natural;
   function Wave (Item : Game) return Natural;
   function Beacon_Health (Item : Game) return Natural;
   function Wave_Started (Item : Game) return Boolean;
   function Ended (Item : Game) return Boolean;
   function Over (Item : Game) return Boolean;  --  Ended at some step, this one or earlier.

   --  MultiMesh TRANSFORM_2D instance data: 8 floats per drone or bullet, turned to face where it is going.
   type Float_Array is array (Natural range <>) of Float with Convention => C;
   procedure Fill_Drones (Item : Game; Buffer : out Float_Array) with Pre => Buffer'Length = MAX_DRONES * 8;
   procedure Fill_Bullets (Item : Game; Buffer : out Float_Array) with Pre => Buffer'Length = MAX_BULLETS * 8;

private

   type Mover is record
      Position, Velocity : Point;
      Life               : Float;  --  Seconds left, for bullets.
      Dead               : Boolean;
   end record;

   type Mover_Array is array (Positive range <>) of Mover;

   CELL    : constant := 32.0;
   COLUMNS : constant := Integer (WIDTH / CELL);
   ROWS    : constant := Integer (HEIGHT / CELL) + 1;

   type Cell_Heads is array (0 .. COLUMNS * ROWS - 1) of Natural;
   type Links is array (1 .. MAX_DRONES) of Natural;

   type Game is record
      Drones        : Mover_Array (1 .. MAX_DRONES);
      Drone_Count   : Natural := 0;
      Bullets       : Mover_Array (1 .. MAX_BULLETS);
      Bullet_Count  : Natural := 0;
      Player        : Point := (WIDTH / 2.0, HEIGHT / 2.0 + 140.0);
      Beacon_Health : Natural := FULL_HEALTH;
      Score         : Natural := 0;
      Wave          : Natural := 0;
      To_Spawn      : Natural := 0;
      Rest          : Float := 1.5;  --  Seconds to the next wave, once one is cleared.
      Seed          : Interfaces.Unsigned_32 := 1;
      Wave_Started  : Boolean := False;
      Ended         : Boolean := False;
      Over          : Boolean := False;
      Heads         : Cell_Heads;  --  Spatial hash: the first drone in each cell, then Next.
      Next          : Links;
   end record;

end Swarm_Simulation;
