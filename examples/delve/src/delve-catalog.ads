with Delve.Colors; use Delve.Colors;

--  Every kind of creature and item, as tables indexed by enumerations: a misspelt kind is a compile error, and an
--  item's fields depend on its class through the record's discriminant.
package Delve.Catalog is

   type Name_Access is not null access constant String;

   ----------
   -- Dice --
   ----------

   --  A roll such as 2d4+1: Count dice of Sides sides, plus Bonus.
   type Dice is record
      Count, Sides : Natural := 0;
      Bonus        : Integer := 0;
   end record;

   function D (Count, Sides : Positive; Bonus : Integer := 0) return Dice is ((Count, Sides, Bonus));
   function Max (Roll : Dice) return Integer is (Roll.Count * Roll.Sides + Roll.Bonus);
   function Image (Roll : Dice) return String;  --  "2d4+1"

   --------------
   -- Monsters --
   --------------

   type Monster_Id is
     (Player, Rat, Kobold, Jackal, Monkey, Pink_Jelly, Toad, Vampire_Bat, Goblin, Goblin_Archer, Acid_Mound, Centipede,
      Ogre, Zombie, Troll, Wraith);

   type Flag is
     (Flees,         --  runs away when badly hurt
      Steals,        --  steals an item and runs off with it
      Splits,        --  splits in two when hit
      Erratic,       --  flits about unpredictably
      Drains,        --  heals itself by the damage it does
      Ranged,        --  shoots from a distance
      Corrodes,      --  acid damages weapons that hit it and armour it hits
      Regenerates);  --  heals four times as fast

   type Flag_Set is array (Flag) of Boolean with Pack;

   NO_FLAGS : constant Flag_Set := [others => False];

   type Monster_Kind is record
      Name         : Name_Access;
      Glyph        : Character;
      Color        : Colors.Color;
      HP           : Positive;
      Defense      : Natural;   --  makes the creature harder to hit
      Accuracy     : Positive;  --  percent chance to hit a target with no defence
      Damage       : Dice;
      Verb         : Name_Access;
      Move_Speed   : Positive;  --  ticks to take a step
      Attack_Speed : Positive;  --  ticks to make an attack
      Min_Depth    : Natural;
      Max_Depth    : Natural;
      Frequency    : Natural;   --  how common, relative to the others; 0 never appears by chance
      Flags        : Flag_Set;
      Shot_Range   : Natural;   --  how far a ranged attacker can shoot
   end record
     with Dynamic_Predicate =>
       Max (Monster_Kind.Damage) > 0
       and then (Monster_Kind.Frequency = 0 or else Monster_Kind.Min_Depth <= Monster_Kind.Max_Depth)
       and then (not Monster_Kind.Flags (Ranged) or else Monster_Kind.Shot_Range > 1);

   type Monster_Table is array (Monster_Id) of Monster_Kind;

   MONSTERS : constant Monster_Table;

   -----------
   -- Items --
   -----------

   type Item_Class is (Weapon, Armor, Potion, Scroll, Food, Amulet);

   CLASS_GLYPHS : constant array (Item_Class) of Character := ['(', '[', '!', '?', ':', ','];

   type Effect is
     (Heal, Life, Haste, Telepathy, Confusion, Paralysis, Hallucination, Descend, Teleport, Magic_Map, Summon,
      Aggravate,
      Enchant, Identify);

   --  Which items an effect must be aimed at, if any.
   type Target_Filter is (No_Target, Enchantable, Unknown);

   type Item_Kind (Class : Item_Class := Weapon) is record
      Name      : Name_Access;
      Color     : Colors.Color := WHITE;  --  potions and scrolls take theirs from their flavour
      Frequency : Natural := 0;
      Min_Depth : Natural := 1;
      case Class is
         when Weapon =>
            Damage       : Dice;
            Accuracy     : Integer := 0;  --  added to the wielder's
            Attack_Speed : Natural := 0;  --  ticks per attack, if not the wielder's own
         when Armor =>
            Armor_Value : Positive;
         when Potion | Scroll =>
            Effect_Of : Effect;
            Power     : Natural := 0;  --  how strong; its meaning depends on the effect
            Target    : Target_Filter := No_Target;
         when Food =>
            Nutrition : Positive;
         when Amulet =>
            null;
      end case;
   end record;

   type Item_Id is
     (Dagger, Sword, Axe, Broadsword, War_Hammer, Leather_Armor, Scale_Mail, Banded_Mail, Plate_Armor, Healing,
      Haste_Self, Telepathy, Life, Confusion, Paralysis, Hallucination, Descent, Enchanting, Identify, Teleportation,
      Magic_Mapping, Aggravate_Monsters, Summon_Monsters, Sunstone, Ration, Mango);

   type Item_Table is array (Item_Id) of Item_Kind;

   ITEMS : constant Item_Table;

   --  The amulet at the bottom of the dungeon, which wins the game when carried out.
   AMULET_ID : constant Item_Id := Sunstone;

private

   function "+" (Text : String) return Name_Access is (new String'(Text));

   MONSTERS : constant Monster_Table :=
     [Player        => (+"you", '@', WHITE, 40, 0, 100, D (1, 3), +"hit", 100, 100, 0, 0, 0, NO_FLAGS, 0),
      Rat           => (+"rat", 'r', RGB (160, 130, 112), 6, 0, 70, D (1, 3), +"bites", 100, 100, 1, 5, 10,
                        [Flees => True, others => False], 0),
      Kobold        => (+"kobold", 'k', RGB (120, 160, 90), 7, 0, 70, D (1, 4), +"clubs", 100, 100, 1, 5, 10,
                        [Flees => True, others => False], 0),
      Jackal        => (+"jackal", 'j', RGB (200, 160, 90), 8, 3, 70, D (2, 2), +"bites", 50, 100, 1, 5, 8,
                        [Flees => True, others => False], 0),
      Monkey        => (+"monkey", 'm', RGB (180, 140, 100), 12, 17, 100, D (1, 3), +"tweaks", 100, 100, 2, 7, 6,
                        [Steals => True, others => False], 0),
      Pink_Jelly    => (+"pink jelly", 'J', RGB (230, 150, 200), 50, 0, 50, D (1, 3), +"smears", 100, 100, 3, 8, 5,
                        [Splits => True, others => False], 0),
      Toad          => (+"toad", 't', RGB (100, 170, 80), 18, 0, 90, D (1, 4), +"slimes", 100, 100, 2, 6, 6,
                        NO_FLAGS, 0),
      Vampire_Bat   => (+"vampire bat", 'v', RGB (140, 90, 160), 18, 20, 100, D (1, 5, 1), +"bites", 50, 100, 4, 10, 5,
                        [Erratic | Drains => True, others => False], 0),
      Goblin        => (+"goblin", 'g', RGB (120, 170, 100), 15, 10, 70, D (2, 3, 1), +"slashes", 100, 100, 3, 8, 8,
                        NO_FLAGS, 0),
      Goblin_Archer => (+"goblin archer", 'g', RGB (180, 200, 120), 12, 10, 70, D (1, 4, 1), +"stabs", 100, 100,
                        4, 9, 5, [Ranged | Flees => True, others => False], 7),
      Acid_Mound    => (+"acid mound", 'a', RGB (160, 220, 80), 15, 10, 70, D (1, 3), +"slimes", 100, 100, 3, 8, 5,
                        [Corrodes => True, others => False], 0),
      Centipede     => (+"centipede", 'c', RGB (200, 180, 100), 20, 20, 100, D (1, 5), +"bites", 200, 100, 4, 9, 5,
                        NO_FLAGS, 0),
      Ogre          => (+"ogre", 'O', RGB (180, 140, 80), 55, 60, 125, D (3, 3, 6), +"cudgels", 100, 200, 6, 10, 6,
                        NO_FLAGS, 0),
      Zombie        => (+"zombie", 'Z', RGB (140, 160, 120), 80, 0, 100, D (2, 4, 5), +"batters", 200, 100, 6, 10, 4,
                        NO_FLAGS, 0),
      Troll         => (+"troll", 'T', RGB (100, 160, 120), 65, 70, 125, D (3, 4, 7), +"clobbers", 100, 100, 8, 10, 4,
                        [Regenerates => True, others => False], 0),
      Wraith        => (+"wraith", 'W', RGB (200, 200, 230), 50, 60, 120, D (2, 4, 5), +"lashes", 50, 100, 8, 10, 4,
                        NO_FLAGS, 0)];

   STEEL : constant Color := RGB (200, 200, 210);

   ITEMS : constant Item_Table :=
     [Dagger             => (Weapon, +"dagger", STEEL, 4, 1, D (1, 2, 2), 0, 0),
      Sword              => (Weapon, +"sword", STEEL, 4, 2, D (2, 3, 4), 0, 0),
      Axe                => (Weapon, +"axe", STEEL, 3, 2, D (2, 4, 2), -5, 0),
      Broadsword         => (Weapon, +"broadsword", STEEL, 2, 5, D (3, 3, 8), -15, 0),
      War_Hammer         => (Weapon, +"war hammer", STEEL, 2, 4, D (3, 4, 9), 0, 200),
      Leather_Armor      => (Armor, +"leather armor", RGB (180, 140, 90), 4, 1, 30),
      Scale_Mail         => (Armor, +"scale mail", RGB (160, 160, 170), 3, 3, 50),
      Banded_Mail        => (Armor, +"banded mail", RGB (160, 160, 170), 2, 5, 70),
      Plate_Armor        => (Armor, +"plate armor", RGB (220, 220, 230), 1, 7, 110),
      Healing            => (Potion, +"healing", WHITE, 30, 1, Heal, 0, No_Target),
      Haste_Self         => (Potion, +"haste self", WHITE, 10, 1, Haste, 25, No_Target),
      Telepathy          => (Potion, +"telepathy", WHITE, 20, 1, Telepathy, 300, No_Target),
      Life               => (Potion, +"life", WHITE, 2, 4, Life, 10, No_Target),
      Confusion          => (Potion, +"confusion", WHITE, 15, 1, Confusion, 10, No_Target),
      Paralysis          => (Potion, +"paralysis", WHITE, 10, 2, Paralysis, 10, No_Target),
      Hallucination      => (Potion, +"hallucination", WHITE, 10, 1, Hallucination, 300, No_Target),
      Descent            => (Potion, +"descent", WHITE, 15, 1, Descend, 0, No_Target),
      Enchanting         => (Scroll, +"enchanting", WHITE, 30, 1, Enchant, 0, Enchantable),
      Identify           => (Scroll, +"identify", WHITE, 25, 1, Identify, 0, Unknown),
      Teleportation      => (Scroll, +"teleportation", WHITE, 10, 1, Teleport, 0, No_Target),
      Magic_Mapping      => (Scroll, +"magic mapping", WHITE, 12, 1, Magic_Map, 0, No_Target),
      Aggravate_Monsters => (Scroll, +"aggravate monsters", WHITE, 8, 2, Aggravate, 0, No_Target),
      Summon_Monsters    => (Scroll, +"summon monsters", WHITE, 8, 2, Summon, 3, No_Target),
      Sunstone           => (Amulet, +"Sunstone Amulet", RGB (255, 215, 0), 0, 1),
      Ration             => (Food, +"ration of food", RGB (200, 160, 100), 6, 1, 1800),
      Mango              => (Food, +"mango", RGB (240, 160, 40), 3, 1, 1000)];

end Delve.Catalog;
