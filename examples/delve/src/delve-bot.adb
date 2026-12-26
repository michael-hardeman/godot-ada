with Delve.Catalog;  use Delve.Catalog;
with Delve.Dungeon;
with Delve.Geometry; use Delve.Geometry;

package body Delve.Bot is

   procedure Arm (G : in out Game) is
   begin
      G.Player.Pack (1).Kind := War_Hammer;
      G.Player.Pack (1).Enchant := 5;
      G.Player.Pack (2).Kind := Plate_Armor;
      G.Player.Pack (2).Enchant := 5;
   end Arm;

   function Strength (It : Item) return Integer is (Max (ITEMS (It.Kind).Damage) + It.Enchant);

   function Choose (G : in out Game) return Action is
      Weapon_Item : Item_Access;  --  the best weapon we have, wielded or not
      Target      : Actor_Access;
      Act         : Action;
      Goal        : Point;
      Urgent      : Boolean := False;
   begin
      for It_Index in 1 .. G.Player.Pack.Last_Index loop
         declare
            It : constant Item_Access := G.Player.Pack.Element (It_Index);
         begin
            if Class (It.all) = Weapon
              and then (Weapon_Item = null or else Strength (It.all) > Strength (Weapon_Item.all))
            then
               Weapon_Item := It;
            end if;
         end;
      end loop;
      --  Fight the weakest neighbour first, to thin the crowd.
      for M_Index in 1 .. G.Actors.Last_Index loop
         declare
            M : constant Actor_Access := G.Actors.Element (M_Index);
         begin
            if not Is_Player (M.all) and then Chebyshev (M.Pos, G.Player.Pos) = 1
              and then Delve.Dungeon.Can_Step (G.Level.all, G.Player.Pos, M.Pos)
              and then (Target = null or else M.HP < Target.HP)
            then
               Target := M;
            end if;
         end;
      end loop;
      if Target /= null then
         --  Punch acid mounds, so they don't eat the weapon.
         if Weapon_Item /= null and then Kind_Of (Target.all).Flags (Corrodes) = Weapon_Item.Equipped then
            return (Equip, Weapon_Item, null);
         end if;
         return (Move, Target.Pos - G.Player.Pos);
      end if;
      if Weapon_Item /= null and then not Weapon_Item.Equipped then
         return (Equip, Weapon_Item, null);
      end if;
      for It_Index in 1 .. G.Player.Pack.Last_Index loop
         declare
            It : constant Item_Access := G.Player.Pack.Element (It_Index);
         begin
            case Class (It.all) is
               when Food =>
                  if G.Nutrition < HUNGRY_AT then
                     return (Use_Item, It, null);
                  end if;
               when Potion | Scroll =>
                  return (Use_Item, It, null);  --  try everything, as soon as we find it
               when Weapon | Armor =>
                  if not It.Equipped and then It /= Weapon_Item then
                     return (Drop, It, null);
                  end if;
               when Amulet =>
                  null;
            end case;
         end;
      end loop;
      --  Explore everything, then take the stairs down. At the bottom go for the amulet; once we have it, head up.
      Goal := G.Level.Down;
      if G.Level.Depth = MAX_DEPTH and then not Has_Amulet (G) then
         Goal := G.Level.Down_Start;
         Urgent := True;
      end if;
      if Has_Amulet (G) then
         Goal := G.Level.Up;
         Urgent := True;
      end if;
      declare
         Known : constant Boolean := G.Level.Explored (Goal.X, Goal.Y);
      begin
         if Urgent and then Known and then not Fails (Travel_Step (G, Goal, Act)) then
            return Act;
         end if;
         if not Fails (Explore_Step (G, Act)) then
            return Act;
         end if;
         if Known and then not Fails (Travel_Step (G, Goal, Act)) then
            return Act;
         end if;
      end;
      return (Kind => Wait);
   end Choose;

   function Play_Turn (G : in out Game; Cheat : Boolean) return Result is
      Act : Action;
      R   : Result;
   begin
      if Cheat then
         G.Player.Max_HP := 500;
         G.Player.HP := G.Player.Max_HP;
         G.Nutrition := Integer'Max (G.Nutrition, HUNGRY_AT + 1);
      end if;
      Act := Choose (G);
      R := Do_Action (G, Act);
      if R.What = Need_Target then
         declare
            Options : constant Item_Vectors.Vector := Choices (G, Act.Item.all);
         begin
            R := Do_Action
              (G, (if Options.Is_Empty then (Drop, Act.Item, null) else (Use_Item, Act.Item, Options (1))));
         end;
      end if;
      return (if R.What in Blocked | Game_Over | No_Room then OK else R);
   end Play_Turn;

end Delve.Bot;
