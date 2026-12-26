with Interfaces;

--  The falling-sand world: a grid of cells, each one material, updated by local rules. Plain Ada with no Godot in
--  it. reference.gd implements the same rules in GDScript, with the same random numbers in the same order, so the two
--  must produce the same grid; the self-test checks that, and the game times both.
package Sand_Simulation is

   type Material is (Empty, Wall, Wood, Sand, Water, Oil, Fire, Smoke) with Size => 8;

   subtype Byte is Interfaces.Unsigned_8;
   type Byte_Array is array (Natural range <>) of Byte with Convention => C;
   type Material_Array is array (Natural range <>) of Material with Convention => C;

   --  Last is Width * Height - 1, the last cell: a constraint can name a discriminant only alone.
   type World (Width, Height : Positive; Last : Natural) is record
      Cells : Material_Array (0 .. Last) := [others => Empty];
      Life  : Byte_Array (0 .. Last) := [others => 0];  --  Steps left, for fire and smoke.
      Shade : Byte_Array (0 .. Last) := [others => 0];  --  A grain's colour variation; moves with it.
      Stamp : Byte_Array (0 .. Last) := [others => 0];  --  The tick a cell last moved into.
      Seed  : Interfaces.Unsigned_32 := 1;
      Tick  : Byte := 0;
      Steps : Natural := 0;
   end record;

   type World_Access is access World;

   function New_World (Width, Height : Positive; Seed : Interfaces.Unsigned_32) return World_Access;
   procedure Free (Item : in out World_Access);

   --  Fill a disc with Kind. Sand, water and oil go in at every other cell, for a sprinkled look; the rest fill the
   --  whole disc. Empty erases.
   procedure Paint (Item : in out World; X, Y, Radius : Integer; Kind : Material);

   --  Advance the world by one step.
   procedure Step (Item : in out World);

   --  How many cells hold Kind.
   function Count (Item : World; Kind : Material) return Natural;

   --  RGBA8 pixels of the world, Width * Height * 4 bytes, row by row.
   procedure Render (Item : World; Pixels : out Byte_Array)
     with Pre => Pixels'Length = Item.Width * Item.Height * 4;

end Sand_Simulation;
