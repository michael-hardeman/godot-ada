with Ada.Assertions;
with Ada.Exceptions;
with Ada.Unchecked_Deallocation;

package body Colony_World is

   use Ada.Strings.Unbounded;

   UNREACHABLE    : constant := Integer'Last / 2;
   REGROW_TICKS   : constant := 60 * TICKS_PER_SECOND;
   TREE_LOGS      : constant := 4;
   VEIN_ORE       : constant := 60;
   BELT_TICKS     : constant := 12;  --  ticks for a belt to carry an item one cell
   RETRY_TICKS    : constant := 30;  --  how long an idle worker waits before looking for work again
   RECOVER_TICKS  : constant := 30;
   STOCKPILE_ROOM : constant := 40;

   ------------
   -- Recipes --
   ------------

   type Recipe is record
      Needs, Makes : Counts := NONE;
      Ticks        : Natural := 0;
      In_Limits    : Counts := NONE;  --  what the input store holds
      Out_Limits   : Counts := NONE;  --  what the output store holds
   end record;

   RECIPES : constant array (Building_Kind) of Recipe :=
     [Lumber_Camp => (Makes => [Log => 1, others => 0], Ticks => 120,
                      Out_Limits => [Log => 6, others => 0], others => <>),
      Mine        => (Makes => [Ore => 1, others => 0], Ticks => 150,
                      Out_Limits => [Ore => 6, others => 0], others => <>),
      Sawmill     => (Needs => [Log => 1, others => 0], Makes => [Plank => 2, others => 0], Ticks => 90,
                      In_Limits => [Log => 4, others => 0], Out_Limits => [Plank => 8, others => 0]),
      Smelter     => (Needs => [Ore => 2, Log => 1, others => 0], Makes => [Iron => 1, others => 0], Ticks => 180,
                      In_Limits => [Ore => 6, Log => 3, others => 0], Out_Limits => [Iron => 4, others => 0]),
      Workshop    => (Needs => [Iron => 1, Plank => 2, others => 0], Makes => [Tool => 1, others => 0],
                      Ticks => 240, In_Limits => [Iron => 3, Plank => 6, others => 0],
                      Out_Limits => [Tool => 4, others => 0]),
      Stockpile   => (In_Limits => [others => STOCKPILE_ROOM], others => <>),
      Market | House => (others => <>)];

   subtype Producer is Building_Kind range Lumber_Camp .. Workshop;
   subtype Factory is Building_Kind range Sawmill .. Workshop;

   function New_Building (Kind : Building_Kind; Pos : Point) return Building is
     ((Kind   => Kind, Pos => Pos,
       Input  => Make (Total (RECIPES (Kind).In_Limits), RECIPES (Kind).In_Limits),
       Output => Make (Total (RECIPES (Kind).Out_Limits), RECIPES (Kind).Out_Limits),
       others => <>));

   -------------
   -- Helpers --
   -------------

   function Img (N : Long_Long_Integer) return String is
      S : constant String := Long_Long_Integer'Image (N);
   begin
      return (if N < 0 then S else S (S'First + 1 .. S'Last));
   end Img;

   function Img (N : Integer) return String is (Img (Long_Long_Integer (N)));

   function Money_Image (C : Coins) return String is
      S : constant String := Coins'Image (C);
   begin
      return (if S (S'First) = ' ' then S (S'First + 1 .. S'Last) else S);
   end Money_Image;

   function Next_Random (W : in out World) return Unsigned_32 is
      X : Unsigned_32 := W.Random;
   begin
      X := X xor Shift_Left (X, 13);
      X := X xor Shift_Right (X, 17);
      X := X xor Shift_Left (X, 5);
      W.Random := X;
      return X;
   end Next_Random;

   function Below (W : in out World; N : Positive) return Natural is (Natural (Next_Random (W) mod Unsigned_32 (N)));

   function "+" (L, R : Point) return Point is ((L.X + R.X, L.Y + R.Y));

   NEIGHBOURS : constant array (1 .. 8) of Point :=
     [(-1, -1), (0, -1), (1, -1), (-1, 0), (1, 0), (-1, 1), (0, 1), (1, 1)];

   function Walkable (W : World; P : Point) return Boolean is
     (In_Map (P) and then W.Tiles (P.X, P.Y).Ground not in Rock | Water
      and then W.Tiles (P.X, P.Y).Built not in Building_Kind);

   --  The cost of stepping From one cell To a neighbour, or -1: roads are twice as quick as grass, woods three times
   --  slower, and no one cuts a corner past something solid.
   function Step_Cost (W : World; From, To : Point) return Integer is
      T    : Tile renames W.Tiles (To.X, To.Y);
      Base : Integer;
   begin
      if not Walkable (W, To) then
         return -1;
      end if;
      Base := (if T.Built = Road then 5 elsif T.Ground = Forest then 30 else 10);
      if From.X /= To.X and then From.Y /= To.Y then
         if not Walkable (W, (To.X, From.Y)) or else not Walkable (W, (From.X, To.Y)) then
            return -1;
         end if;
         return Base * 14 / 10;
      end if;
      return Base;
   end Step_Cost;

   ----------------
   -- Flow fields --
   ----------------

   --  A binary heap of cells by cost, in fixed arrays: every cell can be pushed once per neighbour at most.
   HEAP_SIZE : constant := WIDTH * HEIGHT * 8;

   type Heap_Entry is record
      Cost : Integer;
      P    : Point;
   end record;

   type Heap_Array is array (1 .. HEAP_SIZE) of Heap_Entry;

   --  Walking cost from every cell to the nearest cell beside building B; a building's own cell gets its cheapest
   --  neighbour's cost, so the field also gives distances between buildings.
   procedure Compute_Field (W : World; B : Building; Field : out Distance_Map) is
      Heap : Heap_Array;
      Size : Natural := 0;

      procedure Push (Cost : Integer; P : Point) is
         I : Positive;
         T : Heap_Entry;
      begin
         Size := Size + 1;
         Heap (Size) := (Cost, P);
         I := Size;
         while I > 1 and then Heap (I).Cost < Heap (I / 2).Cost loop
            T := Heap (I);
            Heap (I) := Heap (I / 2);
            Heap (I / 2) := T;
            I := I / 2;
         end loop;
      end Push;

      function Pop return Heap_Entry is
         Top   : constant Heap_Entry := Heap (1);
         I     : Positive := 1;
         Least : Positive;
         T     : Heap_Entry;
      begin
         Heap (1) := Heap (Size);
         Size := Size - 1;
         loop
            Least := I;
            if 2 * I <= Size and then Heap (2 * I).Cost < Heap (Least).Cost then
               Least := 2 * I;
            end if;
            if 2 * I + 1 <= Size and then Heap (2 * I + 1).Cost < Heap (Least).Cost then
               Least := 2 * I + 1;
            end if;
            exit when Least = I;
            T := Heap (I);
            Heap (I) := Heap (Least);
            Heap (Least) := T;
            I := Least;
         end loop;
         return Top;
      end Pop;

      E : Heap_Entry;
   begin
      Field := [others => [others => UNREACHABLE]];
      for D of NEIGHBOURS loop
         declare
            P : constant Point := B.Pos + D;
         begin
            if Walkable (W, P) and then Step_Cost (W, B.Pos, P) >= 0 then
               Field (P.X, P.Y) := 0;
               Push (0, P);
            end if;
         end;
      end loop;
      while Size > 0 loop
         E := Pop;
         if E.Cost <= Field (E.P.X, E.P.Y) then
            for D of NEIGHBOURS loop
               declare
                  Prev : constant Point := E.P + D;  --  a cell that could step onto E.P
               begin
                  if In_Map (Prev) and then Walkable (W, Prev) then
                     declare
                        Cost : constant Integer := Step_Cost (W, Prev, E.P);
                     begin
                        if Cost >= 0 and then E.Cost + Cost < Field (Prev.X, Prev.Y) then
                           Field (Prev.X, Prev.Y) := E.Cost + Cost;
                           Push (E.Cost + Cost, Prev);
                        end if;
                     end;
                  end if;
               end;
            end loop;
         end if;
      end loop;
      for Other of W.Buildings loop
         if Other.Alive then
            declare
               Best : Integer := UNREACHABLE;
            begin
               for D of NEIGHBOURS loop
                  declare
                     P : constant Point := Other.Pos + D;
                  begin
                     if In_Map (P) and then Walkable (W, P) then
                        Best := Integer'Min (Best, Field (P.X, P.Y));
                     end if;
                  end;
               end loop;
               Field (Other.Pos.X, Other.Pos.Y) := Best;
            end;
         end if;
      end loop;
   end Compute_Field;

   --  Building I's field, computed again if walking costs changed since.
   function Field (W : in out World; I : Positive) return Distance_Access is
      B : Building renames W.Buildings (I);
   begin
      if B.Field = null then
         B.Field := new Distance_Map;
      end if;
      if B.Field_Of /= W.Map_Version then
         Compute_Field (W, W.Buildings.Element (I), B.Field.all);
         B.Field_Of := W.Map_Version;
      end if;
      return B.Field;
   end Field;

   procedure Free_Field is new Ada.Unchecked_Deallocation (Distance_Map, Distance_Access);

   ---------------
   -- The world --
   ---------------

   --  Value noise: random values on a coarse lattice, blended smoothly in between.
   type Lattice is array (0 .. WIDTH / 4 + 1, 0 .. HEIGHT / 4 + 1) of Float;

   function Noise (L : Lattice; X, Y : Natural; Scale : Positive) return Float is
      FX : constant Float := Float (X) / Float (Scale);
      FY : constant Float := Float (Y) / Float (Scale);
      IX : constant Natural := Natural (Float'Floor (FX));
      IY : constant Natural := Natural (Float'Floor (FY));
      TX : constant Float := FX - Float (IX);
      TY : constant Float := FY - Float (IY);
      SX : constant Float := TX * TX * (3.0 - 2.0 * TX);
      SY : constant Float := TY * TY * (3.0 - 2.0 * TY);
      Top    : constant Float := L (IX, IY) + (L (IX + 1, IY) - L (IX, IY)) * SX;
      Bottom : constant Float := L (IX, IY + 1) + (L (IX + 1, IY + 1) - L (IX, IY + 1)) * SX;
   begin
      return Top + (Bottom - Top) * SY;
   end Noise;

   procedure Generate (W : in out World) is
      Woods, Stone, Lakes : Lattice;

      procedure Fill (L : out Lattice) is
      begin
         for V of L loop
            V := Float (Next_Random (W) mod 10_000) / 10_000.0;
         end loop;
      end Fill;

      procedure Set (P : Point; Ground : Terrain) is
      begin
         if In_Map (P) then
            W.Tiles (P.X, P.Y).Ground := Ground;
            W.Tiles (P.X, P.Y).Amount := (case Ground is when Forest => TREE_LOGS, when Ore_Vein => VEIN_ORE,
                                                       when others => 0);
         end if;
      end Set;

      procedure Vein (Centre : Point) is
      begin
         for DY in -1 .. 1 loop
            for DX in -1 .. 1 loop
               Set (Centre + (DX, DY), Ore_Vein);
            end loop;
         end loop;
      end Vein;
   begin
      Fill (Woods);
      Fill (Stone);
      Fill (Lakes);
      for Y in 0 .. HEIGHT - 1 loop
         for X in 0 .. WIDTH - 1 loop
            if Noise (Lakes, X, Y, 6) > 0.78 then
               Set ((X, Y), Water);
            elsif Noise (Stone, X, Y, 4) > 0.8 then
               Set ((X, Y), Rock);
            elsif Noise (Woods, X, Y, 5) > 0.62 then
               Set ((X, Y), Forest);
            end if;
         end loop;
      end loop;
      for Unused in 1 .. 5 loop
         Vein ((Below (W, WIDTH - 4) + 2, Below (W, HEIGHT - 4) + 2));
      end loop;
      --  The open middle, its wood and its vein.
      for Y in 12 .. 28 loop
         for X in 18 .. 46 loop
            Set ((X, Y), (if X in 21 .. 24 and then Y in 15 .. 25 then Forest else Grass));
         end loop;
      end loop;
      Vein ((41, 20));
   end Generate;

   function New_World (Seed : Unsigned_32) return World_Access is
      W : constant World_Access := new World;
   begin
      W.Seed := Seed;
      W.Random := (if Seed = 0 then 16#9E37_79B9# else Seed);
      Generate (W.all);
      return W;
   end New_World;

   procedure Free (W : in out World_Access) is
      procedure Free_World is new Ada.Unchecked_Deallocation (World, World_Access);
   begin
      if W /= null then
         for B of W.Buildings loop
            Free_Field (B.Field);
         end loop;
         Free_World (W);
      end if;
   end Free;

   function Money (W : World) return Coins is (Balance (START_MONEY, W.Books));

   ------------
   -- Workers --
   ------------

   --  Stop a worker's job and hand back what it had reserved; it keeps any cargo, looking for somewhere to take it.
   procedure Cancel (W : in out World; H : in out Hauler) is
   begin
      if H.State = Fetching and then H.Source /= 0 and then W.Buildings (H.Source).Alive then
         W.Buildings (H.Source).Reserved_Out (H.Cargo) := W.Buildings (H.Source).Reserved_Out (H.Cargo) - 1;
      end if;
      if H.State /= Idle and then H.Target /= 0 and then W.Buildings (H.Target).Alive then
         W.Buildings (H.Target).Reserved_In (H.Cargo) := W.Buildings (H.Target).Reserved_In (H.Cargo) - 1;
      end if;
      H.State := Idle;
      H.Source := 0;
      H.Target := 0;
      H.Wait := RETRY_TICKS;
   end Cancel;

   --  How many of G building B can hand over: a producer's output, or what a stockpile holds.
   function Supply (B : Building; G : Good) return Natural is
     (if not B.Alive then 0
      elsif B.Kind in Producer then Amount (B.Output, G) - B.Reserved_Out (G)
      elsif B.Kind = Stockpile then Amount (B.Input, G) - B.Reserved_Out (G)
      else 0);

   --  Whether B will take another G, counting what is already on its way.
   function Wants (B : Building; G : Good) return Boolean is
     (B.Alive and then (B.Kind = Market
                        or else (B.Kind in Factory | Stockpile
                                 and then Room (B.Input, G) > B.Reserved_In (G))));

   --  Factories first, then tools to market, then the stockpile; raw goods are sold only when nothing else takes them.
   PRIORITY_WEIGHT : constant := 400;  --  one point of priority is worth 40 cells of grass

   --  The best job for an idle worker: fetch from Source and deliver to Target, or, if it is already carrying
   --  something, just a Target. Each building is read once into local tables: this loop is the hot one.
   procedure Assign (W : in out World; H : in out Hauler) is
      Last : constant Natural := W.Buildings.Last_Index;

      type Good_Table is array (1 .. Last, Good) of Boolean;
      type Supply_Table is array (1 .. Last, Good) of Natural;
      type Field_Table is array (1 .. Last) of Distance_Access;
      type Kind_Table is array (1 .. Last) of Building_Kind;
      type Point_Table is array (1 .. Last) of Point;

      Want   : Good_Table;
      Have   : Supply_Table;
      Fields : Field_Table := [others => null];
      Kinds  : Kind_Table;
      Places : Point_Table;

      function Map (I : Positive) return Distance_Access is
      begin
         if Fields (I) = null then
            Fields (I) := Field (W, I);
         end if;
         return Fields (I);
      end Map;

      function Rank (I : Positive; G : Good) return Natural is
        (case Kinds (I) is
            when Factory   => 30,
            when Market    => (if G = Tool then 25 else 5),
            when Stockpile => 10,
            when others    => 0);

      Best_Score  : Integer := Integer'First;
      Best_Source : Natural := 0;
      Best_Target : Natural := 0;
      Best_Good   : Good := Log;
   begin
      for I in 1 .. Last loop
         declare
            B : constant Building := W.Buildings.Element (I);
         begin
            Kinds (I) := B.Kind;
            Places (I) := B.Pos;
            for G in Good loop
               Want (I, G) := Wants (B, G);
               Have (I, G) := Supply (B, G);
            end loop;
         end;
      end loop;
      if H.Loaded then
         for D in 1 .. Last loop
            if Want (D, H.Cargo) then
               declare
                  Far   : constant Integer := Map (D) (H.Pos.X, H.Pos.Y);
                  Score : constant Integer := Rank (D, H.Cargo) * PRIORITY_WEIGHT - Far;
               begin
                  if Far < UNREACHABLE and then Score > Best_Score then
                     Best_Score := Score;
                     Best_Target := D;
                  end if;
               end;
            end if;
         end loop;
         if Best_Target /= 0 then
            W.Buildings (Best_Target).Reserved_In (H.Cargo) := W.Buildings (Best_Target).Reserved_In (H.Cargo) + 1;
            H.State := Delivering;
            H.Target := Best_Target;
         else
            H.Wait := RETRY_TICKS;
         end if;
         return;
      end if;
      for S in 1 .. Last loop
         for G in Good loop
            if Have (S, G) > 0 then
               declare
                  To_Source : constant Integer := Map (S) (H.Pos.X, H.Pos.Y);
               begin
                  if To_Source < UNREACHABLE then
                     for D in 1 .. Last loop
                        if D /= S and then Want (D, G)
                          and then not (Kinds (S) = Stockpile and then Kinds (D) in Stockpile | Market)
                        then
                           declare
                              Onward : constant Integer := Map (D) (Places (S).X, Places (S).Y);
                              Score  : constant Integer := Rank (D, G) * PRIORITY_WEIGHT - To_Source - Onward;
                           begin
                              if Onward < UNREACHABLE and then Score > Best_Score then
                                 Best_Score := Score;
                                 Best_Source := S;
                                 Best_Target := D;
                                 Best_Good := G;
                              end if;
                           end;
                        end if;
                     end loop;
                  end if;
               end;
            end if;
         end loop;
      end loop;
      if Best_Source = 0 then
         H.Wait := RETRY_TICKS;
         return;
      end if;
      W.Buildings (Best_Source).Reserved_Out (Best_Good) := W.Buildings (Best_Source).Reserved_Out (Best_Good) + 1;
      W.Buildings (Best_Target).Reserved_In (Best_Good) := W.Buildings (Best_Target).Reserved_In (Best_Good) + 1;
      H.State := Fetching;
      H.Source := Best_Source;
      H.Target := Best_Target;
      H.Cargo := Best_Good;
   end Assign;

   --  Sell G at the market, or put it in B's input: B must want it.
   procedure Receive (W : in out World; B : in out Building; G : Good) is
      Income : Coins;
   begin
      if B.Kind = Market then
         Sell (W.Market_Prices, G, Income);
         W.Books.Income := W.Books.Income + Income;
         W.Sales (G) := W.Sales (G) + 1;
      else
         Put (B.Input, G);
      end if;
   end Receive;

   --  Walk one cell downhill on Field, or give up if there is no way.
   function Walk (W : World; H : in out Hauler; Map : Distance_Map) return Boolean is
      Best      : Point := H.Pos;
      Best_Cost : Integer := Map (H.Pos.X, H.Pos.Y);
      Cost      : Integer;
   begin
      for D of NEIGHBOURS loop
         declare
            Q : constant Point := H.Pos + D;
         begin
            if In_Map (Q) and then Map (Q.X, Q.Y) < Best_Cost then
               Cost := Step_Cost (W, H.Pos, Q);
               if Cost >= 0 then
                  Best := Q;
                  Best_Cost := Map (Q.X, Q.Y);
               end if;
            end if;
         end;
      end loop;
      if Best = H.Pos then
         return False;
      end if;
      H.Next := Best;
      H.Span := Step_Cost (W, H.Pos, Best);
      H.Left := H.Span;
      return True;
   end Walk;

   procedure Move_Worker (W : in out World; H : in out Hauler) is
   begin
      if H.Left > 0 then
         H.Left := H.Left - 1;
         if H.Left = 0 then
            H.Pos := H.Next;
         end if;
         return;
      end if;
      if not Walkable (W, H.Pos) then  --  something was built where it stood: step aside
         for D of NEIGHBOURS loop
            if Walkable (W, H.Pos + D) then
               H.Pos := H.Pos + D;
               exit;
            end if;
         end loop;
         H.Next := H.Pos;
      end if;
      case H.State is
         when Idle =>
            if H.Wait > 0 then
               H.Wait := H.Wait - 1;
            else
               Assign (W, H);
            end if;
         when Fetching | Delivering =>
            declare
               Goal : constant Positive := (if H.State = Fetching then H.Source else H.Target);
               Map  : constant Distance_Access := Field (W, Goal);
            begin
               if Map (H.Pos.X, H.Pos.Y) >= UNREACHABLE then
                  Cancel (W, H);
               elsif Map (H.Pos.X, H.Pos.Y) > 0 then
                  if not Walk (W, H, Map.all) then
                     Cancel (W, H);
                  end if;
               elsif H.State = Fetching then
                  declare
                     B : Building := W.Buildings.Element (H.Source);
                  begin
                     B.Reserved_Out (H.Cargo) := B.Reserved_Out (H.Cargo) - 1;
                     if B.Kind = Stockpile then
                        Take (B.Input, H.Cargo);
                     else
                        Take (B.Output, H.Cargo);
                     end if;
                     W.Buildings.Replace_Element (H.Source, B);
                     H.Loaded := True;
                     H.State := Delivering;
                  end;
               else
                  declare
                     B : Building := W.Buildings.Element (H.Target);
                  begin
                     B.Reserved_In (H.Cargo) := B.Reserved_In (H.Cargo) - 1;
                     Receive (W, B, H.Cargo);
                     W.Buildings.Replace_Element (H.Target, B);
                     H.Loaded := False;
                     H.State := Idle;
                     H.Target := 0;
                  end;
               end if;
            end;
      end case;
   end Move_Worker;

   ----------------
   -- Production --
   ----------------

   --  Take one unit from the nearest tree (or vein) within Radius of P, if any is left.
   function Harvest (W : in out World; P : Point; Radius : Natural; From : Terrain) return Boolean is
   begin
      for DY in -Radius .. Radius loop
         for DX in -Radius .. Radius loop
            declare
               Q : constant Point := P + (DX, DY);
            begin
               if In_Map (Q) and then W.Tiles (Q.X, Q.Y).Ground = From and then W.Tiles (Q.X, Q.Y).Amount > 0
                 and then (From = Ore_Vein or else W.Tiles (Q.X, Q.Y).Built = Nothing)
               then
                  declare
                     T : Tile renames W.Tiles (Q.X, Q.Y);
                  begin
                     T.Amount := T.Amount - 1;
                     if T.Amount = 0 then
                        if From = Forest then
                           T.Ground := Stump;
                           T.Regrow := REGROW_TICKS;
                        elsif T.Built /= Mine then
                           T.Ground := Grass;
                        end if;
                        T.Changed := True;
                        if From = Forest then
                           W.Map_Version := W.Map_Version + 1;  --  a stump is quicker to cross than a tree
                        end if;
                     end if;
                  end;
                  return True;
               end if;
            end;
         end loop;
      end loop;
      return False;
   end Harvest;

   function Resource_Left (W : World; P : Point; Radius : Natural; From : Terrain) return Boolean is
     (for some DY in -Radius .. Radius =>
        (for some DX in -Radius .. Radius =>
           In_Map ((P.X + DX, P.Y + DY)) and then W.Tiles (P.X + DX, P.Y + DY).Ground = From
           and then W.Tiles (P.X + DX, P.Y + DY).Amount > 0
           and then (From = Ore_Vein or else W.Tiles (P.X + DX, P.Y + DY).Built = Nothing)));

   function Has_Room (S : Store; Goods : Counts) return Boolean is
     ((for all G in Good => Room (S, G) >= Goods (G)) and then Total (S) + Total (Goods) <= Capacity (S));

   procedure Produce (W : in out World; B : in out Building) is
      R : Recipe renames RECIPES (B.Kind);
   begin
      if B.Work > 0 then
         B.Work := B.Work - 1;
         if B.Work = 0 then
            case B.Kind is
               when Lumber_Camp =>
                  if not Harvest (W, B.Pos, 3, Forest) then
                     return;
                  end if;
               when Mine =>
                  if not Harvest (W, B.Pos, 1, Ore_Vein) then
                     return;
                  end if;
               when others =>
                  null;
            end case;
            for G in Good loop
               if R.Makes (G) > 0 then
                  Put (B.Output, G, R.Makes (G));
                  W.Made (G) := W.Made (G) + R.Makes (G);
               end if;
            end loop;
         end if;
         return;
      end if;
      if not Has_Room (B.Output, R.Makes) or else not (for all G in Good => Amount (B.Input, G) >= R.Needs (G)) then
         return;
      end if;
      case B.Kind is
         when Lumber_Camp =>
            if not Resource_Left (W, B.Pos, 3, Forest) then
               return;
            end if;
         when Mine =>
            if not Resource_Left (W, B.Pos, 1, Ore_Vein) then
               return;
            end if;
         when others =>
            null;
      end case;
      for G in Good loop
         if R.Needs (G) > 0 then
            Take (B.Input, G, R.Needs (G));
            W.Used (G) := W.Used (G) + R.Needs (G);
         end if;
      end loop;
      B.Work := R.Ticks;
   end Produce;

   --  A producer puts one finished good on a belt leading away from it, if there is an empty one.
   procedure Load_Belts (W : in out World; B : in out Building) is
   begin
      for D in Direction loop
         declare
            P : constant Point := B.Pos + OFFSET (D);
         begin
            if In_Map (P) and then W.Tiles (P.X, P.Y).Built = Belt and then W.Tiles (P.X, P.Y).Facing = D
              and then not W.Tiles (P.X, P.Y).Loaded
            then
               for G in Good loop
                  if Supply (B, G) > 0 then
                     Take (B.Output, G);
                     W.Tiles (P.X, P.Y).Loaded := True;
                     W.Tiles (P.X, P.Y).Item := G;
                     W.Tiles (P.X, P.Y).Carried := 0;
                     W.Tiles (P.X, P.Y).Moved_At := W.Now;
                     return;
                  end if;
               end loop;
            end if;
         end;
      end loop;
   end Load_Belts;

   procedure Run_Belts (W : in out World) is
   begin
      for Y in 0 .. HEIGHT - 1 loop
         for X in 0 .. WIDTH - 1 loop
            declare
               T : Tile renames W.Tiles (X, Y);
            begin
               if T.Built = Belt and then T.Loaded and then T.Moved_At /= W.Now then
                  T.Carried := Natural'Min (BELT_TICKS, T.Carried + 1);
                  if T.Carried = BELT_TICKS then
                     declare
                        P : constant Point := (X + OFFSET (T.Facing).X, Y + OFFSET (T.Facing).Y);
                     begin
                        if In_Map (P) then
                           declare
                              Next : Tile renames W.Tiles (P.X, P.Y);
                           begin
                              if Next.Built = Belt and then not Next.Loaded then
                                 Next.Loaded := True;
                                 Next.Item := T.Item;
                                 Next.Carried := 0;
                                 Next.Moved_At := W.Now;
                                 T.Loaded := False;
                              elsif Next.Built in Building_Kind and then Wants (W.Buildings.Element (Next.Site), T.Item)
                              then
                                 declare
                                    B : Building := W.Buildings.Element (Next.Site);
                                 begin
                                    Receive (W, B, T.Item);
                                    W.Buildings.Replace_Element (Next.Site, B);
                                 end;
                                 W.Belt_Delivered := W.Belt_Delivered + 1;
                                 T.Loaded := False;
                              end if;
                           end;
                        end if;
                     end;
                  end if;
               end if;
            end;
         end loop;
      end loop;
   end Run_Belts;

   procedure Step (W : in out World) is
   begin
      W.Now := W.Now + 1;
      for Y in 0 .. HEIGHT - 1 loop
         for X in 0 .. WIDTH - 1 loop
            declare
               T : Tile renames W.Tiles (X, Y);
            begin
               if T.Ground = Stump and then T.Regrow > 0 then
                  T.Regrow := T.Regrow - 1;
                  if T.Regrow = 0 and then T.Built = Nothing then
                     T.Ground := Forest;
                     T.Amount := TREE_LOGS;
                     T.Changed := True;
                     W.Map_Version := W.Map_Version + 1;
                  end if;
               end if;
            end;
         end loop;
      end loop;
      --  Buildings and workers are copied out, changed and put back: a reference into a vector would alias W.
      for I in 1 .. W.Buildings.Last_Index loop
         declare
            B : Building := W.Buildings.Element (I);
         begin
            if B.Alive then
               Produce (W, B);
               if B.Kind in Producer then
                  Load_Belts (W, B);
               end if;
               W.Buildings.Replace_Element (I, B);
            end if;
         end;
      end loop;
      Run_Belts (W);
      for I in 1 .. W.Workers.Last_Index loop
         declare
            H : Hauler := W.Workers.Element (I);
         begin
            Move_Worker (W, H);
            W.Workers.Replace_Element (I, H);
         end;
      end loop;
      if W.Now mod WAGE_TICKS = 0 then
         W.Books.Wages := W.Books.Wages + WAGE * Integer (W.Workers.Length);
      end if;
      if W.Now mod RECOVER_TICKS = 0 then
         Recover (W.Market_Prices);
      end if;
   end Step;

   ------------
   -- Orders --
   ------------

   function Has_Access (W : World; P : Point) return Boolean is
     (for some D of NEIGHBOURS => Walkable (W, P + D) and then Step_Cost (W, P, P + D) >= 0);

   function Build (W : in out World; Kind : Structure; Cell : Point; Facing : Direction := East) return Build_Result is
   begin
      if not In_Map (Cell) then
         return Out_Of_Bounds;
      end if;
      declare
         T : Tile renames W.Tiles (Cell.X, Cell.Y);
      begin
         if T.Built /= Nothing then
            return Occupied;
         elsif (if Kind = Mine then T.Ground /= Ore_Vein else T.Ground not in Grass | Stump) then
            return Wrong_Ground;
         elsif COSTS (Kind) > Money (W) then
            return No_Money;
         elsif Kind in Building_Kind and then not Has_Access (W, Cell) then
            return No_Access;
         end if;
         W.Books.Spent := W.Books.Spent + COSTS (Kind);
         if T.Ground = Stump then
            T.Ground := Grass;
            T.Regrow := 0;
         end if;
         T.Built := Kind;
         T.Facing := Facing;
         T.Changed := True;
         if Kind /= Belt then
            W.Map_Version := W.Map_Version + 1;
         end if;
         if Kind in Building_Kind then
            W.Buildings.Append (New_Building (Kind, Cell));
            T.Site := W.Buildings.Last_Index;
            if Kind = House then
               for D of NEIGHBOURS loop
                  if Walkable (W, Cell + D) then
                     for Unused in 1 .. WORKERS_PER_HOUSE loop
                        W.Workers.Append (Hauler'(Pos => Cell + D, Next => Cell + D, Home => T.Site, others => <>));
                     end loop;
                     exit;
                  end if;
               end loop;
            end if;
         end if;
      end;
      return Built;
   end Build;

   function Demolish (W : in out World; Cell : Point) return Boolean is
   begin
      if not In_Map (Cell) or else W.Tiles (Cell.X, Cell.Y).Built = Nothing then
         return False;
      end if;
      declare
         T    : Tile renames W.Tiles (Cell.X, Cell.Y);
         Kind : constant Structure := T.Built;
      begin
         if Kind in Building_Kind then
            declare
               Site : constant Positive := T.Site;
               I    : Positive := 1;
            begin
               while I <= W.Workers.Last_Index loop
                  declare
                     H : Hauler := W.Workers.Element (I);
                  begin
                     if H.Source = Site or else H.Target = Site or else H.Home = Site then
                        Cancel (W, H);
                     end if;
                     if H.Home = Site then
                        if H.Loaded then
                           W.Losses (H.Cargo) := W.Losses (H.Cargo) + 1;
                        end if;
                        W.Workers.Delete (I);
                     else
                        W.Workers.Replace_Element (I, H);
                        I := I + 1;
                     end if;
                  end;
               end loop;
               declare
                  B : Building renames W.Buildings (Site);
               begin
                  Empty (B.Input, W.Losses);
                  Empty (B.Output, W.Losses);
                  Free_Field (B.Field);
                  B.Alive := False;
               end;
               T.Site := 0;
            end;
         end if;
         if Kind = Belt and then T.Loaded then
            W.Losses (T.Item) := W.Losses (T.Item) + 1;
            T.Loaded := False;
         end if;
         T.Built := Nothing;
         T.Changed := True;
         if Kind /= Belt then
            W.Map_Version := W.Map_Version + 1;
         end if;
         W.Books.Refunds := W.Books.Refunds + COSTS (Kind) / 2;
      end;
      return True;
   end Demolish;

   -------------
   -- Queries --
   -------------

   function Tick (W : World) return Natural is (W.Now);
   function Accounts (W : World) return Ledger is (W.Books);
   function Prices (W : World) return Price_List is (W.Market_Prices.Prices);
   function Ground (W : World; Cell : Point) return Terrain is (W.Tiles (Cell.X, Cell.Y).Ground);
   function Built (W : World; Cell : Point) return Structure is (W.Tiles (Cell.X, Cell.Y).Built);
   function Facing (W : World; Cell : Point) return Direction is (W.Tiles (Cell.X, Cell.Y).Facing);

   function Has_Item (W : World; Cell : Point; Item : out Good) return Boolean is
   begin
      Item := W.Tiles (Cell.X, Cell.Y).Item;
      return W.Tiles (Cell.X, Cell.Y).Built = Belt and then W.Tiles (Cell.X, Cell.Y).Loaded;
   end Has_Item;

   function Progress (W : World; Cell : Point) return Float is
      T : Tile renames W.Tiles (Cell.X, Cell.Y);
   begin
      if T.Built not in Producer or else W.Buildings.Element (T.Site).Work = 0 then
         return 0.0;
      end if;
      return 1.0 - Float (W.Buildings.Element (T.Site).Work) / Float (RECIPES (T.Built).Ticks);
   end Progress;

   function Worker_Count (W : World) return Natural is (Natural (W.Workers.Length));

   procedure Worker (W : World; I : Positive; X, Y : out Float; Loaded : out Boolean; Cargo : out Good) is
      H : constant Hauler := W.Workers.Element (I);
      T : constant Float := (if H.Span = 0 then 0.0 else 1.0 - Float (H.Left) / Float (H.Span));
   begin
      X := Float (H.Pos.X) + Float (H.Next.X - H.Pos.X) * T;
      Y := Float (H.Pos.Y) + Float (H.Next.Y - H.Pos.Y) * T;
      Loaded := H.Loaded;
      Cargo := H.Cargo;
   end Worker;

   function Produced (W : World) return Counts is (W.Made);
   function Consumed (W : World) return Counts is (W.Used);
   function Sold (W : World) return Counts is (W.Sales);
   function Lost (W : World) return Counts is (W.Losses);
   function Belt_Deliveries (W : World) return Natural is (W.Belt_Delivered);

   function In_World (W : World) return Counts is
      Result : Counts := NONE;
   begin
      for B of W.Buildings loop
         if B.Alive then
            for G in Good loop
               Result (G) := Result (G) + Amount (B.Input, G) + Amount (B.Output, G);
            end loop;
         end if;
      end loop;
      for T of W.Tiles loop
         if T.Built = Belt and then T.Loaded then
            Result (T.Item) := Result (T.Item) + 1;
         end if;
      end loop;
      for H of W.Workers loop
         if H.Loaded then
            Result (H.Cargo) := Result (H.Cargo) + 1;
         end if;
      end loop;
      return Result;
   end In_World;

   function Ground_Amount (W : World; P : Point) return Natural is
      Sum : Natural := 0;
   begin
      for DY in -1 .. 1 loop
         for DX in -1 .. 1 loop
            if In_Map ((P.X + DX, P.Y + DY)) and then W.Tiles (P.X + DX, P.Y + DY).Ground = Ore_Vein then
               Sum := Sum + W.Tiles (P.X + DX, P.Y + DY).Amount;
            end if;
         end loop;
      end loop;
      return Sum;
   end Ground_Amount;

   function Name (S : Structure) return String is
     (case S is
         when Nothing     => "",
         when Road        => "Road",
         when Belt        => "Belt",
         when Lumber_Camp => "Lumber camp",
         when Mine        => "Mine",
         when Sawmill     => "Sawmill",
         when Smelter     => "Smelter",
         when Workshop    => "Workshop",
         when Market      => "Market",
         when Stockpile   => "Stockpile",
         when House       => "House");

   function Name (G : Good) return String is
     (case G is when Log => "log", when Ore => "ore", when Plank => "plank", when Iron => "iron", when Tool => "tool");

   function Listing (C : Counts) return String is
      Text : Unbounded_String;
   begin
      for G in Good loop
         if C (G) > 0 then
            Append (Text, (if Length (Text) > 0 then ", " else "") & Img (C (G)) & " " & Name (G));
         end if;
      end loop;
      return (if Length (Text) = 0 then "nothing" else To_String (Text));
   end Listing;

   function Describe (W : World; Cell : Point) return String is
      T : Tile renames W.Tiles (Cell.X, Cell.Y);
      Ground_Text : constant String :=
        (case T.Ground is
            when Grass    => "Grass",
            when Forest   => "Woods, " & Img (T.Amount) & " logs",
            when Stump    => "Stumps, regrowing",
            when Ore_Vein => "Ore vein, " & Img (T.Amount) & " ore",
            when Rock     => "Rock",
            when Water    => "Water");
   begin
      case T.Built is
         when Nothing =>
            return Ground_Text;
         when Road =>
            return "Road";
         when Belt =>
            return "Belt " & (case T.Facing is when North => "north", when East => "east", when South => "south",
                                                when West => "west")
              & (if T.Loaded then ", carrying " & Name (T.Item) else "");
         when Building_Kind =>
            declare
               B : constant Building := W.Buildings.Element (T.Site);
            begin
               case B.Kind is
                  when Market =>
                     return "Market: tool " & Money_Image (W.Market_Prices.Prices (Tool)) & ", iron "
                       & Money_Image (W.Market_Prices.Prices (Iron)) & ", plank "
                       & Money_Image (W.Market_Prices.Prices (Plank));
                  when House =>
                     return "House: home to" & Natural'Image (WORKERS_PER_HOUSE) & " workers";
                  when Stockpile =>
                     return "Stockpile: " & Listing (Contents (B.Input));
                  when Producer =>
                     return Name (B.Kind) & ": in " & Listing (Contents (B.Input)) & "; out "
                       & Listing (Contents (B.Output)) & (if B.Work > 0 then "; working" else "; idle")
                       & (if B.Kind = Mine then ", " & Img (Ground_Amount (W, B.Pos)) & " ore near" else "");
               end case;
            end;
      end case;
   end Describe;

   function Take_Changes (W : in out World) return Cell_List is
      Count : Natural := 0;
   begin
      for T of W.Tiles loop
         if T.Changed then
            Count := Count + 1;
         end if;
      end loop;
      declare
         Result : Cell_List (1 .. Count);
         I      : Natural := 0;
      begin
         for Y in 0 .. HEIGHT - 1 loop
            for X in 0 .. WIDTH - 1 loop
               if W.Tiles (X, Y).Changed then
                  I := I + 1;
                  Result (I) := (X, Y);
                  W.Tiles (X, Y).Changed := False;
               end if;
            end loop;
         end loop;
         return Result;
      end;
   end Take_Changes;

   --------------------
   -- Saving, loading --
   --------------------

   FORMAT : constant String := "COLONY 1";

   function Cents (C : Coins) return Long_Long_Integer is (Long_Long_Integer (C * 100));

   function Save (W : World) return String is
      Text : Unbounded_String := To_Unbounded_String (FORMAT & ASCII.LF);

      procedure Add_Big (N : Long_Long_Integer) is
      begin
         Append (Text, Img (N) & " ");
      end Add_Big;

      procedure Add (N : Integer) is
      begin
         Add_Big (Long_Long_Integer (N));
      end Add;

      procedure Add (C : Counts) is
      begin
         for N of C loop
            Add (N);
         end loop;
      end Add;

      procedure Line is
      begin
         Append (Text, ASCII.LF);
      end Line;
   begin
      Add_Big (Long_Long_Integer (W.Seed));
      Add_Big (Long_Long_Integer (W.Random));
      Add (W.Now);
      Line;
      Add_Big (Cents (W.Books.Spent));
      Add_Big (Cents (W.Books.Income));
      Add_Big (Cents (W.Books.Wages));
      Add_Big (Cents (W.Books.Refunds));
      for P of W.Market_Prices.Prices loop
         Add_Big (Cents (P));
      end loop;
      Line;
      Add (W.Made);
      Add (W.Used);
      Add (W.Sales);
      Add (W.Losses);
      Add (W.Belt_Delivered);
      Line;
      for Y in 0 .. HEIGHT - 1 loop
         for X in 0 .. WIDTH - 1 loop
            declare
               T : Tile renames W.Tiles (X, Y);
            begin
               Add (Terrain'Pos (T.Ground));
               Add (T.Amount);
               Add (T.Regrow);
               Add (Structure'Pos (T.Built));
               Add (Direction'Pos (T.Facing));
               Add (Boolean'Pos (T.Loaded));
               Add (Good'Pos (T.Item));
               Add (T.Carried);
               Add (T.Moved_At);
            end;
         end loop;
         Line;
      end loop;
      Add (Natural (W.Buildings.Length));
      Line;
      for B of W.Buildings loop
         Add (Structure'Pos (B.Kind));
         Add (B.Pos.X);
         Add (B.Pos.Y);
         Add (Boolean'Pos (B.Alive));
         Add (B.Work);
         Add (Contents (B.Input));
         Add (Contents (B.Output));
         Line;
      end loop;
      Add (Natural (W.Workers.Length));
      Line;
      for H of W.Workers loop
         Add (H.Pos.X);
         Add (H.Pos.Y);
         Add (H.Next.X);
         Add (H.Next.Y);
         Add (H.Left);
         Add (H.Span);
         Add (Worker_State'Pos (H.State));
         Add (H.Source);
         Add (H.Target);
         Add (Boolean'Pos (H.Loaded));
         Add (Good'Pos (H.Cargo));
         Add (H.Home);
         Add (H.Wait);
         Line;
      end loop;
      Append (Text, "END" & ASCII.LF);
      return To_String (Text);
   end Save;

   Bad_Save : exception;

   function Load (Text : String; Error : out Unbounded_String) return World_Access is
      Position : Natural := Text'First;
      W        : World_Access := new World;

      procedure Fail (Why : String) is
      begin
         raise Bad_Save with Why;
      end Fail;

      function Word return String is
         First : Natural;
      begin
         while Position <= Text'Last and then Text (Position) in ' ' | ASCII.LF | ASCII.CR | ASCII.HT loop
            Position := Position + 1;
         end loop;
         First := Position;
         while Position <= Text'Last and then Text (Position) not in ' ' | ASCII.LF | ASCII.CR | ASCII.HT loop
            Position := Position + 1;
         end loop;
         if First > Text'Last then
            Fail ("the save ends too soon");
         end if;
         return Text (First .. Position - 1);
      end Word;

      function Number (Low, High : Long_Long_Integer) return Long_Long_Integer is
         Item  : constant String := Word;
         Value : Long_Long_Integer;
      begin
         if Item'Length > 18 or else (for some C of Item => C not in '0' .. '9' | '-') then
            Fail ("""" & Item & """ is not a number");
         end if;
         Value := Long_Long_Integer'Value (Item);
         if Value not in Low .. High then
            Fail (Item & " is out of range");
         end if;
         return Value;
      end Number;

      function Int (Low, High : Integer) return Integer is
        (Integer (Number (Long_Long_Integer (Low), Long_Long_Integer (High))));

      MANY : constant := 1_000_000_000;

      function Money_Value return Coins is (Coins (Number (0, 1_000_000_000_000)) / 100);

      procedure Read (C : out Counts) is
      begin
         for N of C loop
            N := Int (0, MANY);
         end loop;
      end Read;

      function Flag return Boolean is (Int (0, 1) = 1);
   begin
      Error := Null_Unbounded_String;
      if Word & " " & Word /= FORMAT then
         Fail ("not a colony save");
      end if;
      W.Seed := Unsigned_32 (Number (0, Long_Long_Integer (Unsigned_32'Last)));
      W.Random := Unsigned_32 (Number (1, Long_Long_Integer (Unsigned_32'Last)));
      W.Now := Int (0, Integer'Last - 1);
      W.Books.Spent := Money_Value;
      W.Books.Income := Money_Value;
      W.Books.Wages := Money_Value;
      W.Books.Refunds := Money_Value;
      for P of W.Market_Prices.Prices loop
         P := Money_Value;
      end loop;
      Read (W.Made);
      Read (W.Used);
      Read (W.Sales);
      Read (W.Losses);
      W.Belt_Delivered := Int (0, MANY);
      for Y in 0 .. HEIGHT - 1 loop
         for X in 0 .. WIDTH - 1 loop
            declare
               T : Tile renames W.Tiles (X, Y);
            begin
               T.Ground := Terrain'Val (Int (0, Terrain'Pos (Terrain'Last)));
               T.Amount := Int (0, VEIN_ORE);
               T.Regrow := Int (0, REGROW_TICKS);
               T.Built := Structure'Val (Int (0, Structure'Pos (Structure'Last)));
               T.Facing := Direction'Val (Int (0, 3));
               T.Loaded := Flag;
               T.Item := Good'Val (Int (0, Good'Pos (Good'Last)));
               T.Carried := Int (0, BELT_TICKS);
               T.Moved_At := Int (0, Integer'Last - 1);
            end;
         end loop;
      end loop;
      declare
         Count : constant Natural := Int (0, WIDTH * HEIGHT * 4);
      begin
         for I in 1 .. Count loop
            declare
               Kind : constant Structure := Structure'Val (Int (Structure'Pos (Building_Kind'First),
                                                                Structure'Pos (Building_Kind'Last)));
               Pos  : constant Point := (Int (0, WIDTH - 1), Int (0, HEIGHT - 1));
               B    : Building := New_Building (Kind, Pos);
               Held : Counts;
            begin
               B.Alive := Flag;
               B.Work := Int (0, (if Kind in Producer then RECIPES (Kind).Ticks else 0));
               Read (Held);
               for G in Good loop
                  if Held (G) > 0 then
                     Put (B.Input, G, Held (G));  --  its precondition rejects more than the building can hold
                  end if;
               end loop;
               Read (Held);
               for G in Good loop
                  if Held (G) > 0 then
                     Put (B.Output, G, Held (G));
                  end if;
               end loop;
               if B.Alive then
                  if W.Tiles (Pos.X, Pos.Y).Built /= Kind or else W.Tiles (Pos.X, Pos.Y).Site /= 0 then
                     Fail ("building" & I'Image & " does not match the map");
                  end if;
                  W.Tiles (Pos.X, Pos.Y).Site := I;
               end if;
               W.Buildings.Append (B);
            end;
         end loop;
      end;
      for T of W.Tiles loop
         if T.Built in Building_Kind and then T.Site = 0 then
            Fail ("a building on the map is missing from the list");
         end if;
      end loop;
      declare
         Count : constant Natural := Int (0, WIDTH * HEIGHT * WORKERS_PER_HOUSE);
         Last  : constant Natural := W.Buildings.Last_Index;

         function Site (Allow_None : Boolean) return Natural is
            I : constant Natural := Int ((if Allow_None then 0 else 1), Last);
         begin
            if I /= 0 and then not W.Buildings (I).Alive then
               Fail ("a worker refers to a building that is gone");
            end if;
            return I;
         end Site;
      begin
         for Unused in 1 .. Count loop
            declare
               H : Hauler := (Home => 1, others => <>);
            begin
               H.Pos := (Int (0, WIDTH - 1), Int (0, HEIGHT - 1));
               H.Next := (Int (0, WIDTH - 1), Int (0, HEIGHT - 1));
               H.Left := Int (0, 42);
               H.Span := Int (0, 42);
               H.State := Worker_State'Val (Int (0, 2));
               H.Source := Site (Allow_None => True);
               H.Target := Site (Allow_None => True);
               H.Loaded := Flag;
               H.Cargo := Good'Val (Int (0, Good'Pos (Good'Last)));
               H.Home := Site (Allow_None => False);
               H.Wait := Int (0, RETRY_TICKS);
               if W.Buildings (H.Home).Kind /= House or else H.Left > H.Span
                 or else (H.State = Fetching and then (H.Source = 0 or else H.Target = 0 or else H.Loaded))
                 or else (H.State = Delivering and then (H.Target = 0 or else not H.Loaded))
               then
                  Fail ("a worker's job makes no sense");
               end if;
               --  Reservations follow from the jobs.
               if H.State = Fetching then
                  W.Buildings (H.Source).Reserved_Out (H.Cargo) := W.Buildings (H.Source).Reserved_Out (H.Cargo) + 1;
               end if;
               if H.State /= Idle then
                  W.Buildings (H.Target).Reserved_In (H.Cargo) := W.Buildings (H.Target).Reserved_In (H.Cargo) + 1;
               end if;
               W.Workers.Append (H);
            end;
         end loop;
      end;
      if Word /= "END" then
         Fail ("the save does not end where it should");
      end if;
      return W;
   exception
      when E : Bad_Save =>
         Error := To_Unbounded_String (Ada.Exceptions.Exception_Message (E));
         Free (W);
         return null;
      when Constraint_Error | Ada.Assertions.Assertion_Error =>
         Error := To_Unbounded_String ("the save holds impossible values");
         Free (W);
         return null;
   end Load;

end Colony_World;
