pragma Assertion_Policy (Check);  --  the contracts below are the inventory rules: keep them checked in every build

--  Money and goods. Money is a decimal fixed-point type, so every sum is exact to the cent and the same on every
--  machine; a Store's contracts are the rules no building, belt or worker may break.
package Colony_Economy is

   type Coins is delta 0.01 digits 14;

   type Good is (Log, Ore, Plank, Iron, Tool);

   type Counts is array (Good) of Natural;

   NONE : constant Counts := [others => 0];

   function Total (C : Counts) return Natural is (C (Log) + C (Ore) + C (Plank) + C (Iron) + C (Tool));

   -----------
   -- Store --
   -----------

   --  Goods held by a building: at most Limit of each good and Capacity in all.
   type Store is private
     with Type_Invariant => Total (Store) <= Capacity (Store)
                            and then (for all G in Good => Amount (Store, G) <= Limit (Store, G));

   function Make (Size : Natural; Limits : Counts) return Store
     with Post => Total (Make'Result) = 0 and then Capacity (Make'Result) = Size;

   function Amount (S : Store; G : Good) return Natural;
   function Total (S : Store) return Natural;
   function Capacity (S : Store) return Natural;
   function Limit (S : Store; G : Good) return Natural;
   function Contents (S : Store) return Counts;

   --  How many more of G it can take.
   function Room (S : Store; G : Good) return Natural is
     (Natural'Min (Limit (S, G) - Amount (S, G), Capacity (S) - Total (S)));

   procedure Put (S : in out Store; G : Good; N : Positive := 1)
     with Pre  => N <= Room (S, G),
          Post => Amount (S, G) = Amount (S'Old, G) + N and then Total (S) = Total (S'Old) + N;

   procedure Take (S : in out Store; G : Good; N : Positive := 1)
     with Pre  => N <= Amount (S, G),
          Post => Amount (S, G) = Amount (S'Old, G) - N and then Total (S) = Total (S'Old) - N;

   procedure Empty (S : in out Store; Lost : in out Counts)
     with Post => Total (S) = 0;

   ------------
   -- Market --
   ------------

   type Price_List is array (Good) of Coins;

   BASE_PRICES : constant Price_List := [Log => 1.00, Ore => 1.50, Plank => 3.50, Iron => 10.00, Tool => 36.00];

   --  Prices fall as a good floods the market and recover while it rests, never below a quarter of the base price.
   type Market is record
      Prices : Price_List := BASE_PRICES;
   end record;

   function Floor (G : Good) return Coins is (Coins'Round (BASE_PRICES (G) * 0.25));

   --  Sell one G at the current price, which then drops by 3%.
   procedure Sell (M : in out Market; G : Good; Income : out Coins)
     with Post => Income = M'Old.Prices (G) and then M.Prices (G) <= M'Old.Prices (G)
                  and then M.Prices (G) >= Floor (G);

   --  A cent back towards the base price, for each good below it.
   procedure Recover (M : in out Market)
     with Post => (for all G in Good =>
                     M.Prices (G) in M'Old.Prices (G) .. Coins'Max (M'Old.Prices (G), BASE_PRICES (G)));

   ------------
   -- Ledger --
   ------------

   --  Where every coin went: Money is always START plus what came in less what went out.
   type Ledger is record
      Spent, Income, Wages, Refunds : Coins := 0.0;
   end record;

   function Balance (Start : Coins; L : Ledger) return Coins is (Start + L.Income + L.Refunds - L.Spent - L.Wages);

private

   type Store is record
      Held       : Counts := NONE;
      Limits     : Counts := NONE;
      Max_Amount : Natural := 0;
   end record;

   function Amount (S : Store; G : Good) return Natural is (S.Held (G));
   function Total (S : Store) return Natural is (Total (S.Held));
   function Capacity (S : Store) return Natural is (S.Max_Amount);
   function Limit (S : Store; G : Good) return Natural is (S.Limits (G));
   function Contents (S : Store) return Counts is (S.Held);

end Colony_Economy;
