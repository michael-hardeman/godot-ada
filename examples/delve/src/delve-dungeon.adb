with Ada.Containers;
with Ada.Unchecked_Deallocation;
with Delve.Random; use Delve.Random;

package body Delve.Dungeon is

   use type Ada.Containers.Count_Type;

   use Interfaces;

   procedure Deallocate is new Ada.Unchecked_Deallocation (Level, Level_Access);

   procedure Free (Item : in out Level_Access) is
   begin
      Deallocate (Item);
   end Free;

   function Blocks_Diagonal (L : Level; P : Point) return Boolean is
     (not Passable (L, P) and then Opaque (L, P));

   function Can_Step (L : Level; From, To : Point) return Boolean is
   begin
      if not Passable (L, To) then
         return False;
      end if;
      if not Is_Diagonal (To - From) then
         return True;
      end if;
      if At_Tile (L, From) = Door or else At_Tile (L, To) = Door then
         return False;
      end if;
      return not Blocks_Diagonal (L, (To.X, From.Y)) and then not Blocks_Diagonal (L, (From.X, To.Y));
   end Can_Step;

   --  Generator tuning.
   ROOM_ATTEMPTS     : constant := 300;
   MAX_ROOMS         : constant := 40;
   HALLWAY_CHANCE    : constant := 35;
   DOOR_CHANCE       : constant := 60;
   MIN_HALLWAY       : constant := 3;
   MAX_HALLWAY       : constant := 9;
   MARGIN            : constant := 1;
   BIG_CAVE_CHANCE   : constant := 30;
   MIN_LOOP_DISTANCE : constant := 20;
   LAKE_ATTEMPTS     : constant := 20;
   MAX_LAKES         : constant := 4;
   GRASS_PATCHES     : constant := 6;
   LAVA_DEPTH        : constant := 4;

   subtype Canvas is Bool_Map (X_Index, Y_Index);

   type Int_Map is array (X_Index, Y_Index) of Integer;

   type Generator_State is record
      RNG   : Generator;
      Level : Level_Access;
   end record;

   procedure Set (L : in out Level; P : Point; T : Tile) is
   begin
      L.Tiles (P.X, P.Y) := T;
   end Set;

   procedure Shuffle (G : in out Generator; List : in out Point_Vector) is
      J : Positive;
   begin
      for I in reverse 2 .. Natural (List.Length) loop
         J := 1 + Int_N (G, I);
         List.Swap (I, J);
      end loop;
   end Shuffle;

   ------------
   -- Shapes --
   ------------

   type Shape_Kind is (Rect_Shape, Cross_Shape, Circle_Shape, Chunky_Shape, Cave_Shape);

   type Room_Shape (Kind : Shape_Kind := Rect_Shape) is record
      case Kind is
         when Rect_Shape | Cave_Shape =>
            Min_W, Max_W, Min_H, Max_H : Positive;
         when Circle_Shape =>
            Min_R, Max_R : Positive;
         when Cross_Shape | Chunky_Shape =>
            null;
      end case;
   end record;

   type Weighted_Shape is record
      Shape  : Room_Shape;
      Weight : Positive;
   end record;

   ROOM_TABLE : constant array (1 .. 6) of Weighted_Shape :=
     [((Rect_Shape, 3, 7, 2, 4), 8),
      ((Rect_Shape, 6, 12, 4, 7), 4),
      ((Kind => Cross_Shape), 8),
      ((Circle_Shape, 2, 4), 3),
      ((Kind => Chunky_Shape), 4),
      ((Cave_Shape, 8, 16, 5, 10), 4)];

   function Random_Shape (G : in out Generator) return Room_Shape is
      Total : Natural := 0;
      N     : Natural;
   begin
      for Entry_Item of ROOM_TABLE loop
         Total := Total + Entry_Item.Weight;
      end loop;
      N := Int_N (G, Total);
      for Entry_Item of ROOM_TABLE loop
         if N < Entry_Item.Weight then
            return Entry_Item.Shape;
         end if;
         N := N - Entry_Item.Weight;
      end loop;
      raise Program_Error;
   end Random_Shape;

   function Centred_Rect (W, H : Natural) return Rect is (((WIDTH - W) / 2, (HEIGHT - H) / 2, W, H));

   procedure Fill_Rect (C : in out Canvas; R : Rect) is
   begin
      for Y in R.Y .. R.Y + R.H - 1 loop
         for X in R.X .. R.X + R.W - 1 loop
            C (X, Y) := True;
         end loop;
      end loop;
   end Fill_Rect;

   procedure Carve_Circle (C : in out Canvas; Centre : Point; Radius : Natural) is
   begin
      for Y in Centre.Y - Radius .. Centre.Y + Radius loop
         for X in Centre.X - Radius .. Centre.X + Radius loop
            if In_Bounds (C, (X, Y)) and then Dist_Sq ((X, Y), Centre) <= Radius * Radius + Radius then
               C (X, Y) := True;
            end if;
         end loop;
      end loop;
   end Carve_Circle;

   --  The biggest connected open area of Map, alone.
   function Largest_Region (Map : Bool_Map) return Bool_Map is
      Seen   : Bool_Map (Map'Range (1), Map'Range (2)) := [others => [others => False]];
      Result : Bool_Map (Map'Range (1), Map'Range (2)) := [others => [others => False]];
      Best   : Point_Vector;

      function Open (P : Point) return Boolean is (Map (P.X, P.Y));
   begin
      for Y in Map'Range (2) loop
         for X in Map'Range (1) loop
            if Map (X, Y) and then not Seen (X, Y) then
               declare
                  Region : constant Point_Vector := Flood_Fill (Map'Length (1), Map'Length (2), (X, Y), Open'Access);
               begin
                  for Q_Index in 1 .. Region.Last_Index loop
                     declare
                        Q : constant Point := Region.Element (Q_Index);
                     begin
                        Seen (Q.X, Q.Y) := True;
                     end;
                  end loop;
                  if Region.Length > Best.Length then
                     Best := Region;
                  end if;
               end;
            end if;
         end loop;
      end loop;
      for Q_Index in 1 .. Best.Last_Index loop
         declare
            Q : constant Point := Best.Element (Q_Index);
         begin
            Result (Q.X, Q.Y) := True;
         end;
      end loop;
      return Result;
   end Largest_Region;

   --  A cave grown by a cellular automaton: noise, Fill percent open, smoothed Rounds times (a closed cell opens with
   --  six open neighbours, an open one stays with four), then only its largest region.
   function Cellular_Blob (G : in out Generator; W, H, Fill, Rounds : Positive) return Bool_Map is
      Grid : Bool_Map (0 .. W - 1, 0 .. H - 1);
      Next : Bool_Map (0 .. W - 1, 0 .. H - 1);
      N    : Natural;
   begin
      for Y in 0 .. H - 1 loop
         for X in 0 .. W - 1 loop
            Grid (X, Y) := Int_N (G, 100) < Fill;
         end loop;
      end loop;
      for Unused in 1 .. Rounds loop
         for Y in 0 .. H - 1 loop
            for X in 0 .. W - 1 loop
               N := 0;
               for D of DIRS_8 loop
                  if In_Bounds (Grid, (X + D.X, Y + D.Y)) and then Grid (X + D.X, Y + D.Y) then
                     N := N + 1;
                  end if;
               end loop;
               Next (X, Y) := N >= 6 or else (Grid (X, Y) and then N >= 4);
            end loop;
         end loop;
         Grid := Next;
      end loop;
      return Largest_Region (Grid);
   end Cellular_Blob;

   function Count (Map : Bool_Map) return Natural is
      Result : Natural := 0;
   begin
      for Cell of Map loop
         if Cell then
            Result := Result + 1;
         end if;
      end loop;
      return Result;
   end Count;

   procedure Carve (G : in out Generator; Shape : Room_Shape; C : in out Canvas) is
   begin
      case Shape.Kind is
         when Rect_Shape =>
            declare
               W : constant Integer := Between (G, Shape.Min_W, Shape.Max_W);
               H : constant Integer := Between (G, Shape.Min_H, Shape.Max_H);
            begin
               Fill_Rect (C, Centred_Rect (W, H));
            end;
         when Cross_Shape =>
            declare
               Wide_W : constant Integer := Between (G, 5, 12);
               Wide_H : constant Integer := Between (G, 2, 4);
               Wide   : constant Rect := Centred_Rect (Wide_W, Wide_H);
               Tall_W : constant Integer := Between (G, 2, 4);
               Tall_H : constant Integer := Between (G, 5, 9);
               Tall   : Rect := Centred_Rect (Tall_W, Tall_H);
            begin
               Tall.X := Tall.X + Between (G, -(Wide.W / 3), Wide.W / 3);
               Fill_Rect (C, Wide);
               Fill_Rect (C, Tall);
            end;
         when Circle_Shape =>
            Carve_Circle (C, Center (Centred_Rect (0, 0)), Between (G, Shape.Min_R, Shape.Max_R));
         when Chunky_Shape =>
            declare
               Centre : constant Point := Center (Centred_Rect (0, 0));
               P      : Point;
               Q      : Point;
            begin
               Carve_Circle (C, Centre, 2);
               for Unused in 1 .. Between (G, 2, 6) loop
                  P := Centre;
                  for Unused_Try in 1 .. 10 loop
                     Q := Centre + (Between (G, -5, 5), Between (G, -3, 3));
                     if C (Q.X, Q.Y) then
                        P := Q;
                        exit;
                     end if;
                  end loop;
                  Carve_Circle (C, P, Between (G, 1, 2));
               end loop;
            end;
         when Cave_Shape =>
            loop
               declare
                  W    : constant Integer := Between (G, Shape.Min_W, Shape.Max_W);
                  H    : constant Integer := Between (G, Shape.Min_H, Shape.Max_H);
                  Blob : constant Bool_Map := Cellular_Blob (G, W, H, 55, 5);
                  O    : constant Rect := Centred_Rect (W, H);
               begin
                  if Count (Blob) * 3 >= W * H then  --  Small blobs are unsatisfying: try again.
                     for Y in Blob'Range (2) loop
                        for X in Blob'Range (1) loop
                           if Blob (X, Y) then
                              C (X + O.X, Y + O.Y) := True;
                           end if;
                        end loop;
                     end loop;
                     exit;
                  end if;
               end;
            end loop;
      end case;
   end Carve;

   -----------
   -- Rooms --
   -----------

   type Point_Array_4 is array (0 .. 3) of Point;
   type Flags_4 is array (0 .. 3) of Boolean;

   --  A room on its own canvas, with at most one doorway on each side; Doors (I) faces DIRS_4 (I).
   type Room_Design is record
      Cells    : Point_Vector;
      Doors    : Point_Array_4;
      Has_Door : Flags_4 := [others => False];
      Hallways : Flags_4 := [others => False];
   end record;

   function Clear_Ahead (C : Canvas; P, Dir : Point) return Boolean is
      Q : Point := P;
   begin
      while In_Bounds (C, Q) loop
         if C (Q.X, Q.Y) then
            return False;
         end if;
         Q := Q + Dir;
      end loop;
      return True;
   end Clear_Ahead;

   --  A random spot just outside the room on the side facing Dir: floor behind it and none ahead, inside Box.
   procedure Pick_Doorway
     (G : in out Generator; C : Canvas; Box : Rect; Dir : Point; Choice : out Point; Found : out Boolean)
   is
      Candidates : Natural := 0;
   begin
      Choice := (0, 0);
      for Y in Box.Y .. Box.Y + Box.H - 1 loop
         for X in Box.X .. Box.X + Box.W - 1 loop
            declare
               P      : constant Point := (X, Y);
               Behind : constant Point := P - Dir;
            begin
               if not C (X, Y) and then In_Bounds (C, Behind) and then C (Behind.X, Behind.Y)
                 and then Clear_Ahead (C, P, Dir)
               then
                  Candidates := Candidates + 1;  --  Reservoir sampling: each candidate equally likely.
                  if Int_N (G, Candidates) = 0 then
                     Choice := P;
                  end if;
               end if;
            end;
         end loop;
      end loop;
      Found := Candidates > 0;
   end Pick_Doorway;

   --  The floor's bounding box grown by a cell each way (doorways sit just outside), clipped to the canvas.
   function Floor_Bounds (C : Canvas) return Rect is
      Min_X : Integer := WIDTH;
      Min_Y : Integer := HEIGHT;
      Max_X : Integer := -1;
      Max_Y : Integer := -1;
   begin
      for Y in Y_Index loop
         for X in X_Index loop
            if C (X, Y) then
               Min_X := Integer'Min (Min_X, X);
               Min_Y := Integer'Min (Min_Y, Y);
               Max_X := Integer'Max (Max_X, X);
               Max_Y := Integer'Max (Max_Y, Y);
            end if;
         end loop;
      end loop;
      Min_X := Integer'Max (Min_X - 1, 0);
      Min_Y := Integer'Max (Min_Y - 1, 0);
      Max_X := Integer'Min (Max_X + 1, WIDTH - 1);
      Max_Y := Integer'Min (Max_Y + 1, HEIGHT - 1);
      return (Min_X, Min_Y, Max_X - Min_X + 1, Max_Y - Min_Y + 1);
   end Floor_Bounds;

   function Design_Room (G : in out Generator; Shape : Room_Shape) return Room_Design is
      C : Canvas := [others => [others => False]];
      D : Room_Design;
   begin
      Carve (G, Shape, C);
      declare
         Box : constant Rect := Floor_Bounds (C);
      begin
         for I in DIRS_4'Range loop
            Pick_Doorway (G, C, Box, DIRS_4 (I), D.Doors (I), D.Has_Door (I));
         end loop;
      end;
      --  Sometimes a corridor runs out of one doorway; its far end becomes the only doorway.
      if Int_N (G, 100) < HALLWAY_CHANCE then
         declare
            I : constant Natural := Int_N (G, 4);
         begin
            if D.Has_Door (I) then
               declare
                  Dir    : constant Point := DIRS_4 (I);
                  Length : constant Integer := Between (G, MIN_HALLWAY, MAX_HALLWAY);
                  Last   : constant Point := D.Doors (I) + Dir * Length;
                  P      : Point := D.Doors (I);
               begin
                  if In_Bounds (C, Last) then
                     while P /= Last loop
                        C (P.X, P.Y) := True;
                        P := P + Dir;
                     end loop;
                     D.Doors (I) := Last;
                     D.Hallways (I) := True;
                     for J in D.Has_Door'Range loop
                        D.Has_Door (J) := J = I;
                     end loop;
                  end if;
               end;
            end if;
         end;
      end if;
      for Y in Y_Index loop
         for X in X_Index loop
            if C (X, Y) then
               D.Cells.Append (Point'(X, Y));
            end if;
         end loop;
      end loop;
      return D;
   end Design_Room;

   --  Granite cells where a room could join on: open floor in direction Dir, granite behind and either side.
   function Door_Sites (L : Level; Dir : Point) return Point_Vector is
      Side   : constant Point := (Dir.Y, Dir.X);
      Result : Point_Vector;
   begin
      for Y in Y_Index loop
         for X in X_Index loop
            declare
               P : constant Point := (X, Y);
            begin
               if L.Tiles (X, Y) = Granite and then At_Tile (L, P + Dir) = Floor
                 and then At_Tile (L, P - Dir) = Granite and then At_Tile (L, P + Side) = Granite
                 and then At_Tile (L, P - Side) = Granite
               then
                  Result.Append (P);
               end if;
            end;
         end loop;
      end loop;
      return Result;
   end Door_Sites;

   --  Whether the room moved by Offset lies inside the margin with granite all round it.
   function Fits (L : Level; D : Room_Design; Offset : Point) return Boolean is
   begin
      for Cell_Index in 1 .. D.Cells.Last_Index loop
         declare
            Cell : constant Point := D.Cells.Element (Cell_Index);
         begin
            declare
               P : constant Point := Cell + Offset;
            begin
               if P.X < MARGIN or else P.Y < MARGIN or else P.X >= WIDTH - MARGIN or else P.Y >= HEIGHT - MARGIN
                 or else At_Tile (L, P) /= Granite
               then
                  return False;
               end if;
               for Dir of DIRS_8 loop
                  if At_Tile (L, P + Dir) /= Granite then
                     return False;
                  end if;
               end loop;
            end;
         end;
      end loop;
      return True;
   end Fits;

   function Attach_Room (S : in out Generator_State; D : Room_Design) return Boolean is
      Order : constant Index_Array := Permutation (S.RNG, 4);
   begin
      for I of Order loop
         if D.Has_Door (I) then
            declare
               Sites : Point_Vector := Door_Sites (S.Level.all, DIRS_4 (I));
            begin
               Shuffle (S.RNG, Sites);
               for Site_Index in 1 .. Sites.Last_Index loop
                  declare
                     Site : constant Point := Sites.Element (Site_Index);
                  begin
                     declare
                        Offset : constant Point := Site - D.Doors (I);
                     begin
                        if Fits (S.Level.all, D, Offset) then
                           for Cell of D.Cells loop
                              Set (S.Level.all, Cell + Offset, Floor);
                           end loop;
                           Set (S.Level.all, Site,
                                (if D.Hallways (I) or else Int_N (S.RNG, 100) < DOOR_CHANCE then Door else Floor));
                           return True;
                        end if;
                     end;
                  end;
               end loop;
            end;
         end if;
      end loop;
      return False;
   end Attach_Room;

   procedure Place_First_Room (S : in out Generator_State) is
      C : Canvas := [others => [others => False]];
   begin
      if Int_N (S.RNG, 100) < BIG_CAVE_CHANCE then
         Carve (S.RNG, (Cave_Shape, 40, 60, 16, 24), C);
      else
         Carve (S.RNG, (Kind => Cross_Shape), C);
      end if;
      for Y in Y_Index loop
         for X in X_Index loop
            if C (X, Y) then
               S.Level.Tiles (X, Y) := Floor;
            end if;
         end loop;
      end loop;
   end Place_First_Room;

   --------------
   -- Features --
   --------------

   --  Steps from A to B by breadth-first search, or -1 if B is farther than Limit.
   function Walk_Distance (L : Level; A, B : Point; Limit : Natural) return Integer is
      Dist  : Int_Map := [others => [others => -1]];
      Queue : Point_Vector;
      I     : Positive := 1;
   begin
      Dist (A.X, A.Y) := 0;
      Queue.Append (A);
      while I <= Natural (Queue.Length) loop
         declare
            P : constant Point := Queue.Element (I);
            D : constant Integer := Dist (P.X, P.Y);
         begin
            if P = B then
               return D;
            end if;
            if D < Limit then
               for Dir of DIRS_8 loop
                  declare
                     Q : constant Point := P + Dir;
                  begin
                     if Passable (L, Q) and then Dist (Q.X, Q.Y) < 0 then
                        Dist (Q.X, Q.Y) := D + 1;
                        Queue.Append (Q);
                     end if;
                  end;
               end loop;
            end if;
         end;
         I := I + 1;
      end loop;
      return -1;
   end Walk_Distance;

   --  Walking distance from Start to every cell, -1 where unreachable.
   function Walk_Distances (L : Level; Start : Point) return Int_Map is
      Dist  : Int_Map := [others => [others => -1]];
      Queue : Point_Vector;
      I     : Positive := 1;
   begin
      Dist (Start.X, Start.Y) := 0;
      Queue.Append (Start);
      while I <= Natural (Queue.Length) loop
         for Dir of DIRS_8 loop
            declare
               P : constant Point := Queue.Element (I);
               Q : constant Point := P + Dir;
            begin
               if Passable (L, Q) and then Dist (Q.X, Q.Y) < 0 then
                  Dist (Q.X, Q.Y) := Dist (P.X, P.Y) + 1;
                  Queue.Append (Q);
               end if;
            end;
         end loop;
         I := I + 1;
      end loop;
      return Dist;
   end Walk_Distances;

   --  Knock doorways through thin walls between open areas far apart on foot: loops give ways to circle and escape.
   procedure Add_Loops (S : in out Generator_State) is
      Cells : Point_Vector;
      AXES  : constant Direction_List := [EAST, SOUTH];
   begin
      for Y in Y_Index loop
         for X in X_Index loop
            Cells.Append (Point'(X, Y));
         end loop;
      end loop;
      Shuffle (S.RNG, Cells);
      for P_Index in 1 .. Cells.Last_Index loop
         declare
            P : constant Point := Cells.Element (P_Index);
         begin
            if At_Tile (S.Level.all, P) = Granite then
               for Axis of AXES loop
                  declare
                     Side : constant Point := (Axis.Y, Axis.X);
                     A    : constant Point := P + Axis;
                     B    : constant Point := P - Axis;
                  begin
                     if At_Tile (S.Level.all, A) = Floor and then At_Tile (S.Level.all, B) = Floor
                       and then At_Tile (S.Level.all, P + Side) = Granite
                       and then At_Tile (S.Level.all, P - Side) = Granite
                       and then Walk_Distance (S.Level.all, A, B, MIN_LOOP_DISTANCE) < 0
                     then
                        Set (S.Level.all, P, (if Int_N (S.RNG, 100) < DOOR_CHANCE then Door else Floor));
                        exit;
                     end if;
                  end;
               end loop;
            end if;
         end;
      end loop;
   end Add_Loops;

   --  Whether making Cells impassable would split the walkable part of the level.
   function Breaks_Connectivity (L : Level; Cells : Point_Vector) return Boolean is
      Blocked : Flag_Map := [others => [others => False]];
      Total   : Natural := 0;
      Start   : Point;

      function Open (P : Point) return Boolean is (Passable (L, P) and then not Blocked (P.X, P.Y));
   begin
      for C_Index in 1 .. Cells.Last_Index loop
         declare
            C : constant Point := Cells.Element (C_Index);
         begin
            Blocked (C.X, C.Y) := True;
         end;
      end loop;
      for Y in Y_Index loop
         for X in X_Index loop
            if Open ((X, Y)) then
               Total := Total + 1;
               Start := (X, Y);
            end if;
         end loop;
      end loop;
      return Total = 0 or else Natural (Flood_Fill (WIDTH, HEIGHT, Start, Open'Access).Length) /= Total;
   end Breaks_Connectivity;

   --  A few lakes of deep water, or lava deeper down, none of which may cut the level in two.
   procedure Add_Lakes (S : in out Generator_State) is
      Liquid : Tile := Deep_Water;
      Lakes  : Natural := 0;
   begin
      if S.Level.Depth >= LAVA_DEPTH and then Int_N (S.RNG, 100) < 40 then
         Liquid := Lava;
      end if;
      for Unused in 1 .. LAKE_ATTEMPTS loop
         exit when Lakes = MAX_LAKES;
         declare
            W    : constant Integer := Between (S.RNG, 5, 18);
            H    : constant Integer := Between (S.RNG, 4, 10);
            Blob : constant Bool_Map := Cellular_Blob (S.RNG, W, H, 55, 4);
         begin
            for Unused_Try in 1 .. 15 loop
               declare
                  OX    : constant Integer := Between (S.RNG, 1, WIDTH - Blob'Length (1) - 1);
                  OY    : constant Integer := Between (S.RNG, 1, HEIGHT - Blob'Length (2) - 1);
                  Cells : Point_Vector;
               begin
                  for Y in Blob'Range (2) loop
                     for X in Blob'Range (1) loop
                        if Blob (X, Y) then
                           Cells.Append (Point'(X + OX, Y + OY));
                        end if;
                     end loop;
                  end loop;
                  if not Breaks_Connectivity (S.Level.all, Cells) then
                     for C_Index in 1 .. Cells.Last_Index loop
                        declare
                           C : constant Point := Cells.Element (C_Index);
                        begin
                           Set (S.Level.all, C, Liquid);
                        end;
                     end loop;
                     Lakes := Lakes + 1;
                     exit;
                  end if;
               end;
            end loop;
         end;
      end loop;
      if Liquid = Deep_Water then  --  A band of shallows round deep water.
         for Y in Y_Index loop
            for X in X_Index loop
               if S.Level.Tiles (X, Y) = Deep_Water then
                  for D of DIRS_8 loop
                     if At_Tile (S.Level.all, (X + D.X, Y + D.Y)) = Floor then
                        Set (S.Level.all, (X + D.X, Y + D.Y), Shallow_Water);
                     end if;
                  end loop;
               end if;
            end loop;
         end loop;
      end if;
   end Add_Lakes;

   --  Scatter patches of Kind over bare floor.
   procedure Add_Patches (S : in out Generator_State; Kind : Tile; Count, Min_W, Max_W, Min_H, Max_H : Natural) is
   begin
      for Unused in 1 .. Count loop
         declare
            W    : constant Integer := Between (S.RNG, Min_W, Max_W);
            H    : constant Integer := Between (S.RNG, Min_H, Max_H);
            Blob : constant Bool_Map := Cellular_Blob (S.RNG, W, H, 60, 3);
            OX   : constant Integer := Int_N (S.RNG, WIDTH - Blob'Length (1));
            OY   : constant Integer := Int_N (S.RNG, HEIGHT - Blob'Length (2));
         begin
            for Y in Blob'Range (2) loop
               for X in Blob'Range (1) loop
                  if Blob (X, Y) and then At_Tile (S.Level.all, (X + OX, Y + OY)) = Floor then
                     Set (S.Level.all, (X + OX, Y + OY), Kind);
                  end if;
               end loop;
            end loop;
         end;
      end loop;
   end Add_Patches;

   --  Granite touching open space becomes wall.
   procedure Finish_Walls (S : in out Generator_State) is
   begin
      for Y in Y_Index loop
         for X in X_Index loop
            if S.Level.Tiles (X, Y) = Granite then
               for D of DIRS_8 loop
                  if At_Tile (S.Level.all, (X + D.X, Y + D.Y)) not in Granite | Wall then
                     S.Level.Tiles (X, Y) := Wall;
                     exit;
                  end if;
               end loop;
            end if;
         end loop;
      end loop;
   end Finish_Walls;

   --  The stairs go in wall niches (floor on one side, wall on three), as far apart on foot as possible. False if the
   --  level has no niche.
   function Place_Stairs (S : in out Generator_State) return Boolean is
      Walls_Of, Entrances : Point_Vector;
   begin
      for Y in Y_Index loop
         for X in X_Index loop
            if S.Level.Tiles (X, Y) = Wall then
               declare
                  Floors, Walls : Natural := 0;
                  Entrance      : Point;
               begin
                  for D of DIRS_4 loop
                     case At_Tile (S.Level.all, (X + D.X, Y + D.Y)) is
                        when Floor | Grass =>
                           Floors := Floors + 1;
                           Entrance := (X + D.X, Y + D.Y);
                        when Wall =>
                           Walls := Walls + 1;
                        when others =>
                           null;
                     end case;
                  end loop;
                  if Floors = 1 and then Walls = 3 then
                     Walls_Of.Append (Point'(X, Y));
                     Entrances.Append (Entrance);
                  end if;
               end;
            end if;
         end loop;
      end loop;
      if Walls_Of.Is_Empty then
         return False;
      end if;
      declare
         Up   : constant Positive := 1 + Int_N (S.RNG, Natural (Walls_Of.Length));
         Dist : constant Int_Map := Walk_Distances (S.Level.all, Entrances (Up));
         Down : Positive := Up;
      begin
         for I in 1 .. Natural (Walls_Of.Length) loop
            if Dist (Entrances (I).X, Entrances (I).Y) > Dist (Entrances (Down).X, Entrances (Down).Y) then
               Down := I;
            end if;
         end loop;
         Set (S.Level.all, Walls_Of (Up), Stairs_Up);
         Set (S.Level.all, Walls_Of (Down), Stairs_Down);
         S.Level.Up := Walls_Of (Up);
         S.Level.Down := Walls_Of (Down);
         S.Level.Start := Entrances (Up);
         S.Level.Down_Start := Entrances (Down);
      end;
      return True;
   end Place_Stairs;

   --  Torches on walls facing floor, fewer deeper down.
   procedure Add_Torches (S : in out Generator_State) is
      Want : Integer := Integer'Max (1, 6 - S.Level.Depth / 2 + Int_N (S.RNG, 3));
   begin
      for Unused in 1 .. 200 loop
         exit when Want = 0;
         declare
            P : constant Point := (Int_N (S.RNG, WIDTH), Int_N (S.RNG, HEIGHT));
         begin
            if At_Tile (S.Level.all, P) = Wall then
               for D of DIRS_4 loop
                  if At_Tile (S.Level.all, P + D) = Floor then
                     Set (S.Level.all, P, Torch_Wall);
                     Want := Want - 1;
                     exit;
                  end if;
               end loop;
            end if;
         end;
      end loop;
   end Add_Torches;

   function Build (S : in out Generator_State) return Boolean is
      Rooms : Positive := 1;
   begin
      Place_First_Room (S);
      for Unused in 1 .. ROOM_ATTEMPTS loop
         exit when Rooms = MAX_ROOMS;
         if Attach_Room (S, Design_Room (S.RNG, Random_Shape (S.RNG))) then
            Rooms := Rooms + 1;
         end if;
      end loop;
      Add_Loops (S);
      Add_Lakes (S);
      Add_Patches (S, Grass, GRASS_PATCHES, 4, 12, 3, 8);
      Finish_Walls (S);
      if not Place_Stairs (S) then
         return False;
      end if;
      Add_Torches (S);
      Add_Patches (S, Fungus, Int_N (S.RNG, 2 + S.Level.Depth / 3), 3, 7, 3, 5);
      return True;
   end Build;

   function Generate (Depth : Positive; Seed : Unsigned_64) return Level_Access is
      Attempt : Unsigned_64 := 0;
   begin
      loop
         declare
            S : Generator_State := (Make (Seed + Attempt, Unsigned_64 (Depth)), new Level);
         begin
            S.Level.Depth := Depth;
            if Build (S) then
               return S.Level;
            end if;
            Free (S.Level);  --  No niche for the stairs: start over, still determined by the seed.
            Attempt := Attempt + 1;
         end;
      end loop;
   end Generate;

   function Score (L : Level) return Integer is
      Walk : constant Int_Map := Walk_Distances (L, L.Start);
      Area : Natural := 0;
   begin
      for T of L.Tiles loop
         if TILES (T).Passable then
            Area := Area + 1;
         end if;
      end loop;
      return Walk (L.Down_Start.X, L.Down_Start.Y) * 4 + Area / 10;
   end Score;

   function Generate_Best
     (Depth : Positive; Seed : Unsigned_64; Candidates, Workers : Positive) return Level_Access
   is
      type Level_List is array (0 .. Candidates - 1) of Level_Access;
      type Score_List is array (0 .. Candidates - 1) of Integer;

      Built  : Level_List;
      Scores : Score_List;

      --  Hands out candidate numbers to the workers.
      protected Jobs is
         procedure Take (Index : out Integer);
      private
         Next : Natural := 0;
      end Jobs;

      protected body Jobs is
         procedure Take (Index : out Integer) is
         begin
            if Next < Candidates then
               Index := Next;
               Next := Next + 1;
            else
               Index := -1;
            end if;
         end Take;
      end Jobs;

      --  Each candidate has its own generator, and each task writes only its own candidates' slots.
      task type Worker;

      task body Worker is
         Index : Integer;
      begin
         loop
            Jobs.Take (Index);
            exit when Index < 0;
            Built (Index) := Generate (Depth, Seed + Unsigned_64 (Index) * 16#9E37_79B9_7F4A_7C15#);
            Scores (Index) := Score (Built (Index).all);
         end loop;
      end Worker;

      Best : Natural := 0;
   begin
      declare
         Pool : array (1 .. Integer'Min (Workers, Candidates)) of Worker;
         pragma Unreferenced (Pool);
      begin
         null;  --  The block ends once every worker has.
      end;
      for I in 1 .. Candidates - 1 loop
         if Scores (I) > Scores (Best) then
            Best := I;
         end if;
      end loop;
      for I in Built'Range loop
         if I /= Best then
            Free (Built (I));
         end if;
      end loop;
      return Built (Best);
   end Generate_Best;

end Delve.Dungeon;
