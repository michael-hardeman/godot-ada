with Ada.Characters.Handling;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Unchecked_Deallocation;
with System.Multiprocessors;
with Delve.FOV;

package body Delve.Rules is

   use Interfaces;
   use Delve.Random;

   --  Tuning, as in Delve.
   SIGHT_RADIUS      : constant := 30;
   STEALTH_RANGE     : constant := 14;   --  how far away an unaware monster can notice you
   WAKE_CHANCE       : constant := 10;   --  a sleeper in range wakes with probability 1 in this, each turn
   TRACKING_TURNS    : constant := 20;   --  how long a hunter follows your trail out of sight
   WANDERER_CHANCE   : constant := 500;  --  a wandering monster arrives with probability 1 in this, each turn
   FULL_REGEN_TICKS  : constant := 300 * NORMAL_SPEED;  --  from nothing to full health, whatever the maximum
   STOMACH_SIZE      : constant := 2150;
   START_NUTRITION   : constant := 1800;
   WEAK_AT           : constant := 150;
   FAINT_AT          : constant := 50;
   MAX_MESSAGES      : constant := 100;
   VISIBLE_THRESHOLD : constant := 45;   --  the light, in its brightest channel, needed to see by
   LIGHT_RADIUS      : constant := 9;    --  the player's light on depth 1
   LEVEL_CANDIDATES  : constant := 4;

   PLAYER_LIGHT : constant Color := RGB (255, 235, 200);
   AMULET_GLOW  : constant Color := RGB (180, 150, 40);

   TEXT_COLOR   : constant Color := RGB (200, 200, 200);
   PLAYER_HIT   : constant Color := RGB (230, 230, 230);
   PLAYER_HURT  : constant Color := RGB (230, 90, 90);
   MISS_COLOR   : constant Color := RGB (140, 140, 140);
   KILL_COLOR   : constant Color := RGB (240, 200, 90);
   MAGIC_COLOR  : constant Color := RGB (180, 140, 255);
   HUNGER_COLOR : constant Color := RGB (230, 180, 80);
   PICKUP_COLOR : constant Color := RGB (160, 200, 255);
   STATUS_ENDS  : constant Color := RGB (150, 170, 200);
   SCROLL_COLOR : constant Color := RGB (230, 225, 200);

   type Flavor is record
      Name  : Catalog.Name_Access;
      Color : Colors.Color;
   end record;

   function "+" (Text : String) return Catalog.Name_Access is (new String'(Text));

   POTION_FLAVORS : constant array (0 .. 9) of Flavor :=
     [(+"pink", RGB (240, 140, 190)), (+"turquoise", RGB (60, 210, 200)), (+"murky", RGB (120, 110, 80)),
      (+"crimson", RGB (200, 30, 50)), (+"golden", RGB (240, 200, 60)), (+"lavender", RGB (190, 160, 240)),
      (+"milky", RGB (235, 235, 220)), (+"orange", RGB (250, 140, 40)), (+"sky blue", RGB (120, 180, 250)),
      (+"black", RGB (70, 60, 80))];

   type Syllable is new String (1 .. 3);

   SCROLL_SYLLABLES : constant array (0 .. 19) of Syllable :=
     ["zim", "bla", "xor", "ung", "rha", "kel", "vos", "tam", "ish", "dro",
      "pel", "nok", "wum", "far", "eth", "qua", "lor", "sib", "mog", "yar"];

   STATUS_NAMES : constant array (Status) of Catalog.Name_Access :=
     [+"Hasted", +"Confused", +"Paralyzed", +"Telepathic", +"Hallucinating"];

   STATUS_ENDINGS : constant array (Status) of Catalog.Name_Access :=
     [+"You feel yourself slow down.", +"You feel less confused.", +"You can move again.",
      +"Your telepathy fades.", +"Everything looks normal again."];

   -------------
   -- Strings --
   -------------

   function Img (N : Long_Long_Integer) return String is
      S : constant String := Long_Long_Integer'Image (N);
   begin
      return (if N < 0 then S else S (S'First + 1 .. S'Last));
   end Img;

   function Img (N : Integer) return String is (Img (Long_Long_Integer (N)));

   function Capitalize (S : String) return String is
     (if S = "" then S else Ada.Characters.Handling.To_Upper (S (S'First)) & S (S'First + 1 .. S'Last));

   function With_Article (Name : String) return String is
   begin
      if Name = "" then
         return Name;
      elsif Name (Name'First) in 'A' .. 'Z' then
         return "the " & Name;
      elsif Name (Name'First) in 'a' | 'e' | 'i' | 'o' | 'u' then
         return "an " & Name;
      end if;
      return "a " & Name;
   end With_Article;

   function Name (A : Actor) return String is (Kind_Of (A).Name.all);

   --  "the rat", or "you".
   function The (A : Actor) return String is (if Is_Player (A) then "you" else "the " & Name (A));

   function Status_Name (S : Status) return String is (STATUS_NAMES (S).all);

   function Possessive (S : String) return String is (if S = "you" then "your" else S & "'s");

   --  "you miss" but "the rat misses".
   function Verb (A : Actor; Second, Third : String) return String is (if Is_Player (A) then Second else Third);

   function Explain (What : Outcome) return String is
     (case What is
         when Done           => "",
         when Game_Over      => "the game is over",
         when Blocked        => "the way is blocked",
         when No_Target      => "nothing there",
         when Need_Amulet    => "you can't leave the dungeon without the " & ITEMS (AMULET_ID).Name.all,
         when Need_Target    => "choose an item",
         when Not_Carrying   => "you aren't carrying that",
         when Cannot_Use     => "you can't use that",
         when Invalid_Target => "that won't work on that",
         when Pack_Full      => "your pack is too full to pick that up",
         when Nothing_Here   => "there is nothing here",
         when No_Room        => "there is already something there",
         when Cannot_Equip   => "you can't equip that",
         when Explored       => "explored this level",
         when No_Path        => "no known route",
         when Arrived        => "arrived",
         when Danger         => "not while enemies are hunting you");

   --------------
   -- Messages --
   --------------

   procedure Log (G : in out Game; Color : Colors.Color; Text : String) is
   begin
      if not G.Messages.Is_Empty and then G.Messages.Last_Element.Text = Text then
         declare
            Last : Message renames G.Messages (G.Messages.Last_Index);
         begin
            Last.Count := Last.Count + 1;
            Last.Tick := G.Now;
         end;
         return;
      end if;
      G.Messages.Append (Message'(To_Unbounded_String (Text), Color, G.Now, 1));
      if Natural (G.Messages.Length) > MAX_MESSAGES then
         G.Messages.Delete_First;
      end if;
   end Log;

   ----------------
   -- Containers --
   ----------------

   procedure Remove (V : in out Item_Vectors.Vector; It : Item_Access) is
      I : constant Item_Vectors.Extended_Index := V.Find_Index (It);
   begin
      if I /= Item_Vectors.No_Index then
         V.Delete (I);
      end if;
   end Remove;

   procedure Remove (V : in out Actor_Vectors.Vector; A : Actor_Access) is
      I : constant Actor_Vectors.Extended_Index := V.Find_Index (A);
   begin
      if I /= Actor_Vectors.No_Index then
         V.Delete (I);
      end if;
   end Remove;

   function Actor_At (G : Game; P : Point) return Actor_Access is
   begin
      for A_Index in 1 .. G.Actors.Last_Index loop
         declare
            A : constant Actor_Access := G.Actors.Element (A_Index);
         begin
            if A.Pos = P then
               return A;
            end if;
         end;
      end loop;
      return null;
   end Actor_At;

   function Item_At (G : Game; P : Point) return Item_Access is
   begin
      for It_Index in 1 .. G.Items.Last_Index loop
         declare
            It : constant Item_Access := G.Items.Element (It_Index);
         begin
            if It.Pos = P then
               return It;
            end if;
         end;
      end loop;
      return null;
   end Item_At;

   function Has_Amulet (G : Game) return Boolean is
   begin
      for It_Index in 1 .. G.Player.Pack.Last_Index loop
         declare
            It : constant Item_Access := G.Player.Pack.Element (It_Index);
         begin
            if It.Kind = AMULET_ID then
               return True;
            end if;
         end;
      end loop;
      return False;
   end Has_Amulet;

   ---------------------
   -- Actors and items --
   ---------------------

   function Spawn (G : in out Game; Kind : Monster_Id; Pos : Point) return Actor_Access is
      HP : constant Positive := MONSTERS (Kind).HP;
      A  : constant Actor_Access :=
        new Actor'(ID => G.Next_ID, Kind => Kind, Pos => Pos, HP => HP, Max_HP => HP, Next_Turn => G.Now,
                   Target => Pos, others => <>);
   begin
      G.Next_ID := G.Next_ID + 1;
      G.Actors.Append (A);
      G.Everything.Append (A);
      return A;
   end Spawn;

   procedure Spawn (G : in out Game; Kind : Monster_Id; Pos : Point) is
      Unused : constant Actor_Access := Spawn (G, Kind, Pos);
   begin
      null;
   end Spawn;

   function New_Item (G : in out Game; Kind : Item_Id) return Item_Access is
      It : constant Item_Access := new Item'(ID => G.Next_ID, Kind => Kind, Pos => (0, 0), others => <>);
   begin
      G.Next_ID := G.Next_ID + 1;
      G.All_Items.Append (It);
      return It;
   end New_Item;

   procedure Drop_Item (G : in out Game; It : Item_Access; P : Point) is
   begin
      It.Pos := P;
      It.Equipped := False;
      G.Items.Append (It);
   end Drop_Item;

   function Equipped (A : Actor; Of_Class : Item_Class) return Item_Access is
   begin
      for It_Index in 1 .. A.Pack.Last_Index loop
         declare
            It : constant Item_Access := A.Pack.Element (It_Index);
         begin
            if It.Equipped and then Class (It.all) = Of_Class then
               return It;
            end if;
         end;
      end loop;
      return null;
   end Equipped;

   function Weapon_Of (A : Actor) return Item_Access is (Equipped (A, Weapon));
   function Armor_Of (A : Actor) return Item_Access is (Equipped (A, Armor));

   function Item_Display_Name (It : Item) return String is
     (if It.Enchant = 0 then ITEMS (It.Kind).Name.all
      else (if It.Enchant > 0 then "+" else "") & Img (It.Enchant) & " " & ITEMS (It.Kind).Name.all);

   ----------------
   -- Statistics --
   ----------------

   --  Each point of enchantment multiplies a weapon's accuracy and damage by 1.065, as in Brogue, so a corroded
   --  weapon weakens gradually and can always still hit.
   function Enchant_Factor (Enchant : Integer) return Long_Float is (1.065 ** Enchant);

   function Accuracy (A : Actor) return Positive is
      Acc : Integer := Kind_Of (A).Accuracy;
      W   : constant Item_Access := Weapon_Of (A);
   begin
      if W /= null then
         Acc := Integer (Long_Float'Truncation
           (Long_Float (Acc + ITEMS (W.Kind).Accuracy) * Enchant_Factor (W.Enchant)));
      end if;
      return Integer'Max (1, Acc);
   end Accuracy;

   function Defense (A : Actor) return Natural is
      Def : Integer := Kind_Of (A).Defense;
      Ar  : constant Item_Access := Armor_Of (A);
   begin
      if Ar /= null then
         Def := Def + ITEMS (Ar.Kind).Armor_Value + 10 * Ar.Enchant;
      end if;
      return Integer'Max (0, Def);
   end Defense;

   function Roll (G : in out Game; D : Dice) return Integer is
      Total : Integer := D.Bonus;
   begin
      for Unused in 1 .. D.Count loop
         Total := Total + 1 + Int_N (G.RNG, D.Sides);
      end loop;
      return Total;
   end Roll;

   function Roll_Damage (G : in out Game; A : Actor) return Positive is
      W   : constant Item_Access := Weapon_Of (A);
      Dmg : Long_Float;
   begin
      if W = null then
         return Integer'Max (1, Roll (G, Kind_Of (A).Damage));
      end if;
      Dmg := Long_Float (Roll (G, ITEMS (W.Kind).Damage)) * Enchant_Factor (W.Enchant);
      return Integer'Max (1, Integer (Long_Float'Rounding (Dmg)));
   end Roll_Damage;

   function Haste_Adjusted (A : Actor; Ticks : Positive) return Natural is
     (if Has (A, Hasted) then Ticks / 2 else Ticks);

   function Attack_Speed (A : Actor) return Natural is
      Speed : Positive := Kind_Of (A).Attack_Speed;
      W     : constant Item_Access := Weapon_Of (A);
   begin
      if W /= null and then ITEMS (W.Kind).Attack_Speed > 0 then
         Speed := ITEMS (W.Kind).Attack_Speed;
      end if;
      return Haste_Adjusted (A, Speed);
   end Attack_Speed;

   function Move_Speed (A : Actor) return Natural is (Haste_Adjusted (A, Kind_Of (A).Move_Speed));

   function Hostile (A, B : Actor) return Boolean is (Is_Player (A) /= Is_Player (B));

   --  Percent chance that an attack hits: each point of defence multiplies it by 0.986, as in Brogue.
   function Hit_Chance (Acc, Def : Integer) return Natural is
     (Integer'Max (0, Integer'Min (100, Integer (Long_Float'Truncation (Long_Float (Acc) * 0.986 ** Def)))));

   -----------------
   -- Identifying --
   -----------------

   function Is_Known (G : Game; It : Item) return Boolean is
     (Class (It) not in Potion | Scroll or else G.Known (It.Kind));

   procedure Identify (G : in out Game; Kind : Item_Id) is
   begin
      G.Known (Kind) := True;
   end Identify;

   function Item_Name (G : Game; It : Item) return String is
      K : constant Item_Kind := ITEMS (It.Kind);
   begin
      case K.Class is
         when Potion =>
            return (if G.Known (It.Kind) then "potion of " & K.Name.all
                    else POTION_FLAVORS (G.Flavor (It.Kind)).Name.all & " potion");
         when Scroll =>
            return (if G.Known (It.Kind) then "scroll of " & K.Name.all
                    else "scroll entitled """ & To_String (G.Title (It.Kind)) & """");
         when others =>
            return Item_Display_Name (It);
      end case;
   end Item_Name;

   function Item_Color (G : Game; It : Item) return Color is
     (case Class (It) is
         when Potion => POTION_FLAVORS (G.Flavor (It.Kind)).Color,
         when Scroll => SCROLL_COLOR,
         when others => ITEMS (It.Kind).Color);

   function Item_Label (G : Game; It : Item) return String is
     (Item_Name (G, It)
      & (if not It.Equipped then "" elsif Class (It) = Weapon then " (in hand)" else " (being worn)"));

   function Scroll_Title (G : in out Game) return String is
      Title : Unbounded_String;
   begin
      for Word in 1 .. 2 loop
         if Word = 2 then
            Append (Title, ' ');
         end if;
         for Unused in 1 .. 1 + Int_N (G.RNG, 2) loop
            Append (Title, Ada.Characters.Handling.To_Upper (String (SCROLL_SYLLABLES (Int_N (G.RNG, 20)))));
         end loop;
      end loop;
      return To_String (Title);
   end Scroll_Title;

   procedure Assign_Flavors (G : in out Game) is
      Potions : constant Index_Array := Permutation (G.RNG, POTION_FLAVORS'Length);
      Next    : Natural := 0;
   begin
      for Id in Item_Id loop
         case ITEMS (Id).Class is
            when Potion =>
               G.Flavor (Id) := Potions (Next);
               Next := Next + 1;
            when Scroll =>
               loop
                  G.Title (Id) := To_Unbounded_String (Scroll_Title (G));
                  exit when (for all Other in Item_Id'First .. Item_Id'Pred (Id) =>
                               ITEMS (Other).Class /= Scroll or else G.Title (Other) /= G.Title (Id));
               end loop;
            when others =>
               null;
         end case;
      end loop;
   end Assign_Flavors;

   -----------
   -- Light --
   -----------

   --  The dim glow everywhere: never enough to see by, but enough to give remembered places a shape.
   function Ambient (Depth : Natural) return Light_Sum is
      V : constant Integer := Integer'Max (6, 24 - 2 * Depth);
   begin
      return (V, V, V + 8);
   end Ambient;

   --  Light fades with distance and stops at opaque cells: a source lights exactly the cells that could see it.
   --  Integer sums, so the order sources are added in never matters.
   procedure Add_Light (Sum : in out Light_Sum_Map; L : Level; Source : Point; Tint : Color; Radius : Positive) is
      use Ada.Numerics.Long_Elementary_Functions;
      Seen : Flag_Map := [others => [others => False]];  --  FOV may visit a cell twice

      function Opaque_At (P : Point) return Boolean is (Opaque (L, P));

      procedure See (P : Point) is
         F : Long_Float;
      begin
         if not In_Bounds (P) or else Seen (P.X, P.Y) then
            return;
         end if;
         Seen (P.X, P.Y) := True;
         F := 1.0 - Sqrt (Long_Float (Dist_Sq (P, Source))) / Long_Float (Radius + 1);
         if F > 0.0 then
            F := F * F;  --  fall off faster towards the edge
            Sum (P.X, P.Y).R := Sum (P.X, P.Y).R + Integer (Long_Float'Truncation (Long_Float (Tint.R) * F));
            Sum (P.X, P.Y).G := Sum (P.X, P.Y).G + Integer (Long_Float'Truncation (Long_Float (Tint.G) * F));
            Sum (P.X, P.Y).B := Sum (P.X, P.Y).B + Integer (Long_Float'Truncation (Long_Float (Tint.B) * F));
         end if;
      end See;
   begin
      FOV.Compute (Source, Radius, Opaque_At'Access, See'Access);
   end Add_Light;

   procedure Update_Light (G : in out Game) is
      L   : Level renames G.Level.all;
      Sum : Light_Sum_Map;
   begin
      if G.Static_For /= G.Level then
         G.Static_Light := [others => [others => Ambient (L.Depth)]];
         for Y in Y_Index loop
            for X in X_Index loop
               if TILES (L.Tiles (X, Y)).Light_Radius > 0 then
                  Add_Light (G.Static_Light, L, (X, Y), TILES (L.Tiles (X, Y)).Light,
                             TILES (L.Tiles (X, Y)).Light_Radius);
               end if;
            end loop;
         end loop;
         G.Static_For := G.Level;
      end if;
      Sum := G.Static_Light;
      Add_Light (Sum, L, G.Player.Pos, PLAYER_LIGHT, Integer'Max (4, LIGHT_RADIUS - L.Depth / 3));
      for It_Index in 1 .. G.Items.Last_Index loop
         declare
            It : constant Item_Access := G.Items.Element (It_Index);
         begin
            if It.Kind = AMULET_ID then
               Add_Light (Sum, L, It.Pos, AMULET_GLOW, 3);  --  the amulet shines
            end if;
         end;
      end loop;
      for Y in Y_Index loop
         for X in X_Index loop
            G.Light (X, Y) := RGB (Integer'Min (255, Sum (X, Y).R), Integer'Min (255, Sum (X, Y).G),
                                   Integer'Min (255, Sum (X, Y).B));
         end loop;
      end loop;
   end Update_Light;

   function Is_Lit (G : Game; P : Point) return Boolean is
      C : constant Color := Light_At (G, P);
   begin
      return Integer'Max (Integer (C.R), Integer'Max (Integer (C.G), Integer (C.B))) >= VISIBLE_THRESHOLD;
   end Is_Lit;

   ------------
   -- Vision --
   ------------

   function In_Sight (G : Game; P : Point) return Boolean is (In_Bounds (P) and then G.In_Sight (P.X, P.Y));

   --  You see a cell if there is a line of sight to it and it is lit, or if it is right next to you.
   procedure Update_Vision (G : in out Game) is
      function Opaque_At (P : Point) return Boolean is (Opaque (G.Level.all, P));

      procedure See (P : Point) is
      begin
         if In_Bounds (P) then
            G.In_Sight (P.X, P.Y) := True;
            if Is_Lit (G, P) or else Chebyshev (P, G.Player.Pos) <= 1 then
               G.Visible (P.X, P.Y) := True;
               G.Level.Explored (P.X, P.Y) := True;
            end if;
         end if;
      end See;
   begin
      Update_Light (G);
      G.In_Sight := [others => [others => False]];
      G.Visible := [others => [others => False]];
      FOV.Compute (G.Player.Pos, SIGHT_RADIUS, Opaque_At'Access, See'Access);
   end Update_Vision;

   function Visible_Monsters (G : Game) return Actor_Vectors.Vector is
      Seen : Actor_Vectors.Vector;
   begin
      for A_Index in 1 .. G.Actors.Last_Index loop
         declare
            A : constant Actor_Access := G.Actors.Element (A_Index);
         begin
            if not Is_Player (A.all) and then Can_See (G, A.Pos) then
               Seen.Append (A);
            end if;
         end;
      end loop;
      return Seen;
   end Visible_Monsters;

   -------------
   -- Pathing --
   -------------

   --  One per legal step. Other creatures are ignored, since they move about.
   function Walk_Cost (G : Game; From, To : Point) return Integer is
     (if Can_Step (G.Level.all, From, To) then 1 else -1);

   --  Every hunting monster follows this one map downhill, far cheaper than A* for each.
   procedure Update_Player_Map (G : in out Game) is
      function Cost (From, To : Point) return Integer is (Walk_Cost (G, From, To));
      Goals : Point_Vector;
   begin
      Goals.Append (G.Player.Pos);
      Pathfind.Dijkstra (G.Player_Map, Goals, Cost'Access);
      G.Flee_Valid := False;
   end Update_Player_Map;

   procedure Ensure_Flee_Map (G : in out Game) is
      function Cost (From, To : Point) return Integer is (Walk_Cost (G, From, To));
   begin
      if not G.Flee_Valid then
         Pathfind.Flee_Map (G.Player_Map, G.Flee_Map, Cost'Access);
         G.Flee_Valid := True;
      end if;
   end Ensure_Flee_Map;

   ------------------
   -- Random spots --
   ------------------

   function Random_Cell (G : in out Game) return Point is ((Int_N (G.RNG, WIDTH), Int_N (G.RNG, HEIGHT)));

   function Random_Passable (G : in out Game) return Point is
      P : Point;
   begin
      loop
         P := Random_Cell (G);
         exit when Passable (G.Level.all, P);
      end loop;
      return P;
   end Random_Passable;

   --  An empty floor cell at least 10 steps from the player, giving up after a while on cramped levels.
   function Random_Spawn_Point (G : in out Game; P : out Point) return Boolean is
   begin
      for Unused in 1 .. 1000 loop
         P := Random_Cell (G);
         if Passable (G.Level.all, P) and then Actor_At (G, P) = null and then Chebyshev (P, G.Player.Pos) >= 10 then
            return True;
         end if;
      end loop;
      return False;
   end Random_Spawn_Point;

   function Random_Monster_Kind (G : in out Game) return Monster_Id is
      Depth : constant Natural := G.Level.Depth;
      Total : Natural := 0;
      N     : Natural;

      function Fits (Id : Monster_Id) return Boolean is
        (MONSTERS (Id).Frequency > 0 and then Depth in MONSTERS (Id).Min_Depth .. MONSTERS (Id).Max_Depth);
   begin
      for Id in Monster_Id loop
         if Fits (Id) then
            Total := Total + MONSTERS (Id).Frequency;
         end if;
      end loop;
      if Total = 0 then
         return Rat;
      end if;
      N := Int_N (G.RNG, Total);
      for Id in Monster_Id loop
         if Fits (Id) then
            if N < MONSTERS (Id).Frequency then
               return Id;
            end if;
            N := N - MONSTERS (Id).Frequency;
         end if;
      end loop;
      raise Program_Error;
   end Random_Monster_Kind;

   function Random_Item_Kind (G : in out Game) return Item_Id is
      Total : Natural := 0;
      N     : Natural;
   begin
      for Id in Item_Id loop
         if ITEMS (Id).Min_Depth <= G.Level.Depth then
            Total := Total + ITEMS (Id).Frequency;
         end if;
      end loop;
      N := Int_N (G.RNG, Total);
      for Id in Item_Id loop
         if ITEMS (Id).Min_Depth <= G.Level.Depth then
            if N < ITEMS (Id).Frequency then
               return Id;
            end if;
            N := N - ITEMS (Id).Frequency;
         end if;
      end loop;
      raise Program_Error;
   end Random_Item_Kind;

   --  How much better or worse than usual a new weapon or suit of armour is.
   function Random_Enchant (G : in out Game; It : Item) return Integer is
      N : Natural;
   begin
      if not Equippable (It) then
         return 0;
      end if;
      N := Int_N (G.RNG, 100);
      if N < 15 then
         return -1 - Int_N (G.RNG, 2);
      elsif N < 70 then
         return 0;
      end if;
      return 1 + Int_N (G.RNG, 2);
   end Random_Enchant;

   procedure Place_Item (G : in out Game; It : Item_Access) is
      P : Point;
   begin
      for Unused in 1 .. 1000 loop
         P := Random_Cell (G);
         if Passable (G.Level.all, P) and then Item_At (G, P) = null and then P /= G.Level.Start then
            It.Enchant := Random_Enchant (G, It.all);
            Drop_Item (G, It, P);
            return;
         end if;
      end loop;
   end Place_Item;

   procedure Populate (G : in out Game) is
      Pos : Point;
   begin
      for Unused in 1 .. 4 + G.Level.Depth loop
         declare
            Kind : constant Monster_Id := Random_Monster_Kind (G);
         begin
            if Random_Spawn_Point (G, Pos) then
               declare
                  M : constant Actor_Access := Spawn (G, Kind, Pos);
               begin
                  if Int_N (G.RNG, 3) = 0 then
                     M.State := Wandering;
                  end if;
               end;
            end if;
         end;
      end loop;
      for Unused in 1 .. 3 + Int_N (G.RNG, 3) loop
         Place_Item (G, New_Item (G, Random_Item_Kind (G)));
      end loop;
      --  Every level has something to eat, so the player can't starve if they keep moving.
      Place_Item (G, New_Item (G, (if Int_N (G.RNG, 3) = 0 then Mango else Ration)));
   end Populate;

   --  Now and then a new monster arrives, out of sight, so lingering is never quite safe.
   procedure Maybe_Spawn_Wanderer (G : in out Game) is
      Pos : Point;
   begin
      if Int_N (G.RNG, WANDERER_CHANCE) /= 0 or else not Random_Spawn_Point (G, Pos) or else In_Sight (G, Pos) then
         return;
      end if;
      Spawn (G, Random_Monster_Kind (G), Pos);
      G.Actors.Last_Element.State := Wandering;
   end Maybe_Spawn_Wanderer;

   ------------
   -- Levels --
   ------------

   type Arrival is (From_Above, From_Below, Falling);

   --  The seed for a depth, by SplitMix64, so nearby inputs give unrelated outputs.
   function Level_Seed (Game_Seed : Unsigned_64; Depth : Positive) return Unsigned_64 is
      Z : Unsigned_64 := Game_Seed + Unsigned_64 (Depth) * 16#9E37_79B9_7F4A_7C15#;
   begin
      Z := (Z xor Shift_Right (Z, 30)) * 16#BF58_476D_1CE4_E5B9#;
      Z := (Z xor Shift_Right (Z, 27)) * 16#94D0_49BB_1331_11EB#;
      return Z xor Shift_Right (Z, 31);
   end Level_Seed;

   function Nearest_Empty (G : Game; P : Point) return Point is
   begin
      for R in 1 .. 9 loop
         for Y in P.Y - R .. P.Y + R loop
            for X in P.X - R .. P.X + R loop
               if Passable (G.Level.all, (X, Y)) and then Actor_At (G, (X, Y)) = null then
                  return (X, Y);
               end if;
            end loop;
         end loop;
      end loop;
      return P;
   end Nearest_Empty;

   procedure Place_Player (G : in out Game; How : Arrival) is
      P     : constant Point :=
        (case How is
            when From_Above => G.Level.Start,
            when From_Below => G.Level.Down_Start,
            when Falling    => Random_Passable (G));
      Other : constant Actor_Access := Actor_At (G, P);
   begin
      if Other /= null and then Other /= G.Player then
         Other.Pos := Nearest_Empty (G, P);  --  shove whoever is in the way aside
      end if;
      G.Player.Pos := P;
   end Place_Player;

   procedure Change_Level (G : in out Game; Depth : Positive; How : Arrival) is
   begin
      if G.Level /= null then
         declare
            Rest : Actor_Vectors.Vector := G.Actors;
         begin
            Remove (Rest, G.Player);
            G.Stored (G.Level.Depth) := (G.Level, Rest, G.Items);
         end;
      end if;
      if G.Stored (Depth).Level /= null then
         G.Level := G.Stored (Depth).Level;
         G.Items := G.Stored (Depth).Items;
         G.Actors.Clear;
         G.Actors.Append (G.Player);
         --  Time stood still here while we were away; without this every monster would take its missed turns at once.
         for A of G.Stored (Depth).Actors loop
            A.Next_Turn := Long_Long_Integer'Max (A.Next_Turn, G.Now);
            G.Actors.Append (A);
         end loop;
         G.Stored (Depth) := (null, Actor_Vectors.Empty_Vector, Item_Vectors.Empty_Vector);
         Place_Player (G, How);
      else
         G.Level := Generate_Best (Depth, Level_Seed (G.Seed, Depth), LEVEL_CANDIDATES,
                                   Positive (System.Multiprocessors.Number_Of_CPUs));
         G.Actors.Clear;
         G.Actors.Append (G.Player);
         G.Items.Clear;
         Place_Player (G, How);
         if Depth = MAX_DEPTH then
            --  No way further down: the amulet waits where the stairs would have been, far from the way in.
            G.Level.Tiles (G.Level.Down.X, G.Level.Down.Y) := Wall;
            Drop_Item (G, New_Item (G, AMULET_ID), G.Level.Down_Start);
         end if;
         Populate (G);
      end if;
      G.Deepest := Natural'Max (G.Deepest, Depth);
      Update_Vision (G);
      Update_Player_Map (G);
   end Change_Level;

   procedure Take_Stairs (G : in out Game; T : Tile) is
      Depth : constant Positive := G.Level.Depth;
      Name  : constant String := ITEMS (AMULET_ID).Name.all;
   begin
      if T = Stairs_Down then
         Change_Level (G, Depth + 1, From_Above);
         Log (G, YELLOW, "You descend to depth " & Img (Depth + 1) & ".");
      elsif Depth = 1 then
         G.Won := True;
         G.Epitaph := To_Unbounded_String ("Escaped the dungeon with the " & Name & "!");
         Log (G, YELLOW, "You escape into the daylight with the " & Name & "!");
      else
         Change_Level (G, Depth - 1, From_Below);
         Log (G, YELLOW, "You climb up to depth " & Img (Depth - 1) & ".");
      end if;
   end Take_Stairs;

   ------------
   -- Hunger --
   ------------

   procedure Digest (G : in out Game; Ticks : Natural) is
   begin
      G.Digest_Ticks := G.Digest_Ticks + Ticks;
      while G.Digest_Ticks >= NORMAL_SPEED loop
         G.Digest_Ticks := G.Digest_Ticks - NORMAL_SPEED;
         G.Nutrition := G.Nutrition - 1;
         case G.Nutrition is
            when HUNGRY_AT =>
               Log (G, HUNGER_COLOR, "You are hungry.");
            when WEAK_AT =>
               Log (G, HUNGER_COLOR, "You feel weak with hunger.");
            when FAINT_AT =>
               Log (G, HUNGER_COLOR, "You feel faint with hunger.");
            when 0 =>
               G.Player.HP := 0;
               Log (G, PLAYER_HURT, "You starve to death.");
               G.Epitaph := To_Unbounded_String ("Starved to death on depth " & Img (G.Level.Depth) & ".");
               return;
            when others =>
               null;
         end case;
      end loop;
   end Digest;

   function Hunger_Status (G : Game) return String is
     (if G.Nutrition <= FAINT_AT then "Fainting"
      elsif G.Nutrition <= WEAK_AT then "Weak"
      elsif G.Nutrition <= HUNGRY_AT then "Hungry"
      else "");

   ---------------------
   -- The passing of time --
   ---------------------

   procedure Regenerate (A : in out Actor; Ticks : Natural) is
      Period : Positive;
   begin
      if A.HP >= A.Max_HP then
         A.Regen := 0;
         return;
      end if;
      A.Regen := A.Regen + Ticks;
      Period := Integer'Max (1, FULL_REGEN_TICKS / A.Max_HP);
      if Kind_Of (A).Flags (Regenerates) then
         Period := Integer'Max (1, Period / 4);
      end if;
      while A.Regen >= Period and then A.HP < A.Max_HP loop
         A.Regen := A.Regen - Period;
         A.HP := A.HP + 1;
      end loop;
   end Regenerate;

   procedure Add_Status (A : in out Actor; S : Status; Turns : Natural) is
   begin
      A.Statuses (S) := Integer'Max (A.Statuses (S), 0) + Turns * NORMAL_SPEED;
   end Add_Status;

   --  Everything that happens as an actor's action takes Ticks: the result is how long until its next turn, longer
   --  if it is paralysed.
   function Spend_Time (G : in out Game; A : Actor_Access; Ticks : Natural) return Natural is
      Taken : Natural := Ticks;
   begin
      if A.Statuses (Paralyzed) > 0 then
         Taken := Integer'Max (Taken, A.Statuses (Paralyzed));  --  it does nothing until it wears off
      end if;
      Regenerate (A.all, Taken);
      for S in Status loop
         if A.Statuses (S) > 0 then
            A.Statuses (S) := A.Statuses (S) - Taken;
            if A.Statuses (S) <= 0 then
               A.Statuses (S) := 0;
               if Is_Player (A.all) then
                  Log (G, STATUS_ENDS, STATUS_ENDINGS (S).all);
               end if;
            end if;
         end if;
      end loop;
      if Is_Player (A.all) then
         Digest (G, Taken);
      end if;
      return Taken;
   end Spend_Time;

   ------------
   -- Combat --
   ------------

   procedure Alert (M : in out Actor) is
   begin
      if M.State in Sleeping | Wandering then
         M.State := Hunting;
         M.Lost_Track := 0;
      end if;
   end Alert;

   --  The closest passable cell to P with no item on it, searching outwards in rings.
   function Nearest_Free_Floor (G : Game; P : Point; Found : out Point) return Boolean is
   begin
      for R in 0 .. 4 loop
         for Y in P.Y - R .. P.Y + R loop
            for X in P.X - R .. P.X + R loop
               if Chebyshev ((X, Y), P) = R and then Passable (G.Level.all, (X, Y))
                 and then Item_At (G, (X, Y)) = null
               then
                  Found := (X, Y);
                  return True;
               end if;
            end loop;
         end loop;
      end loop;
      Found := P;
      return False;
   end Nearest_Free_Floor;

   procedure Kill (G : in out Game; Victim, Killer : Actor_Access) is
      P : Point;
   begin
      Victim.HP := 0;
      if Is_Player (Victim.all) then
         Log (G, PLAYER_HURT, "You die...");
         G.Epitaph := To_Unbounded_String
           ("Killed by " & With_Article (Name (Killer.all)) & " on depth " & Img (G.Level.Depth) & ".");
         return;
      end if;
      if Is_Player (Killer.all) then
         G.Kills := G.Kills + 1;
         Log (G, KILL_COLOR, "You kill " & The (Victim.all) & ".");
      else
         Log (G, KILL_COLOR, Capitalize (The (Victim.all)) & " dies.");
      end if;
      for It_Index in 1 .. Victim.Pack.Last_Index loop
         declare
            It : constant Item_Access := Victim.Pack.Element (It_Index);
         begin
            if Nearest_Free_Floor (G, Victim.Pos, P) then
               Drop_Item (G, It, P);
            end if;
         end;
      end loop;
      Victim.Pack.Clear;
      Remove (G.Actors, Victim);
   end Kill;

   --  A thief takes a random item the player isn't using, and runs.
   procedure Steal (G : in out Game; Thief : Actor_Access) is
      Loot : Item_Vectors.Vector;
   begin
      for It_Index in 1 .. G.Player.Pack.Last_Index loop
         declare
            It : constant Item_Access := G.Player.Pack.Element (It_Index);
         begin
            if not It.Equipped then
               Loot.Append (It);
            end if;
         end;
      end loop;
      if Loot.Is_Empty then
         return;
      end if;
      declare
         It : constant Item_Access := Loot (1 + Int_N (G.RNG, Natural (Loot.Length)));
      begin
         Remove (G.Player.Pack, It);
         Thief.Pack.Append (It);
         Thief.State := Fleeing;
         Log (G, PLAYER_HURT, Capitalize (The (Thief.all)) & " stole " & With_Article (Item_Name (G, It.all)) & "!");
      end;
   end Steal;

   --  A wounded jelly divides in two, sharing its hit points.
   procedure Split (G : in out Game; M : Actor_Access) is
   begin
      if M.HP < 2 then
         return;
      end if;
      for I of Permutation (G.RNG, DIRS_8'Length) loop
         declare
            P : constant Point := M.Pos + DIRS_8 (I);
         begin
            if Can_Step (G.Level.all, M.Pos, P) and then Actor_At (G, P) = null then
               declare
                  Clone : constant Actor_Access := Spawn (G, M.Kind, P);
               begin
                  Clone.HP := M.HP / 2;
                  Clone.Max_HP := M.Max_HP;
                  Clone.State := Hunting;
                  Clone.Next_Turn := G.Now + NORMAL_SPEED;
                  M.HP := M.HP - Clone.HP;
                  Log (G, PLAYER_HIT, Capitalize (The (M.all)) & " splits in two!");
                  return;
               end;
            end if;
         end;
      end loop;
   end Split;

   --  The special abilities set off when one creature hurts another without killing it.
   procedure After_Hit (G : in out Game; Attacker, Defender : Actor_Access; Dmg : Positive; Ranged : Boolean) is
      AK : constant Monster_Kind := Kind_Of (Attacker.all);
      DK : constant Monster_Kind := Kind_Of (Defender.all);
   begin
      if AK.Flags (Drains) then
         Attacker.HP := Integer'Min (Attacker.Max_HP, Attacker.HP + Dmg);
      end if;
      if AK.Flags (Steals) and then Is_Player (Defender.all) then
         Steal (G, Attacker);
      end if;
      if AK.Flags (Corrodes) and then not Ranged and then Armor_Of (Defender.all) /= null then
         Armor_Of (Defender.all).Enchant := Armor_Of (Defender.all).Enchant - 1;
         Log (G, PLAYER_HURT, "Your " & ITEMS (Armor_Of (Defender.all).Kind).Name.all & " corrodes!");
      end if;
      if DK.Flags (Corrodes) and then not Ranged and then Weapon_Of (Attacker.all) /= null then
         Weapon_Of (Attacker.all).Enchant := Weapon_Of (Attacker.all).Enchant - 1;
         Log (G, PLAYER_HURT, "Your " & ITEMS (Weapon_Of (Attacker.all).Kind).Name.all & " corrodes!");
      end if;
      if DK.Flags (Splits) then
         Split (G, Defender);
      end if;
   end After_Hit;

   procedure Attack_With (G : in out Game; Attacker, Defender : Actor_Access; Ranged : Boolean) is
      --  Brogue's sneak attacks: a monster that hasn't noticed you is hit for certain, for triple damage.
      Sneak : constant Boolean := Is_Player (Attacker.all) and then Defender.State in Sleeping | Wandering;
      Dmg   : Positive;
      Tint  : constant Color := (if Is_Player (Defender.all) then PLAYER_HURT else PLAYER_HIT);
   begin
      if Is_Player (Attacker.all) then
         G.Stealth := STEALTH_RANGE * 2;  --  fighting is noisy
      end if;
      Alert (Defender.all);
      if not Sneak and then Int_N (G.RNG, 100) >= Hit_Chance (Accuracy (Attacker.all), Defense (Defender.all)) then
         if Ranged then
            Log (G, MISS_COLOR, Capitalize (Possessive (The (Attacker.all)) & " arrow") & " misses "
                 & The (Defender.all) & ".");
         else
            Log (G, MISS_COLOR, Capitalize (The (Attacker.all)) & " " & Verb (Attacker.all, "miss", "misses") & " "
                 & The (Defender.all) & ".");
         end if;
         return;
      end if;
      Dmg := Roll_Damage (G, Attacker.all) * (if Sneak then 3 else 1);
      if Dmg >= Defender.HP then
         Kill (G, Defender, Attacker);
         return;
      end if;
      Defender.HP := Defender.HP - Dmg;
      if Sneak then
         Log (G, Tint, "You sneak up on " & The (Defender.all) & " and strike!");
      elsif Ranged then
         Log (G, Tint, Capitalize (The (Attacker.all)) & " shoots " & The (Defender.all) & ".");
      else
         Log (G, Tint, Capitalize (The (Attacker.all)) & " " & Kind_Of (Attacker.all).Verb.all & " "
              & The (Defender.all) & ".");
      end if;
      After_Hit (G, Attacker, Defender, Dmg, Ranged);
   end Attack_With;

   -------------
   -- Effects --
   -------------

   procedure Teleport_Player (G : in out Game) is
      P : Point;
   begin
      if Random_Spawn_Point (G, P) then
         G.Player.Pos := P;
         Update_Vision (G);
      end if;
      Log (G, MAGIC_COLOR, "You blink and find yourself somewhere else.");
   end Teleport_Player;

   procedure Apply (G : in out Game; User : Actor_Access; It, Aim : Item_Access) is
      K : constant Item_Kind := ITEMS (It.Kind);

      procedure Give (S : Status; Text : String) is
      begin
         Add_Status (User.all, S, K.Power);
         Log (G, MAGIC_COLOR, Text);
      end Give;
   begin
      case K.Effect_Of is
         when Heal =>
            User.HP := User.Max_HP;
            User.Statuses (Confused) := 0;
            User.Statuses (Hallucinating) := 0;
            Log (G, MAGIC_COLOR, "You feel much better.");
         when Life =>
            User.Max_HP := User.Max_HP + K.Power;
            User.HP := User.Max_HP;
            Log (G, MAGIC_COLOR, "You feel more resilient! Your maximum health increases by " & Img (K.Power) & ".");
         when Haste =>
            Give (Hasted, "You feel yourself speed up.");
         when Telepathy =>
            Give (Telepathic, "You can sense the minds of the creatures around you.");
         when Confusion =>
            Give (Confused, "You feel very confused!");
         when Paralysis =>
            Give (Paralyzed, "Your muscles stiffen as a cloud of pink gas bursts from the vial!");
         when Hallucination =>
            Give (Hallucinating, "Colors are everywhere! The walls are singing!");
         when Descend =>
            if G.Level.Depth = MAX_DEPTH then
               Log (G, MAGIC_COLOR, "You sink a little way into the floor, then bob back up.");
            else
               Log (G, MAGIC_COLOR, "You sink through the floor!");
               Change_Level (G, G.Level.Depth + 1, Falling);
            end if;
         when Teleport =>
            Teleport_Player (G);
         when Magic_Map =>
            for Y in Y_Index loop
               for X in X_Index loop
                  if G.Level.Tiles (X, Y) /= Granite then
                     G.Level.Explored (X, Y) := True;
                  end if;
               end loop;
            end loop;
            Log (G, MAGIC_COLOR, "An image of your surroundings coalesces in your mind.");
         when Summon =>
            declare
               Summoned : Natural := 0;
            begin
               for D of DIRS_8 loop
                  declare
                     P : constant Point := User.Pos + D;
                  begin
                     if Summoned < K.Power and then Passable (G.Level.all, P) and then Actor_At (G, P) = null then
                        declare
                           M : constant Actor_Access := Spawn (G, Random_Monster_Kind (G), P);
                        begin
                           M.Next_Turn := G.Now + NORMAL_SPEED;
                           M.State := Hunting;
                           Summoned := Summoned + 1;
                        end;
                     end if;
                  end;
               end loop;
            end;
            Log (G, PLAYER_HURT, "The scroll summons monsters!");
         when Aggravate =>
            for M_Index in 1 .. G.Actors.Last_Index loop
               declare
                  M : constant Actor_Access := G.Actors.Element (M_Index);
               begin
                  if not Is_Player (M.all) then
                     Alert (M.all);
                  end if;
               end;
            end loop;
            Log (G, PLAYER_HURT, "You hear a high-pitched shriek!");
         when Enchant =>
            Aim.Enchant := Aim.Enchant + 1;
            Log (G, MAGIC_COLOR, "Your " & Item_Display_Name (Aim.all) & " gleams briefly in the darkness.");
         when Identify =>
            Identify (G, Aim.Kind);
            Log (G, MAGIC_COLOR, "It is " & With_Article (Item_Name (G, Aim.all)) & ".");
      end case;
   end Apply;

   function Accepts (G : Game; Filter : Target_Filter; It : Item) return Boolean is
     (case Filter is
         when No_Target   => False,
         when Enchantable => Equippable (It),
         when Unknown     => not Is_Known (G, It));

   function Choices (G : Game; It : Item) return Item_Vectors.Vector is
      Result : Item_Vectors.Vector;
   begin
      if ITEMS (It.Kind).Class in Potion | Scroll then
         for Other_Index in 1 .. G.Player.Pack.Last_Index loop
            declare
               Other : constant Item_Access := G.Player.Pack.Element (Other_Index);
            begin
               if Other.all /= It and then Accepts (G, ITEMS (It.Kind).Target, Other.all) then
                  Result.Append (Other);
               end if;
            end;
         end loop;
      end if;
      return Result;
   end Choices;

   -------------
   -- Actions --
   -------------

   procedure Perform (G : in out Game; A : Actor_Access; Act : Action; Ticks : out Natural; R : out Result);

   procedure Pick_Up_Here (G : in out Game; R : out Result) is
      It : constant Item_Access := Item_At (G, G.Player.Pos);
   begin
      if It = null then
         R := (Nothing_Here, Floor);
      elsif Natural (G.Player.Pack.Length) >= MAX_PACK then
         R := (Pack_Full, Floor);
      else
         Remove (G.Items, It);
         G.Player.Pack.Append (It);
         Log (G, PICKUP_COLOR, "You now have " & With_Article (Item_Name (G, It.all)) & " ("
              & Character'Val (Character'Pos ('a') + G.Player.Pack.Last_Index - 1) & ").");
         R := OK;
      end if;
   end Pick_Up_Here;

   --  Brogue picks up whatever you step on; if you can't carry it, you're told what's there.
   procedure Pick_Up_On_Arrival (G : in out Game) is
      R : Result;
   begin
      Pick_Up_Here (G, R);
      if R.What = Pack_Full then
         Log (G, TEXT_COLOR, "You see " & With_Article (Item_Name (G, Item_At (G, G.Player.Pos).all))
              & " here, but your pack is full.");
      end if;
   end Pick_Up_On_Arrival;

   procedure Move_Actor (G : in out Game; A : Actor_Access; Dir : Point; Ticks : out Natural; R : out Result) is
      Way   : Point := Dir;
      To    : Point;
      Other : Actor_Access;
      T     : Tile;
   begin
      Ticks := 0;
      R := OK;
      if Has (A.all, Confused) then
         --  Confused creatures stagger at random, and lose the turn if they stagger into a wall.
         Way := DIRS_8 (Int_N (G.RNG, DIRS_8'Length));
         if not Can_Step (G.Level.all, A.Pos, A.Pos + Way) then
            Ticks := Move_Speed (A.all);
            return;
         end if;
      end if;
      To := A.Pos + Way;
      if not Can_Step (G.Level.all, A.Pos, To) then
         R := (Blocked, (if Passable (G.Level.all, To) then Floor else At_Tile (G.Level.all, To)));
         return;
      end if;
      Other := Actor_At (G, To);
      if Other /= null then
         if Hostile (A.all, Other.all) then
            Perform (G, A, (Attack, Other), Ticks, R);
         else
            R := (Blocked, Floor);
         end if;
         return;
      end if;
      T := At_Tile (G.Level.all, To);
      if not Is_Player (A.all) and then T in Stairs_Up | Stairs_Down then
         R := (Blocked, T);  --  monsters stay on their own level
         return;
      end if;
      if Is_Player (A.all) and then T = Stairs_Up and then G.Level.Depth = 1 and then not Has_Amulet (G) then
         R := (Need_Amulet, T);
         return;
      end if;
      A.Pos := To;
      Ticks := Move_Speed (A.all);
      if Is_Player (A.all) then
         Pick_Up_On_Arrival (G);
         if T in Stairs_Up | Stairs_Down then
            Take_Stairs (G, T);  --  walking into stairs takes them, as in Brogue
         end if;
      end if;
   end Move_Actor;

   procedure Use_Thing
     (G : in out Game; A : Actor_Access; It, Aim : Item_Access; Ticks : out Natural; R : out Result) is
   begin
      Ticks := 0;
      R := OK;
      if not A.Pack.Contains (It) then
         R := (Not_Carrying, Floor);
         return;
      end if;
      case Class (It.all) is
         when Food =>
            Remove (A.Pack, It);
            G.Nutrition := Integer'Min (STOMACH_SIZE, G.Nutrition + ITEMS (It.Kind).Nutrition);
            Log (G, TEXT_COLOR, "That " & ITEMS (It.Kind).Name.all & " was delicious!");
            Ticks := NORMAL_SPEED;
            return;
         when Potion | Scroll =>
            null;
         when others =>
            R := (Cannot_Use, Floor);
            return;
      end case;
      if ITEMS (It.Kind).Target /= No_Target then
         if Aim = null then
            Identify (G, It.Kind);  --  reading the scroll tells you what it is, even if you change your mind
            R := (Need_Target, Floor);
            return;
         end if;
         if Aim = It or else not A.Pack.Contains (Aim) or else not Accepts (G, ITEMS (It.Kind).Target, Aim.all) then
            R := (Invalid_Target, Floor);
            return;
         end if;
      end if;
      Remove (A.Pack, It);
      Identify (G, It.Kind);
      Apply (G, A, It, Aim);
      Ticks := NORMAL_SPEED;
   end Use_Thing;

   procedure Equip_Item (G : in out Game; A : Actor_Access; It : Item_Access; Ticks : out Natural; R : out Result) is
      Old  : Item_Access;
      Verb : constant String := (if Class (It.all) = Weapon then "wielding" else "wearing");
   begin
      Ticks := 0;
      R := OK;
      if not A.Pack.Contains (It) then
         R := (Not_Carrying, Floor);
         return;
      elsif not Equippable (It.all) then
         R := (Cannot_Equip, Floor);
         return;
      end if;
      Ticks := NORMAL_SPEED;
      if It.Equipped then
         It.Equipped := False;
         Log (G, TEXT_COLOR, "You are no longer " & Verb & " " & With_Article (Item_Display_Name (It.all)) & ".");
         return;
      end if;
      Old := Equipped (A.all, Class (It.all));
      if Old /= null then
         Old.Equipped := False;
      end if;
      It.Equipped := True;
      Log (G, TEXT_COLOR, "You are now " & Verb & " " & With_Article (Item_Display_Name (It.all)) & ".");
   end Equip_Item;

   procedure Perform (G : in out Game; A : Actor_Access; Act : Action; Ticks : out Natural; R : out Result) is
   begin
      Ticks := 0;
      R := OK;
      case Act.Kind is
         when Move =>
            Move_Actor (G, A, Act.Dir, Ticks, R);
         when Wait =>
            Ticks := NORMAL_SPEED;
         when Attack =>
            if Act.Victim = null or else not Alive (Act.Victim.all) or else Chebyshev (A.Pos, Act.Victim.Pos) /= 1 then
               R := (No_Target, Floor);
            else
               Attack_With (G, A, Act.Victim, Ranged => False);
               Ticks := Attack_Speed (A.all);
            end if;
         when Pick_Up =>
            Pick_Up_Here (G, R);
            if not Fails (R) then
               Ticks := NORMAL_SPEED;
            end if;
         when Drop =>
            if not A.Pack.Contains (Act.Item) then
               R := (Not_Carrying, Floor);
            elsif Item_At (G, A.Pos) /= null then
               R := (No_Room, Floor);
            else
               Remove (A.Pack, Act.Item);
               Drop_Item (G, Act.Item, A.Pos);
               Act.Item.Dropped := True;
               Log (G, TEXT_COLOR, "You drop " & With_Article (Item_Name (G, Act.Item.all)) & ".");
               Ticks := NORMAL_SPEED;
            end if;
         when Equip =>
            Equip_Item (G, A, Act.Item, Ticks, R);
         when Use_Item =>
            Use_Thing (G, A, Act.Item, Act.Aim, Ticks, R);
      end case;
   end Perform;

   --------
   -- AI --
   --------

   --  Lines of sight are symmetric and the player carries a light, so a monster sees the player whenever there is a
   --  clear line between them, even from the dark.
   procedure Update_Awareness (G : in out Game; M : in out Actor) is
      Sees     : constant Boolean := In_Sight (G, M.Pos);
      In_Range : constant Boolean := G.Player_Map (M.Pos.X, M.Pos.Y) <= G.Stealth;
   begin
      case M.State is
         when Sleeping =>
            if In_Range and then Int_N (G.RNG, WAKE_CHANCE) = 0 then
               M.State := (if Sees then Hunting else Wandering);
            end if;
         when Wandering =>
            if Sees and then In_Range then
               M.State := Hunting;
            end if;
         when Hunting =>
            if Sees then
               M.Lost_Track := 0;
            else
               M.Lost_Track := M.Lost_Track + 1;
               if M.Lost_Track > TRACKING_TURNS then
                  M.State := Wandering;
               end if;
            end if;
         when Fleeing =>
            --  Thieves keep running; others come back once they've healed.
            if M.Pack.Is_Empty and then M.HP * 4 >= M.Max_HP * 3 then
               M.State := Hunting;
            end if;
      end case;
      if M.State = Hunting and then Kind_Of (M).Flags (Flees) and then M.HP * 4 < M.Max_HP then
         M.State := Fleeing;
      end if;
   end Update_Awareness;

   --  Erratic flyers move at random a third of the time.
   function Flit (G : in out Game; M : Actor_Access; Ticks : out Natural) return Boolean is
      To : Point;
   begin
      Ticks := 0;
      if not Kind_Of (M.all).Flags (Erratic) or else Int_N (G.RNG, 3) /= 0 then
         return False;
      end if;
      To := M.Pos + DIRS_8 (Int_N (G.RNG, DIRS_8'Length));
      if not Can_Step (G.Level.all, M.Pos, To) or else Actor_At (G, To) /= null then
         return False;
      end if;
      M.Pos := To;
      Ticks := Move_Speed (M.all);
      return True;
   end Flit;

   --  In range, in sight, and nothing solid or alive in between.
   function Can_Shoot (G : Game; M, Target : Actor) return Boolean is
   begin
      if Chebyshev (M.Pos, Target.Pos) > Kind_Of (M).Shot_Range or else not In_Sight (G, M.Pos) then
         return False;
      end if;
      declare
         Path : constant Point_Vector := Line (M.Pos, Target.Pos);
      begin
         for I in 1 .. Natural (Path.Length) - 1 loop
            if Opaque (G.Level.all, Path.Element (I)) or else Actor_At (G, Path.Element (I)) /= null then
               return False;
            end if;
         end loop;
      end;
      return True;
   end Can_Shoot;

   --  Move to the lowest unoccupied neighbour on Map, if it is lower than here.
   function Step_Downhill
     (G : in out Game; A : Actor_Access; Map : Pathfind.Dist_Map; Ticks : out Natural) return Boolean
   is
      Next : Point;
      R    : Result;

      function Allowed (Q : Point) return Boolean is (Can_Step (G.Level.all, A.Pos, Q) and then Actor_At (G, Q) = null);
   begin
      Ticks := 0;
      if not Pathfind.Downhill (Map, A.Pos, Allowed'Access, Next) then
         return False;
      end if;
      Perform (G, A, (Move, Next - A.Pos), Ticks, R);
      return not Fails (R);
   end Step_Downhill;

   function Adjacent_To_Player (G : Game; M : Actor) return Boolean is
     (Chebyshev (M.Pos, G.Player.Pos) = 1 and then Can_Step (G.Level.all, M.Pos, G.Player.Pos));

   function Attack_Player (G : in out Game; M : Actor_Access) return Natural is
      Ticks : Natural;
      R     : Result;
   begin
      Perform (G, M, (Attack, G.Player), Ticks, R);
      return Ticks;
   end Attack_Player;

   function Hunt (G : in out Game; M : Actor_Access) return Natural is
      Ticks : Natural;
   begin
      if Flit (G, M, Ticks) then
         return Ticks;
      elsif Adjacent_To_Player (G, M.all) then
         return Attack_Player (G, M);
      elsif Kind_Of (M.all).Flags (Ranged) and then Can_Shoot (G, M.all, G.Player.all) then
         Attack_With (G, M, G.Player, Ranged => True);
         return Attack_Speed (M.all);
      elsif Step_Downhill (G, M, G.Player_Map, Ticks) then
         --  Following the distance map works whether or not the monster can see us: it follows our scent.
         return Ticks;
      end if;
      return NORMAL_SPEED;
   end Hunt;

   function Flee (G : in out Game; M : Actor_Access) return Natural is
      Ticks : Natural;
   begin
      if Flit (G, M, Ticks) then
         return Ticks;
      end if;
      Ensure_Flee_Map (G);
      if Step_Downhill (G, M, G.Flee_Map, Ticks) then
         return Ticks;
      elsif Adjacent_To_Player (G, M.all) then
         return Attack_Player (G, M);  --  cornered
      end if;
      return NORMAL_SPEED;
   end Flee;

   function Wander (G : in out Game; M : Actor_Access) return Natural is
      Ticks : Natural;
      R     : Result;

      function Cost (From, To : Point) return Integer is (Walk_Cost (G, From, To));
   begin
      if Flit (G, M, Ticks) then
         return Ticks;
      end if;
      if M.Pos = M.Target or else not Passable (G.Level.all, M.Target) or else Int_N (G.RNG, 50) = 0 then
         M.Target := Random_Passable (G);
      end if;
      declare
         Path : constant Point_Vector := Pathfind.A_Star (WIDTH, HEIGHT, M.Pos, M.Target, Cost'Access);
      begin
         if Path.Is_Empty then
            M.Target := M.Pos;  --  unreachable: choose again next turn
            return NORMAL_SPEED;
         end if;
         Perform (G, M, (Move, Path.First_Element - M.Pos), Ticks, R);
      end;
      return (if Fails (R) then NORMAL_SPEED else Ticks);  --  someone in the way
   end Wander;

   function Monster_Turn (G : in out Game; M : Actor_Access) return Natural is
   begin
      Update_Awareness (G, M.all);
      case M.State is
         when Sleeping =>
            return NORMAL_SPEED;
         when Fleeing =>
            return Flee (G, M);
         when Hunting =>
            return Hunt (G, M);
         when Wandering =>
            return Wander (G, M);
      end case;
   end Monster_Turn;

   ---------------
   -- The loop --
   ---------------

   --  Whoever acts soonest; ties go to the lowest ID, so the player (ID 0) acts first and chance never decides.
   function Next_Actor (G : Game) return Actor_Access is
      Next : Actor_Access := G.Actors.First_Element;
   begin
      for A_Index in 1 .. G.Actors.Last_Index loop
         declare
            A : constant Actor_Access := G.Actors.Element (A_Index);
         begin
            if A.Next_Turn < Next.Next_Turn or else (A.Next_Turn = Next.Next_Turn and then A.ID < Next.ID) then
               Next := A;
            end if;
         end;
      end loop;
      return Next;
   end Next_Actor;

   procedure Run_Until_Player (G : in out Game) is
      A : Actor_Access;
   begin
      loop
         A := Next_Actor (G);
         G.Now := A.Next_Turn;
         exit when Is_Player (A.all);
         declare
            Ticks : constant Natural := Spend_Time (G, A, Monster_Turn (G, A));
         begin
            A.Next_Turn := G.Now + Long_Long_Integer (Ticks);
         end;
         exit when Over (G);
      end loop;
   end Run_Until_Player;

   function Do_Action (G : in out Game; Act : Action) return Result is
      Ticks : Natural;
      R     : Result;
   begin
      if Over (G) then
         return (Game_Over, Floor);
      end if;
      G.Stealth := (if Act.Kind = Wait then STEALTH_RANGE / 2 else STEALTH_RANGE);  --  resting is quiet
      Perform (G, G.Player, Act, Ticks, R);
      if Fails (R) then
         return R;
      end if;
      Maybe_Spawn_Wanderer (G);
      Ticks := Spend_Time (G, G.Player, Ticks);
      G.Player.Next_Turn := G.Now + Long_Long_Integer (Ticks);
      Update_Vision (G);
      Update_Player_Map (G);
      Run_Until_Player (G);
      Update_Vision (G);
      return OK;
   end Do_Action;

   ----------------------------
   -- Exploring and travelling --
   ----------------------------

   function In_Danger (G : Game) return Boolean is
     (for some M of Visible_Monsters (G) => M.State = Hunting);

   function Downhill_Action (G : Game; Map : Pathfind.Dist_Map; Act : out Action) return Result is
      P    : constant Point := G.Player.Pos;
      Next : Point;

      function Allowed (Q : Point) return Boolean is (Can_Step (G.Level.all, P, Q) and then Actor_At (G, Q) = null);
   begin
      Act := (Kind => Wait);
      if not Pathfind.Downhill (Map, P, Allowed'Access, Next) then
         return (Blocked, Floor);
      end if;
      Act := (Move, Next - P);
      return OK;
   end Downhill_Action;

   function Explore_Step (G : in out Game; Act : out Action) return Result is
      Seen_Map : Flag_Map renames G.Level.Explored;
      Goals    : Point_Vector;
      Dist     : Pathfind.Dist_Map (X_Index, Y_Index);

      --  We can't know whether an unexplored cell is passable, so assume it is: it's a goal anyway.
      function Cost (From, To : Point) return Integer is
        (if not Seen_Map (To.X, To.Y) then 1 else Walk_Cost (G, From, To));
   begin
      Act := (Kind => Wait);
      for Y in Y_Index loop
         for X in X_Index loop
            if not Seen_Map (X, Y) then
               Goals.Append (Point'(X, Y));
            end if;
         end loop;
      end loop;
      --  Items seen are worth fetching, as in Brogue, if there's room and the player didn't leave them on purpose.
      for It_Index in 1 .. G.Items.Last_Index loop
         declare
            It : constant Item_Access := G.Items.Element (It_Index);
         begin
            if Seen_Map (It.Pos.X, It.Pos.Y) and then It.Pos /= G.Player.Pos and then not It.Dropped
              and then Natural (G.Player.Pack.Length) < MAX_PACK
            then
               Goals.Append (It.Pos);
            end if;
         end;
      end loop;
      Pathfind.Dijkstra (Dist, Goals, Cost'Access);
      if Dist (G.Player.Pos.X, G.Player.Pos.Y) >= Pathfind.UNREACHABLE then
         return (Explored, Floor);
      end if;
      return Downhill_Action (G, Dist, Act);
   end Explore_Step;

   function Travel_Step (G : in out Game; Goal : Point; Act : out Action) return Result is
      function Cost (From, To : Point) return Integer is
        (if not G.Level.Explored (To.X, To.Y) then -1 else Walk_Cost (G, From, To));
      Path : constant Point_Vector := Pathfind.A_Star (WIDTH, HEIGHT, G.Player.Pos, Goal, Cost'Access);
   begin
      Act := (Kind => Wait);
      if Path.Is_Empty then
         return (No_Path, Floor);
      elsif Actor_At (G, Path.First_Element) /= null then
         return (Blocked, Floor);
      end if;
      Act := (Move, Path.First_Element - G.Player.Pos);
      return OK;
   end Travel_Step;

   function Explore (G : in out Game; Act : out Action) return Result is
   begin
      Act := (Kind => Wait);
      if In_Danger (G) then
         return (Danger, Floor);
      end if;
      return Explore_Step (G, Act);
   end Explore;

   function Travel (G : in out Game; Goal : Point; Act : out Action) return Result is
   begin
      Act := (Kind => Wait);
      if G.Player.Pos = Goal then
         return (Arrived, Floor);
      elsif In_Danger (G) then
         return (Danger, Floor);
      end if;
      return Travel_Step (G, Goal, Act);
   end Travel;

   ---------------------
   -- Starting and ending --
   ---------------------

   function New_Game (Seed : Unsigned_64) return Game_Access is
      type Item_Id_List is array (Positive range <>) of Item_Id;
      G : constant Game_Access := new Game;
   begin
      G.Seed := Seed;
      G.Nutrition := START_NUTRITION;
      G.RNG := Make (Seed, 16#9E37_79B9_7F4A_7C15#);
      Assign_Flavors (G.all);
      G.Player := Spawn (G.all, Player, (0, 0));
      for Id of Item_Id_List'[Dagger, Leather_Armor, Ration] loop
         declare
            It : constant Item_Access := New_Item (G.all, Id);
         begin
            It.Equipped := Equippable (It.all);
            G.Player.Pack.Append (It);
         end;
      end loop;
      Change_Level (G.all, 1, From_Above);
      Log (G.all, YELLOW, "Welcome, adventurer. Somewhere below lies the " & ITEMS (AMULET_ID).Name.all & ".");
      return G;
   end New_Game;

   procedure Free (G : in out Game_Access) is
      procedure Free_Game is new Ada.Unchecked_Deallocation (Game, Game_Access);
      procedure Free_Actor is new Ada.Unchecked_Deallocation (Actor, Actor_Access);
      procedure Free_Item is new Ada.Unchecked_Deallocation (Item, Item_Access);
   begin
      if G = null then
         return;
      end if;
      for A of G.Everything loop
         Free_Actor (A);
      end loop;
      for It of G.All_Items loop
         Free_Item (It);
      end loop;
      for S of G.Stored loop
         Free (S.Level);
      end loop;
      Free (G.Level);
      Free_Game (G);
   end Free;

end Delve.Rules;
