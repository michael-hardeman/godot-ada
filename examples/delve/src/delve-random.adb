package body Delve.Random is

   MULTIPLIER : constant Unsigned_64 := 6_364_136_223_846_793_005;

   function Make (Seed, Stream : Unsigned_64) return Generator is
      G      : Generator := (State => 0, Increment => Shift_Left (Stream, 1) or 1);
      Unused : Unsigned_32;
   begin
      Unused := Next (G);
      G.State := G.State + Seed;
      Unused := Next (G);
      return G;
   end Make;

   function Next (G : in out Generator) return Unsigned_32 is
      Old      : constant Unsigned_64 := G.State;
      Shifted  : Unsigned_32;
      Rotation : Natural;
   begin
      G.State := Old * MULTIPLIER + G.Increment;
      Shifted := Unsigned_32 (Shift_Right (Shift_Right (Old, 18) xor Old, 27) and 16#FFFF_FFFF#);
      Rotation := Natural (Shift_Right (Old, 59));
      return Rotate_Right (Shifted, Rotation);
   end Next;

   function Int_N (G : in out Generator; N : Positive) return Natural is
      Limit : constant Unsigned_32 := Unsigned_32 (N);
      Floor : constant Unsigned_32 := (0 - Limit) mod Limit;  --  2**32 mod N: draws below it would favour small values.
      R     : Unsigned_32;
   begin
      loop
         R := Next (G);
         exit when R >= Floor;
      end loop;
      return Natural (R mod Limit);
   end Int_N;

   function Permutation (G : in out Generator; N : Positive) return Index_Array is
      Result : Index_Array (0 .. N - 1);
      J, T   : Natural;
   begin
      for I in Result'Range loop
         Result (I) := I;
      end loop;
      for I in reverse 1 .. N - 1 loop
         J := Int_N (G, I + 1);
         T := Result (I);
         Result (I) := Result (J);
         Result (J) := T;
      end loop;
      return Result;
   end Permutation;

end Delve.Random;
