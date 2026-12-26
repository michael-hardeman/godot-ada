with Godot.Global_Scope;
with Ada.Characters.Handling;
with Ada.Numerics.Long_Elementary_Functions;
with Ada.Real_Time;
with Ada.Strings.Unbounded;
with Interfaces;
with Godot.Object;
with Delve.Bot;
with Delve.Catalog;  use Delve.Catalog;
with Delve.Colors;   use Delve.Colors;
with Delve.Dungeon;  use Delve.Dungeon;
with Delve.Geometry; use Delve.Geometry;

package body Delve.Screen is

   use Godot;
   use Delve.Rules;
   use Ada.Strings.Unbounded;

   STEP_SECONDS    : constant := 0.025;  --  the pause between steps when exploring or travelling
   ANIMATE_SECONDS : constant := 0.12;   --  how often the liquids shimmer

   TELEPATHY_COLOR : constant Colors.Color := RGB (200, 120, 255);
   MEMORY_TINT     : constant Colors.Color := RGB (15, 20, 55);
   DIM_TEXT        : constant Colors.Color := RGB (120, 120, 120);
   TEXT_COLOR      : constant Colors.Color := RGB (200, 200, 200);
   ERROR_COLOR     : constant Colors.Color := RGB (230, 120, 120);

   function To_Godot (C : Colors.Color) return Godot.Color is
     (Float (C.R) / 255.0, Float (C.G) / 255.0, Float (C.B) / 255.0, 1.0);

   function Capitalize (S : String) return String is
     (if S = "" then S else Ada.Characters.Handling.To_Upper (S (S'First)) & S (S'First + 1 .. S'Last));

   function Int (N : Integer) return Variant is (To_Variant (Long_Long_Integer (N)));

   -------------
   -- Drawing --
   -------------

   --  A surface under a light; a little extra brightness keeps well-lit places their true colours.
   function Lit (C, Light : Colors.Color) return Colors.Color is (Scale (Mul (C, Light), 1.3));

   --  Creatures and items stay at least half their true brightness, so they stand out in the gloom.
   function Lit_Thing (C, Light : Colors.Color) return Colors.Color is (Lerp (Lit (C, Light), C, 0.5));

   --  Cells seen before but not now, dimmed and tinted the way Brogue shows its map memory.
   function Remembered (C : Colors.Color) return Colors.Color is
     (Lerp (Scale (Desaturate (C, 0.7), 0.6), MEMORY_TINT, 0.4));

   --  Liquids ripple: their background brightness follows a wave moving across the map.
   function Shimmer (T : Tile; P : Point; Clock : Long_Float; Bg : Colors.Color) return Colors.Color is
      use Ada.Numerics.Long_Elementary_Functions;
      Amount : constant Long_Float :=
        (case T is
            when Deep_Water | Shallow_Water => 0.35,
            when Lava                       => 0.5,
            when Fungus                     => 0.2,
            when others                     => 0.0);
      Wave   : Long_Float;
   begin
      if Amount = 0.0 then
         return Bg;
      end if;
      Wave := 0.5 + 0.5 * Sin (Clock * 2.5 + Long_Float (P.X) * 0.6 + Long_Float (P.Y) * 0.9);
      return Lerp (Bg, Scale (Bg, 1.8), Wave * Amount);
   end Shimmer;

   type Cell is record
      Glyph  : Character := ' ';
      Fg, Bg : Colors.Color := BLACK;
   end record;

   type Cell_Map is array (X_Index, Y_Index) of Cell;

   --  How an actor looks, which isn't how it really looks to a hallucinating player.
   procedure Appearance (Self : in out Screen; A : Actor; Glyph : out Character; Tint : out Colors.Color) is
      use Delve.Random;
   begin
      Glyph := Kind_Of (A).Glyph;
      Tint := Kind_Of (A).Color;
      if not Is_Player (A) and then Has (Self.Game.Player.all, Hallucinating) then
         Glyph := Character'Val (Character'Pos ('a') + Int_N (Self.Looks, 26));
         Tint := RGB (Int_N (Self.Looks, 256), Int_N (Self.Looks, 256), Int_N (Self.Looks, 256));
      end if;
   end Appearance;

   procedure Compose (Self : in out Screen; Cells : out Cell_Map) is
      G : Game renames Self.Game.all;
      L : Level renames G.Level.all;
   begin
      Cells := [others => [others => <>]];
      for Y in Y_Index loop
         for X in X_Index loop
            declare
               P    : constant Point := (X, Y);
               Info : Tile_Info renames TILES (L.Tiles (X, Y));
            begin
               if Can_See (G, P) then
                  Cells (X, Y) := (Info.Glyph, Lit (Info.Fg, Light_At (G, P)),
                                   Shimmer (L.Tiles (X, Y), P, Self.Clock, Lit (Info.Bg, Light_At (G, P))));
               elsif L.Explored (X, Y) then
                  Cells (X, Y) := (Info.Glyph, Remembered (Info.Fg), Remembered (Info.Bg));
               end if;
            end;
         end loop;
      end loop;
      for It_Index in 1 .. G.Items.Last_Index loop
         declare
            It : constant Item_Access := G.Items.Element (It_Index);
         begin
            declare
               P    : constant Point := It.Pos;
               Tint : constant Colors.Color := Item_Color (G, It.all);
               Bg   : constant Colors.Color := TILES (L.Tiles (P.X, P.Y)).Bg;
            begin
               if Can_See (G, P) then
                  Cells (P.X, P.Y) := (CLASS_GLYPHS (Class (It.all)), Lit_Thing (Tint, Light_At (G, P)),
                                       Lit (Bg, Light_At (G, P)));
               elsif L.Explored (P.X, P.Y) then
                  Cells (P.X, P.Y) := (CLASS_GLYPHS (Class (It.all)), Remembered (Tint), Remembered (Bg));
               end if;
            end;
         end;
      end loop;
      for A_Index in 1 .. G.Actors.Last_Index loop
         declare
            A : constant Actor_Access := G.Actors.Element (A_Index);
         begin
            declare
               P     : constant Point := A.Pos;
               Glyph : Character;
               Tint  : Colors.Color;
            begin
               Appearance (Self, A.all, Glyph, Tint);
               if Can_See (G, P) then
                  Cells (P.X, P.Y) := (Glyph, Lit_Thing (Tint, Light_At (G, P)),
                                       Lit (TILES (L.Tiles (P.X, P.Y)).Bg, Light_At (G, P)));
               elsif Has (G.Player.all, Telepathic) then
                  Cells (P.X, P.Y) := (Glyph, TELEPATHY_COLOR, BLACK);
               end if;
            end;
         end;
      end loop;
   end Compose;

   procedure Draw (Self : in out Screen) is
      Cells    : Cell_Map;
      Canvas   : RID;
      Ascent   : Float;
      Baseline : Float;
      Unused   : Float;
   begin
      if Self.Game = null then
         return;
      end if;
      if Self.Font.Is_Null then
         Self.Font := Godot.Font.Font (Self.Get_Theme_Default_Font);
      end if;
      Canvas := Self.Get_Canvas_Item;
      Ascent := Self.Font.Get_Ascent (Self.Font_Size);
      Baseline := (Self.Cell_H - Ascent - Self.Font.Get_Descent (Self.Font_Size)) / 2.0 + Ascent;
      Compose (Self, Cells);
      Self.Draw_Rect (((0.0, 0.0), (Self.Cell_W * Float (WIDTH), Self.Cell_H * Float (HEIGHT))), (0.0, 0.0, 0.0, 1.0));
      for Y in Y_Index loop
         for X in X_Index loop
            declare
               C      : Cell renames Cells (X, Y);
               Corner : constant Vector2 := (Float (X) * Self.Cell_W, Float (Y) * Self.Cell_H);
               Glyph  : constant Wide_Wide_Character := Wide_Wide_Character'Val (Character'Pos (C.Glyph));
            begin
               if C.Bg /= BLACK then
                  Self.Draw_Rect ((Corner, (Self.Cell_W, Self.Cell_H)), To_Godot (C.Bg));
               end if;
               if C.Glyph /= ' ' then
                  Unused := Self.Font.Draw_Char
                    (Canvas,
                     (Corner.X + (Self.Cell_W - Self.Font.Get_Char_Size (Glyph, Self.Font_Size).X) / 2.0,
                      Corner.Y + Baseline),
                     Glyph, Self.Font_Size, To_Godot (C.Fg));
               end if;
            end;
         end loop;
      end loop;
   end Draw;

   ------------
   -- Acting --
   ------------

   package Changed_Signal is new Screen_Class.Signal_0 ("changed");
   package Game_Over_Signal is new Screen_Class.Signal_1 (Boolean, "game_over", "won");
   package Need_Target_Signal is new Screen_Class.Signal_1 (Long_Long_Integer, "need_target", "index");

   procedure Report (Self : in out Screen) is
   begin
      Self.Queue_Redraw;
      Changed_Signal.Emit (Self);
      if Over (Self.Game.all) and then not Self.Reported then
         Self.Reported := True;
         Self.Auto := Off;
         Game_Over_Signal.Emit (Self, Self.Game.Won);
      end if;
   end Report;

   function Timed_Action (Self : in out Screen; Act : Action) return Result is
      use Ada.Real_Time;
      Start : constant Time := Clock;
      R     : constant Result := Do_Action (Self.Game.all, Act);
   begin
      Self.Turn_Usec := Long_Long_Integer (To_Duration (Clock - Start) * 1_000_000);
      return R;
   end Timed_Action;

   --  Do the player's action and say what went wrong, if anything did.
   procedure Act (Self : in out Screen; What : Action) is
      G : Game renames Self.Game.all;
      R : constant Result := Timed_Action (Self, What);
   begin
      case R.What is
         when Done | Game_Over =>
            null;
         when Need_Target =>
            Log (G, TEXT_COLOR, "You " & (if Class (What.Item.all) = Potion then "drink" else "read") & " the "
                 & Item_Name (G, What.Item.all) & ". Choose an item.");
            Need_Target_Signal.Emit (Self, Long_Long_Integer (G.Player.Pack.Find_Index (What.Item) - 1));
         when Blocked =>
            if R.Tile = Deep_Water then
               Log (G, ERROR_COLOR, "You would drown in the deep water.");
            elsif R.Tile = Lava then
               Log (G, ERROR_COLOR, "That would be certain death!");
            end if;
         when others =>
            Log (G, ERROR_COLOR, Capitalize (Explain (R.What)) & ".");
      end case;
      Report (Self);
   end Act;

   --  One step of exploring or travelling. False when it is time to stop: there is nowhere left to go, something
   --  hurt the player, or a new monster came into view.
   function Auto_Step (Self : in out Screen) return Boolean is
      G    : Game renames Self.Game.all;
      Next : Action;
      R    : Result;
      HP   : constant Integer := G.Player.HP;
   begin
      R := (if Self.Auto = Exploring then Explore (G, Next) else Travel (G, G.Level.Down, Next));
      case R.What is
         when Done =>
            null;
         when Explored =>
            Log (G, DIM_TEXT, "Explored this level.");
            return False;
         when Arrived | Blocked =>
            return False;
         when others =>
            Log (G, ERROR_COLOR, Capitalize (Explain (R.What)) & ".");
            return False;
      end case;
      if Fails (Timed_Action (Self, Next)) or else G.Player.HP < HP then
         return False;
      end if;
      for M of Visible_Monsters (G) loop
         if not Self.Seen.Contains (M) then
            Log (G, TEXT_COLOR, "You see " & With_Article (Kind_Of (M.all).Name.all) & ".");
            return False;
         end if;
      end loop;
      return True;
   end Auto_Step;

   procedure Start_Auto (Self : in out Screen; Mode : Auto_Mode) is
   begin
      if Over (Self.Game.all) then
         return;
      end if;
      if Mode = To_Stairs and then not Known_Down_Stairs (Self.Game.all) then
         Log (Self.Game.all, DIM_TEXT, "You haven't found the way down yet.");
         Report (Self);
         return;
      end if;
      Self.Seen := Visible_Monsters (Self.Game.all);
      Self.Auto := Mode;
      Self.Since_Step := 0.0;
      if not Auto_Step (Self) then
         Self.Auto := Off;
      end if;
      Report (Self);
   end Start_Auto;

   procedure Process (Self : in out Screen; Delta_Value : Long_Float) is
   begin
      if Self.Game = null then
         return;
      end if;
      Self.Clock := Self.Clock + Delta_Value;
      Self.Since_Draw := Self.Since_Draw + Delta_Value;
      if Self.Since_Draw >= ANIMATE_SECONDS then
         Self.Since_Draw := 0.0;
         Self.Queue_Redraw;
      end if;
      if Self.Auto /= Off then
         Self.Since_Step := Self.Since_Step + Delta_Value;
         if Self.Since_Step >= STEP_SECONDS then
            Self.Since_Step := 0.0;
            if not Auto_Step (Self) then
               Self.Auto := Off;
            end if;
            Report (Self);
         end if;
      end if;
   end Process;

   procedure New_Game (Self : in out Screen; Seed : Long_Long_Integer) is
   begin
      Free (Self.Game);
      Self.Game := New_Game (Interfaces.Unsigned_64 (abs Seed));
      Self.Looks := Random.Make (Interfaces.Unsigned_64 (abs Seed), 7);
      Self.Auto := Off;
      Self.Reported := False;
      Self.Seen.Clear;
      Report (Self);
   end New_Game;

   procedure Ready (Self : in out Screen) is
   begin
      if Self.Game = null then
         New_Game (Self, 1);
      end if;
   end Ready;

   procedure Notification (Self : in out Screen; What : Integer) is
   begin
      if What = Object.NOTIFICATION_PREDELETE then
         Free (Self.Game);
      end if;
   end Notification;

   -------------
   -- Methods --
   -------------

   --  The pack item at a 0-based index from GDScript, or null.
   function Pack_Item (Self : Screen; Index : Long_Long_Integer) return Item_Access is
     (if Index in 0 .. Long_Long_Integer (Self.Game.Player.Pack.Length) - 1
      then Self.Game.Player.Pack (Positive (Index + 1)) else null);

   procedure Item_Action (Self : in out Screen; Kind : Action_Kind; Index : Long_Long_Integer;
                          Aim : Item_Access := null) is
      It : constant Item_Access := Pack_Item (Self, Index);
   begin
      if It = null then
         return;
      end if;
      case Kind is
         when Drop   => Act (Self, (Drop, It, null));
         when Equip  => Act (Self, (Equip, It, null));
         when others => Act (Self, (Use_Item, It, Aim));
      end case;
   end Item_Action;

   procedure New_Game_Method (Self : in out Screen; Seed : Long_Long_Integer) renames New_Game;
   package New_Game_Binding is new Screen_Class.Procedure_1
     (Long_Long_Integer, New_Game_Method, "new_game", "seed") with Unreferenced;

   --  move (dx: int, dy: int): a step, or an attack on whoever is there.
   procedure Move_Method (Self : in out Screen; DX, DY : Long_Long_Integer) is
   begin
      Self.Auto := Off;
      Act (Self, (Move, (Integer (Long_Long_Integer'Max (-1, Long_Long_Integer'Min (1, DX))),
                         Integer (Long_Long_Integer'Max (-1, Long_Long_Integer'Min (1, DY))))));
   end Move_Method;
   package Move_Binding is new Screen_Class.Procedure_2
     (Long_Long_Integer, Long_Long_Integer, Move_Method, "move", "dx", "dy") with Unreferenced;

   procedure Rest (Self : in out Screen) is
   begin
      Act (Self, (Kind => Wait));
   end Rest;
   package Rest_Binding is new Screen_Class.Procedure_0 (Rest, "rest") with Unreferenced;

   procedure Pick_Up_Method (Self : in out Screen) is
   begin
      Act (Self, (Kind => Pick_Up));
   end Pick_Up_Method;
   package Pick_Up_Binding is new Screen_Class.Procedure_0 (Pick_Up_Method, "pick_up") with Unreferenced;

   procedure Explore_Method (Self : in out Screen) is
   begin
      Start_Auto (Self, Exploring);
   end Explore_Method;
   package Explore_Binding is new Screen_Class.Procedure_0 (Explore_Method, "explore") with Unreferenced;

   procedure Stairs_Method (Self : in out Screen) is
   begin
      Start_Auto (Self, To_Stairs);
   end Stairs_Method;
   package Stairs_Binding is new Screen_Class.Procedure_0 (Stairs_Method, "travel_to_stairs") with Unreferenced;

   --  stop (): a key press interrupts exploring or travelling.
   procedure Stop (Self : in out Screen) is
   begin
      Self.Auto := Off;
   end Stop;
   package Stop_Binding is new Screen_Class.Procedure_0 (Stop, "stop") with Unreferenced;

   procedure Equip_Method (Self : in out Screen; Index : Long_Long_Integer) is
   begin
      Item_Action (Self, Equip, Index);
   end Equip_Method;
   package Equip_Binding is new Screen_Class.Procedure_1
     (Long_Long_Integer, Equip_Method, "equip", "index") with Unreferenced;

   procedure Drop_Method (Self : in out Screen; Index : Long_Long_Integer) is
   begin
      Item_Action (Self, Drop, Index);
   end Drop_Method;
   package Drop_Binding is new Screen_Class.Procedure_1
     (Long_Long_Integer, Drop_Method, "drop", "index") with Unreferenced;

   procedure Use_Method (Self : in out Screen; Index : Long_Long_Integer) is
   begin
      Item_Action (Self, Use_Item, Index);
   end Use_Method;
   package Use_Binding is new Screen_Class.Procedure_1
     (Long_Long_Integer, Use_Method, "use_item", "index") with Unreferenced;

   --  use_on (index: int, target: int): a scroll aimed at another item, after need_target.
   procedure Use_On (Self : in out Screen; Index, Target : Long_Long_Integer) is
      Aim : constant Item_Access := Pack_Item (Self, Target);
   begin
      if Aim /= null then
         Item_Action (Self, Use_Item, Index, Aim);
      end if;
   end Use_On;
   package Use_On_Binding is new Screen_Class.Procedure_2
     (Long_Long_Integer, Long_Long_Integer, Use_On, "use_on", "index", "target") with Unreferenced;

   --  say (text: String): a line in the message log in dim text, for the UI's own remarks ("Your pack is empty.").
   procedure Say (Self : in out Screen; Text : GString) is
   begin
      Log (Self.Game.all, DIM_TEXT, To_String (Text));
      Report (Self);
   end Say;
   package Say_Binding is new Screen_Class.Procedure_1 (GString, Say, "say", "text") with Unreferenced;

   --  pack () -> [[label, color, glyph, usable, equippable, equipped], ...], in letter order.
   function Pack (Self : in out Screen) return GArray is
      Rows : GArray;
   begin
      for It_Index in 1 .. Self.Game.Player.Pack.Last_Index loop
         declare
            It : constant Item_Access := Self.Game.Player.Pack.Element (It_Index);
         begin
            declare
               Row : GArray;
            begin
               Push_Back (Row, To_Variant (Item_Label (Self.Game.all, It.all)));
               Push_Back (Row, To_Variant (To_Godot (Item_Color (Self.Game.all, It.all))));
               Push_Back (Row, To_Variant (String'(1 => CLASS_GLYPHS (Class (It.all)))));
               Push_Back (Row, To_Variant (Usable (It.all)));
               Push_Back (Row, To_Variant (Equippable (It.all)));
               Push_Back (Row, To_Variant (It.Equipped));
               Push_Back (Rows, To_Variant (Row));
            end;
         end;
      end loop;
      return Rows;
   end Pack;
   package Pack_Binding is new Screen_Class.Function_0 (GArray, Pack, "pack") with Unreferenced;

   --  targets (index: int) -> PackedInt32Array: what the item at index may be aimed at.
   function Targets (Self : in out Screen; Index : Long_Long_Integer) return PackedInt32Array is
      It     : constant Item_Access := Pack_Item (Self, Index);
      Result : PackedInt32Array;
   begin
      if It /= null then
         for Aim of Choices (Self.Game.all, It.all) loop
            Append (Result, Long_Long_Integer (Self.Game.Player.Pack.Find_Index (Aim) - 1));
         end loop;
      end if;
      return Result;
   end Targets;
   package Targets_Binding is new Screen_Class.Function_1
     (Long_Long_Integer, PackedInt32Array, Targets, "targets", "index") with Unreferenced;

   --  messages (count: int) -> [[text, color, recent], ...]: the newest, oldest first; recent ones are from the last
   --  turn.
   function Messages (Self : in out Screen; Count : Long_Long_Integer) return GArray is
      G     : Game renames Self.Game.all;
      Rows  : GArray;
      Wanted : constant Integer := Integer (Long_Long_Integer'Max (0, Long_Long_Integer'Min (100, Count)));
      First  : constant Integer := Integer'Max (1, G.Messages.Last_Index - Wanted + 1);
   begin
      for I in First .. G.Messages.Last_Index loop
         declare
            M    : constant Message := G.Messages (I);
            Text : constant String :=
              To_String (M.Text) & (if M.Count > 1 then " (x" & Img (Long_Long_Integer (M.Count)) & ")" else "");
            Row  : GArray;
         begin
            Push_Back (Row, To_Variant (Text));
            Push_Back (Row, To_Variant (To_Godot (M.Color)));
            Push_Back (Row, To_Variant (M.Tick >= G.Now - NORMAL_SPEED));
            Push_Back (Rows, To_Variant (Row));
         end;
      end loop;
      return Rows;
   end Messages;
   package Messages_Binding is new Screen_Class.Function_1
     (Long_Long_Integer, GArray, Messages, "messages", "count") with Unreferenced;

   --  creatures () -> [[glyph, color, name, state, hp, max_hp], ...]: the player, then each monster in view.
   function Creatures (Self : in out Screen) return GArray is
      G    : Game renames Self.Game.all;
      Rows : GArray;

      procedure Add (A : Actor) is
         Row : GArray;
      begin
         Push_Back (Row, To_Variant (String'(1 => Kind_Of (A).Glyph)));
         Push_Back (Row, To_Variant (To_Godot (Kind_Of (A).Color)));
         Push_Back (Row, To_Variant (Kind_Of (A).Name.all));
         Push_Back (Row, To_Variant (if Is_Player (A) or else A.State = Hunting then ""
                                     else (case A.State is
                                              when Sleeping  => "asleep",
                                              when Wandering => "wandering",
                                              when others    => "fleeing")));
         Push_Back (Row, Int (A.HP));
         Push_Back (Row, Int (A.Max_HP));
         Push_Back (Rows, To_Variant (Row));
      end Add;
   begin
      Add (G.Player.all);
      for M of Visible_Monsters (G) loop
         Add (M.all);
      end loop;
      return Rows;
   end Creatures;
   package Creatures_Binding is new Screen_Class.Function_0 (GArray, Creatures, "creatures") with Unreferenced;

   --  statuses () -> ["Hasted (12)", ...]
   function Statuses (Self : in out Screen) return GArray is
      Rows : GArray;
   begin
      for S in Status loop
         if Self.Game.Player.Statuses (S) / NORMAL_SPEED > 0 then
            Push_Back (Rows, To_Variant (Status_Name (S) & " ("
                       & Img (Long_Long_Integer (Self.Game.Player.Statuses (S) / NORMAL_SPEED)) & ")"));
         end if;
      end loop;
      return Rows;
   end Statuses;
   package Statuses_Binding is new Screen_Class.Function_0 (GArray, Statuses, "statuses") with Unreferenced;

   --  bot_turn (cheat: bool) -> String: one turn of the autopilot, for the self-test; "" or what went wrong.
   function Bot_Turn (Self : in out Screen; Cheat : Boolean) return String is
      R : constant Result := Bot.Play_Turn (Self.Game.all, Cheat);
   begin
      Report (Self);
      return (if Fails (R) then Explain (R.What) else "");
   end Bot_Turn;

   function Bot_Turn_Method (Self : in out Screen; Cheat : Boolean) return GString is (+Bot_Turn (Self, Cheat));
   package Bot_Turn_Binding is new Screen_Class.Function_1
     (Boolean, GString, Bot_Turn_Method, "bot_turn", "cheat") with Unreferenced;

   procedure Bot_Arm (Self : in out Screen) is
   begin
      Bot.Arm (Self.Game.all);
   end Bot_Arm;
   package Bot_Arm_Binding is new Screen_Class.Procedure_0 (Bot_Arm, "bot_arm") with Unreferenced;

   ----------------
   -- Properties --
   ----------------

   function Depth_Of (Self : Screen) return Long_Long_Integer is
     (if Self.Game = null then 0 else Long_Long_Integer (Self.Game.Level.Depth));
   function Turn_Of (Self : Screen) return Long_Long_Integer is
     (if Self.Game = null then 0 else Self.Game.Now / NORMAL_SPEED);
   function Defense_Of (Self : Screen) return Long_Long_Integer is
     (if Self.Game = null then 0 else Long_Long_Integer (Defense (Self.Game.Player.all)));
   function Hunger_Of (Self : Screen) return String is
     (if Self.Game = null then "" else Hunger_Status (Self.Game.all));
   function Over_Of (Self : Screen) return Boolean is
     (if Self.Game = null then False else Over (Self.Game.all));
   function Won_Of (Self : Screen) return Boolean is
     (if Self.Game = null then False else Self.Game.Won);
   function Epitaph_Of (Self : Screen) return String is
     (if Self.Game = null then "" else To_String (Self.Game.Epitaph));
   function Kills_Of (Self : Screen) return Long_Long_Integer is
     (if Self.Game = null then 0 else Long_Long_Integer (Self.Game.Kills));
   function Deepest_Of (Self : Screen) return Long_Long_Integer is
     (if Self.Game = null then 0 else Long_Long_Integer (Self.Game.Deepest));
   function Auto_Of (Self : Screen) return Boolean is (Self.Auto /= Off);
   function Usec_Of (Self : Screen) return Long_Long_Integer is (Self.Turn_Usec);
   function Has_Amulet_Of (Self : Screen) return Boolean is
     (if Self.Game = null then False else Has_Amulet (Self.Game.all));
   function Map_Size_Of (Self : Screen) return Vector2 is
     (Vector2'(Self.Cell_W * Float (WIDTH), Self.Cell_H * Float (HEIGHT)));

   package Depth_Property is new Screen_Class.Read_Only_Property (Long_Long_Integer, Depth_Of, "depth")
     with Unreferenced;
   package Turn_Property is new Screen_Class.Read_Only_Property (Long_Long_Integer, Turn_Of, "turn") with Unreferenced;
   package Defense_Property is new Screen_Class.Read_Only_Property (Long_Long_Integer, Defense_Of, "defense")
     with Unreferenced;
   package Hunger_Property is new Screen_Class.Read_Only_Property (String, Hunger_Of, "hunger") with Unreferenced;
   package Over_Property is new Screen_Class.Read_Only_Property (Boolean, Over_Of, "over") with Unreferenced;
   package Won_Property is new Screen_Class.Read_Only_Property (Boolean, Won_Of, "won") with Unreferenced;
   package Epitaph_Property is new Screen_Class.Read_Only_Property (String, Epitaph_Of, "epitaph") with Unreferenced;
   package Kills_Property is new Screen_Class.Read_Only_Property (Long_Long_Integer, Kills_Of, "kills")
     with Unreferenced;
   package Deepest_Property is new Screen_Class.Read_Only_Property (Long_Long_Integer, Deepest_Of, "deepest")
     with Unreferenced;
   package Auto_Property is new Screen_Class.Read_Only_Property (Boolean, Auto_Of, "auto_moving") with Unreferenced;
   package Usec_Property is new Screen_Class.Read_Only_Property (Long_Long_Integer, Usec_Of, "turn_usec")
     with Unreferenced;
   package Has_Amulet_Property is new Screen_Class.Read_Only_Property (Boolean, Has_Amulet_Of, "has_amulet")
     with Unreferenced;
   package Map_Size_Property is new Screen_Class.Read_Only_Property (Vector2, Map_Size_Of, "map_size")
     with Unreferenced;

   function Cell_Size (Self : Screen) return Vector2 is ((Self.Cell_W, Self.Cell_H));

   procedure Set_Cell_Size (Self : in out Screen; Value : Vector2) is
   begin
      Self.Cell_W := Float'Max (4.0, Value.X);
      Self.Cell_H := Float'Max (4.0, Value.Y);
      Self.Queue_Redraw;
   end Set_Cell_Size;

   package Cell_Size_Property is new Screen_Class.Property (Vector2, Cell_Size, Set_Cell_Size, "cell_size")
     with Unreferenced;

   function Font_Size_Of (Self : Screen) return Long_Long_Integer is (Long_Long_Integer (Self.Font_Size));

   procedure Set_Font_Size (Self : in out Screen; Value : Long_Long_Integer) is
   begin
      Self.Font_Size := Integer (Long_Long_Integer'Max (6, Long_Long_Integer'Min (64, Value)));
      Self.Queue_Redraw;
   end Set_Font_Size;

   package Font_Size_Property is new Screen_Class.Property
     (Long_Long_Integer, Font_Size_Of, Set_Font_Size, "font_size", Godot.Global_Scope.PROPERTY_HINT_RANGE, "6,64,1")
     with Unreferenced;

   procedure Register is
   begin
      Screen_Class.Register;
   end Register;

end Delve.Screen;
