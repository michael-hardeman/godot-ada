with Interfaces;

--  PCG32 (O'Neill, pcg-random.org): small, fast and good enough for games. Every random choice in the game comes
--  from one of these, seeded from the game's seed, so a seed always gives the same game.
package Delve.Random is

   use Interfaces;

   type Generator is record
      State     : Unsigned_64 := 0;
      Increment : Unsigned_64 := 1;
   end record;

   function Make (Seed, Stream : Unsigned_64) return Generator;
   function Next (G : in out Generator) return Unsigned_32;

   --  0 .. N - 1, without the bias of a plain mod.
   function Int_N (G : in out Generator; N : Positive) return Natural;

   --  Lo .. Hi, both included.
   function Between (G : in out Generator; Lo, Hi : Integer) return Integer is (Lo + Int_N (G, Hi - Lo + 1));

   --  A random 64-bit value, for seeding.
   function Next_64 (G : in out Generator) return Unsigned_64 is
     (Shift_Left (Unsigned_64 (Next (G)), 32) or Unsigned_64 (Next (G)));

   type Index_Array is array (Natural range <>) of Natural;

   --  0 .. N - 1 in random order.
   function Permutation (G : in out Generator; N : Positive) return Index_Array;

end Delve.Random;
