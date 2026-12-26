with Ada.Containers.Vectors;
with Ada.Strings.Unbounded;
with Interfaces;
with Delve.Catalog;  use Delve.Catalog;
with Delve.Colors;   use Delve.Colors;
with Delve.Dungeon;  use Delve.Dungeon;
with Delve.Geometry; use Delve.Geometry;
with Delve.Pathfind;
with Delve.Random;

--  The rules of the game, ported from Delve, a Brogue-like written in Go. Nothing here knows about
--  Godot: the AdaDelve class draws a Game and turns key presses into Actions.
package Delve.Rules is

   use Ada.Strings.Unbounded;

   MAX_DEPTH    : constant := 10;   --  where the amulet lies
   MAX_PACK     : constant := 26;   --  one item per letter
   NORMAL_SPEED : constant := 100;  --  ticks in a turn
   HUNGRY_AT    : constant := 300;

   -----------
   -- Items --
   -----------

   type Item is record
      ID       : Natural;
      Kind     : Item_Id;
      Pos      : Point;          --  where it lies, when on the floor
      Enchant  : Integer := 0;
      Equipped : Boolean := False;
      Dropped  : Boolean := False;  --  the player put it down, so exploring won't fetch it again
   end record;

   type Item_Access is access Item;

   package Item_Vectors is new Ada.Containers.Vectors (Positive, Item_Access);

   function Class (It : Item) return Item_Class is (ITEMS (It.Kind).Class);
   function Equippable (It : Item) return Boolean is (Class (It) in Weapon | Armor);
   function Usable (It : Item) return Boolean is (Class (It) in Potion | Scroll | Food);

   ------------
   -- Actors --
   ------------

   type AI_State is (Sleeping, Wandering, Hunting, Fleeing);

   type Status is (Hasted, Confused, Paralyzed, Telepathic, Hallucinating);

   type Status_Ticks is array (Status) of Integer;

   --  The player or a monster: anything that takes turns.
   type Actor is record
      ID         : Natural;
      Kind       : Monster_Id;
      Pos        : Point;
      HP, Max_HP : Integer;
      Next_Turn  : Long_Long_Integer := 0;  --  the tick at which it next acts
      Regen      : Natural := 0;            --  ticks banked towards a hit point
      Pack       : Item_Vectors.Vector;
      Statuses   : Status_Ticks := [others => 0];  --  ticks left of each
      State      : AI_State := Sleeping;
      Target     : Point;                   --  a wander goal
      Lost_Track : Natural := 0;            --  turns since a hunter last saw the player
   end record;

   type Actor_Access is access Actor;

   package Actor_Vectors is new Ada.Containers.Vectors (Positive, Actor_Access);

   function Is_Player (A : Actor) return Boolean is (A.Kind = Player);
   function Alive (A : Actor) return Boolean is (A.HP > 0);
   function Has (A : Actor; S : Status) return Boolean is (A.Statuses (S) > 0);
   function Kind_Of (A : Actor) return Monster_Kind is (MONSTERS (A.Kind));

   function Weapon_Of (A : Actor) return Item_Access;  --  null if none is wielded
   function Armor_Of (A : Actor) return Item_Access;
   function Defense (A : Actor) return Natural;

   -------------
   -- Actions --
   -------------

   type Action_Kind is (Move, Wait, Attack, Pick_Up, Drop, Equip, Use_Item);

   --  What an actor does with its turn. The player and the monsters use the same actions.
   type Action (Kind : Action_Kind := Wait) is record
      case Kind is
         when Move =>
            Dir : Point;
         when Attack =>
            Victim : Actor_Access;
         when Drop | Equip | Use_Item =>
            Item : Item_Access;
            Aim  : Item_Access;  --  Use: the item the effect is aimed at, when it needs one
         when Wait | Pick_Up =>
            null;
      end case;
   end record;

   --  Why an action did not happen, if it did not; then no time passed.
   type Outcome is
     (Done, Game_Over, Blocked, No_Target, Need_Amulet, Need_Target, Not_Carrying, Cannot_Use, Invalid_Target,
      Pack_Full, Nothing_Here, No_Room, Cannot_Equip, Explored, No_Path, Arrived, Danger);

   function Explain (What : Outcome) return String;  --  "you aren't carrying that"

   type Result is record
      What : Outcome := Done;
      Tile : Dungeon.Tile := Floor;  --  for Blocked: what was in the way
   end record;

   OK : constant Result := (Done, Floor);

   function Fails (R : Result) return Boolean is (R.What /= Done);

   --------------
   -- The game --
   --------------

   type Message is record
      Text  : Unbounded_String;
      Color : Colors.Color;
      Tick  : Long_Long_Integer;
      Count : Positive := 1;  --  how many times in a row it was logged
   end record;

   package Message_Vectors is new Ada.Containers.Vectors (Positive, Message);

   --  A level and everything on it, kept while the player is elsewhere.
   type Level_State is record
      Level  : Level_Access;
      Actors : Actor_Vectors.Vector;  --  everyone but the player
      Items  : Item_Vectors.Vector;
   end record;

   type Level_States is array (1 .. MAX_DEPTH) of Level_State;

   type Light_Sum is record
      R, G, B : Integer := 0;
   end record;

   type Light_Sum_Map is array (X_Index, Y_Index) of Light_Sum;
   type Light_Map is array (X_Index, Y_Index) of Color;
   type Flavor_Map is array (Item_Id) of Natural;
   type Title_Map is array (Item_Id) of Unbounded_String;
   type Known_Map is array (Item_Id) of Boolean;

   type Game is limited record
      Seed       : Interfaces.Unsigned_64;
      Now        : Long_Long_Integer := 0;  --  the time in ticks
      Level      : Level_Access;
      Player     : Actor_Access;
      Actors     : Actor_Vectors.Vector;    --  everyone on the current level, the player too
      Items      : Item_Vectors.Vector;     --  items lying on its floor
      Messages   : Message_Vectors.Vector;
      Epitaph    : Unbounded_String;        --  how the game ended, once it has
      Won        : Boolean := False;
      Kills      : Natural := 0;
      Deepest    : Natural := 0;
      Stored     : Level_States;            --  levels visited, while the player is on another
      Nutrition  : Integer;                 --  turns of food left in the stomach
      Flavor     : Flavor_Map := [others => 0];  --  which potion flavour each potion kind has
      Title      : Title_Map;               --  each scroll kind's title
      Known      : Known_Map := [others => False];

      RNG          : Random.Generator;
      Next_ID      : Natural := 0;
      Digest_Ticks : Natural := 0;
      Visible      : Flag_Map := [others => [others => False]];  --  in sight and lit
      In_Sight     : Flag_Map := [others => [others => False]];  --  a clear line to the player
      Light        : Light_Map;
      Static_Light : Light_Sum_Map;
      Static_For   : Level_Access;          --  the level Static_Light is for
      Player_Map   : Pathfind.Dist_Map (X_Index, Y_Index);  --  distance from each cell to the player
      Flee_Map     : Pathfind.Dist_Map (X_Index, Y_Index);
      Flee_Valid   : Boolean := False;      --  Flee_Map is built when first needed after the player acts
      Stealth      : Natural := 0;          --  how far away monsters notice the player this turn
      Everything   : Actor_Vectors.Vector;  --  every actor ever made, to free at the end
      All_Items    : Item_Vectors.Vector;
   end record;

   type Game_Access is access Game;

   --  A new game; the seed decides every random choice.
   function New_Game (Seed : Interfaces.Unsigned_64) return Game_Access;

   procedure Free (G : in out Game_Access);

   --  Perform the player's action, then let every other actor act until it is the player's turn again. If the action
   --  fails, no time passes and the result says why.
   function Do_Action (G : in out Game; Act : Action) return Result;

   function Over (G : Game) return Boolean is (not Alive (G.Player.all) or else G.Won);

   procedure Log (G : in out Game; Color : Colors.Color; Text : String);

   --  The player's next step towards the nearest unexplored place or unfetched item, or Explored.
   function Explore (G : in out Game; Act : out Action) return Result;

   --  The next step along the shortest known route to Goal.
   function Travel (G : in out Game; Goal : Point; Act : out Action) return Result;

   --  The same two without the check for hunting monsters: the autopilot fights its way through.
   function Explore_Step (G : in out Game; Act : out Action) return Result;
   function Travel_Step (G : in out Game; Goal : Point; Act : out Action) return Result;

   function Can_See (G : Game; P : Point) return Boolean is (In_Bounds (P) and then G.Visible (P.X, P.Y));
   function Light_At (G : Game; P : Point) return Color is (if In_Bounds (P) then G.Light (P.X, P.Y) else WHITE);
   function Actor_At (G : Game; P : Point) return Actor_Access;
   function Item_At (G : Game; P : Point) return Item_Access;
   function Visible_Monsters (G : Game) return Actor_Vectors.Vector;
   function Has_Amulet (G : Game) return Boolean;
   function Known_Down_Stairs (G : Game) return Boolean is (G.Level.Explored (G.Level.Down.X, G.Level.Down.Y));

   function Item_Name (G : Game; It : Item) return String;   --  as the player knows it: "pink potion"
   function Item_Color (G : Game; It : Item) return Color;
   function Item_Label (G : Game; It : Item) return String;  --  the name, and whether it is in use
   function Is_Known (G : Game; It : Item) return Boolean;
   function With_Article (Name : String) return String;      --  "an axe", "the Sunstone Amulet"
   function Hunger_Status (G : Game) return String;          --  "Hungry", or ""

   --  The items in the player's pack that the effect of It may be aimed at.
   function Choices (G : Game; It : Item) return Item_Vectors.Vector;

   function Status_Name (S : Status) return String;          --  "Hasted"

   function Img (N : Long_Long_Integer) return String;       --  Image without the leading space

end Delve.Rules;
