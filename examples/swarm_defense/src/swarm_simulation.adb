with Ada.Numerics.Elementary_Functions;
with Ada.Unchecked_Deallocation;

package body Swarm_Simulation is

   use Ada.Numerics.Elementary_Functions;
   use Interfaces;

   NEIGHBOUR_RADIUS : constant := 28.0;  --  Drones closer than this flock together.
   PERSONAL_SPACE   : constant := 14.0;  --  And closer than this push apart.
   MOST_NEIGHBOURS  : constant := 24;    --  Neighbours looked at per drone, so dense clumps cost the same.
   CHASE_RADIUS     : constant := 180.0; --  Drones this near the player go for the player instead.
   BEACON_RADIUS    : constant := 36.0;
   PLAYER_RADIUS    : constant := 20.0;
   HIT_RADIUS       : constant := 12.0;
   BLAST_RADIUS     : constant := 36.0;
   BULLET_SPEED     : constant := 800.0;
   BULLET_LIFE      : constant := 1.2;
   SPAWN_PER_STEP   : constant := 12;

   function "+" (L, R : Point) return Point is ((L.X + R.X, L.Y + R.Y));
   function "-" (L, R : Point) return Point is ((L.X - R.X, L.Y - R.Y));
   function "*" (L : Point; R : Float) return Point is ((L.X * R, L.Y * R));
   function Length_2 (P : Point) return Float is (P.X * P.X + P.Y * P.Y);
   function Length (P : Point) return Float is (Sqrt (Length_2 (P)));

   function Normal (P : Point) return Point is
     (if Length_2 (P) < 1.0E-6 then (0.0, 0.0) else P * (1.0 / Length (P)));

   --  xorshift32.
   function Random (Item : in out Game) return Unsigned_32 is
      S : Unsigned_32 := Item.Seed;
   begin
      S := S xor Shift_Left (S, 13);
      S := S xor Shift_Right (S, 17);
      S := S xor Shift_Left (S, 5);
      Item.Seed := S;
      return S;
   end Random;

   --  0.0 .. 1.0.
   function Uniform (Item : in out Game) return Float is (Float (Random (Item) mod 10_001) / 10_000.0);

   function New_Game (Seed : Unsigned_32) return Game_Access is
      Result : constant Game_Access := new Game;
   begin
      Result.Seed := (if Seed = 0 then 1 else Seed);
      return Result;
   end New_Game;

   procedure Deallocate is new Ada.Unchecked_Deallocation (Game, Game_Access);

   procedure Free (Item : in out Game_Access) is
   begin
      Deallocate (Item);
   end Free;

   function Max_Speed (Item : Game) return Float is (Float'Min (220.0, 90.0 + 12.0 * Float (Item.Wave)));

   --  The hash cell of P; points off the arena go in the nearest edge cell.
   function Cell_Of (P : Point) return Natural is
      Column : constant Integer := Integer'Max (0, Integer'Min (COLUMNS - 1, Integer (Float'Floor (P.X / CELL))));
      Row    : constant Integer := Integer'Max (0, Integer'Min (ROWS - 1, Integer (Float'Floor (P.Y / CELL))));
   begin
      return Row * COLUMNS + Column;
   end Cell_Of;

   procedure Build_Hash (Item : in out Game) is
   begin
      Item.Heads := [others => 0];
      for I in 1 .. Item.Drone_Count loop
         declare
            C : constant Natural := Cell_Of (Item.Drones (I).Position);
         begin
            Item.Next (I) := Item.Heads (C);
            Item.Heads (C) := I;
         end;
      end loop;
   end Build_Hash;

   --  Call Visit for each live drone in the cells around P, nearest cells or not, until Visit says stop.
   generic
      with procedure Visit (Drone : Positive; Stop : out Boolean);
   procedure Around (Item : Game; P : Point);

   procedure Around (Item : Game; P : Point) is
      Centre : constant Natural := Cell_Of (P);
      Column : constant Integer := Centre mod COLUMNS;
      Row    : constant Integer := Centre / COLUMNS;
      Stop   : Boolean := False;
      J      : Natural;
   begin
      for R in Integer'Max (0, Row - 1) .. Integer'Min (ROWS - 1, Row + 1) loop
         for C in Integer'Max (0, Column - 1) .. Integer'Min (COLUMNS - 1, Column + 1) loop
            J := Item.Heads (R * COLUMNS + C);
            while J /= 0 loop
               if not Item.Drones (J).Dead then
                  Visit (J, Stop);
                  if Stop then
                     return;
                  end if;
               end if;
               J := Item.Next (J);
            end loop;
         end loop;
      end loop;
   end Around;

   procedure Spawn (Item : in out Game) is
      Along : Float;
      P     : Point;
   begin
      for Unused in 1 .. SPAWN_PER_STEP loop
         exit when Item.To_Spawn = 0 or else Item.Drone_Count = MAX_DRONES;
         Along := Uniform (Item);
         case Random (Item) mod 4 is
            when 0      => P := (Along * WIDTH, -16.0);
            when 1      => P := (Along * WIDTH, HEIGHT + 16.0);
            when 2      => P := (-16.0, Along * HEIGHT);
            when others => P := (WIDTH + 16.0, Along * HEIGHT);
         end case;
         Item.Drone_Count := Item.Drone_Count + 1;
         Item.Drones (Item.Drone_Count) :=
           (Position => P, Velocity => Normal (BEACON - P) * Max_Speed (Item), Life => 0.0, Dead => False);
         Item.To_Spawn := Item.To_Spawn - 1;
      end loop;
   end Spawn;

   --  Blow up every drone within BLAST_RADIUS of P.
   procedure Blast (Item : in out Game; P : Point) is
      procedure Visit (Drone : Positive; Stop : out Boolean) is
      begin
         Stop := False;
         if Length_2 (Item.Drones (Drone).Position - P) < BLAST_RADIUS * BLAST_RADIUS then
            Item.Drones (Drone).Dead := True;
            Item.Score := Item.Score + 1;
         end if;
      end Visit;

      procedure Each is new Around (Visit);
   begin
      Each (Item, P);
   end Blast;

   procedure Move_Bullets (Item : in out Game; Dt : Float) is
   begin
      for I in 1 .. Item.Bullet_Count loop
         declare
            B   : Mover renames Item.Bullets (I);
            Hit : Boolean := False;

            procedure Visit (Drone : Positive; Stop : out Boolean) is
            begin
               Hit := Length_2 (Item.Drones (Drone).Position - B.Position) < HIT_RADIUS * HIT_RADIUS;
               Stop := Hit;
            end Visit;

            procedure Each is new Around (Visit);
         begin
            B.Position := B.Position + B.Velocity * Dt;
            B.Life := B.Life - Dt;
            if B.Life <= 0.0 or else B.Position.X not in 0.0 .. WIDTH or else B.Position.Y not in 0.0 .. HEIGHT then
               B.Dead := True;
            else
               Each (Item, B.Position);
               if Hit then
                  Blast (Item, B.Position);
                  B.Dead := True;
               end if;
            end if;
         end;
      end loop;
   end Move_Bullets;

   procedure Move_Drones (Item : in out Game; Dt : Float) is
      Top_Speed : constant Float := Max_Speed (Item);
   begin
      for I in 1 .. Item.Drone_Count loop
         if not Item.Drones (I).Dead then
            declare
               D          : Mover renames Item.Drones (I);
               Apart      : Point := (0.0, 0.0);
               Heading    : Point := (0.0, 0.0);
               Centre     : Point := (0.0, 0.0);
               Neighbours : Natural := 0;
               Seen       : Natural := 0;

               procedure Visit (Drone : Positive; Stop : out Boolean) is
                  Offset : constant Point := Item.Drones (Drone).Position - D.Position;
                  Square : constant Float := Length_2 (Offset);
               begin
                  if Drone /= I and then Square < NEIGHBOUR_RADIUS * NEIGHBOUR_RADIUS then
                     Neighbours := Neighbours + 1;
                     Heading := Heading + Item.Drones (Drone).Velocity;
                     Centre := Centre + Item.Drones (Drone).Position;
                     if Square < PERSONAL_SPACE * PERSONAL_SPACE then
                        Apart := Apart - Offset * (1.0 / Float'Max (Square, 1.0));
                     end if;
                  end if;
                  Seen := Seen + 1;
                  Stop := Seen >= MOST_NEIGHBOURS;
               end Visit;

               procedure Each is new Around (Visit);

               Target : constant Point :=
                 (if Length_2 (Item.Player - D.Position) < CHASE_RADIUS * CHASE_RADIUS then Item.Player else BEACON);
               Steer  : Point;
            begin
               Each (Item, D.Position);
               Steer := (Normal (Target - D.Position) * Top_Speed - D.Velocity) * 2.0 + Apart * 900.0;
               if Neighbours > 0 then
                  Steer := Steer + (Heading * (1.0 / Float (Neighbours)) - D.Velocity) * 0.5
                    + (Centre * (1.0 / Float (Neighbours)) - D.Position) * 0.8;
               end if;
               D.Velocity := D.Velocity + Steer * Dt;
               if Length (D.Velocity) > Top_Speed then
                  D.Velocity := Normal (D.Velocity) * Top_Speed;
               end if;
               D.Position := D.Position + D.Velocity * Dt;
               if Length_2 (D.Position - BEACON) < BEACON_RADIUS * BEACON_RADIUS then
                  D.Dead := True;
                  Item.Beacon_Health := Item.Beacon_Health - 1;
               elsif Length_2 (D.Position - Item.Player) < PLAYER_RADIUS * PLAYER_RADIUS then
                  D.Dead := True;  --  Rammed: the drone breaks on the hull, for no score.
               end if;
            end;
         end if;
         exit when Item.Beacon_Health = 0;
      end loop;
   end Move_Drones;

   --  Drop the dead, keeping the order of the living.
   procedure Compact (List : in out Mover_Array; Count : in out Natural) is
      Kept : Natural := 0;
   begin
      for I in 1 .. Count loop
         if not List (I).Dead then
            Kept := Kept + 1;
            List (Kept) := List (I);
         end if;
      end loop;
      Count := Kept;
   end Compact;

   procedure Step (Item : in out Game; Dt : Float) is
   begin
      Item.Wave_Started := False;
      Item.Ended := False;
      if Item.Over then
         return;
      end if;
      if Item.Drone_Count = 0 and then Item.To_Spawn = 0 then
         Item.Rest := Item.Rest - Dt;
         if Item.Rest <= 0.0 then
            Item.Wave := Item.Wave + 1;
            Item.To_Spawn := 150 * Item.Wave + 50 * Item.Wave * Item.Wave;
            Item.Rest := 2.5;
            Item.Wave_Started := True;
         end if;
      end if;
      Spawn (Item);
      Build_Hash (Item);
      Move_Bullets (Item, Dt);
      Move_Drones (Item, Dt);
      Compact (Item.Drones, Item.Drone_Count);
      Compact (Item.Bullets, Item.Bullet_Count);
      if Item.Beacon_Health = 0 then
         Item.Ended := True;
         Item.Over := True;
      end if;
   end Step;

   type Angles is array (Positive range <>) of Float;

   procedure Fire (Item : in out Game; Origin, Direction : Point) is
      Aim : constant Point := Normal (Direction);
   begin
      if Item.Over or else Length_2 (Aim) = 0.0 then
         return;
      end if;
      for Turn of Angles'[-0.06, 0.0, 0.06] loop
         exit when Item.Bullet_Count = MAX_BULLETS;
         Item.Bullet_Count := Item.Bullet_Count + 1;
         Item.Bullets (Item.Bullet_Count) :=
           (Position => Origin,
            Velocity => (Aim.X * Cos (Turn) - Aim.Y * Sin (Turn), Aim.X * Sin (Turn) + Aim.Y * Cos (Turn))
                          * BULLET_SPEED,
            Life     => BULLET_LIFE,
            Dead     => False);
      end loop;
   end Fire;

   procedure Spawn_Now (Item : in out Game; Count : Natural) is
   begin
      Item.To_Spawn := Item.To_Spawn + Count;
      while Item.To_Spawn > 0 and then Item.Drone_Count < MAX_DRONES loop
         Spawn (Item);
      end loop;
   end Spawn_Now;

   procedure Fill_Positions (Item : Game; Buffer : out Point_Array) is
   begin
      for I in 1 .. Item.Drone_Count loop
         Buffer (Buffer'First + I - 1) := Item.Drones (I).Position;
      end loop;
   end Fill_Positions;

   procedure Set_Player (Item : in out Game; Position : Point) is
   begin
      Item.Player := Position;
   end Set_Player;

   function Player (Item : Game) return Point is (Item.Player);

   function Nearest_Drone (Item : Game; From : Point) return Point is
      Best   : Point := From;
      Square : Float := Float'Last;
   begin
      for I in 1 .. Item.Drone_Count loop
         if Length_2 (Item.Drones (I).Position - From) < Square then
            Square := Length_2 (Item.Drones (I).Position - From);
            Best := Item.Drones (I).Position;
         end if;
      end loop;
      return Best;
   end Nearest_Drone;

   function Drones (Item : Game) return Natural is (Item.Drone_Count);
   function Bullets (Item : Game) return Natural is (Item.Bullet_Count);
   function Score (Item : Game) return Natural is (Item.Score);
   function Wave (Item : Game) return Natural is (Item.Wave);
   function Beacon_Health (Item : Game) return Natural is (Item.Beacon_Health);
   function Wave_Started (Item : Game) return Boolean is (Item.Wave_Started);
   function Ended (Item : Game) return Boolean is (Item.Ended);
   function Over (Item : Game) return Boolean is (Item.Over);

   --  A MultiMesh 2D transform: rows (x.x, y.x, 0, origin.x) and (x.y, y.y, 0, origin.y), with the sprite's y axis
   --  along Facing; Flip points the sprite's -y axis that way instead, for sprites drawn facing up.
   procedure Put (Buffer : in out Float_Array; Index : Natural; At_Point, Facing : Point; Flip : Boolean) is
      U : constant Point := (if Length_2 (Facing) < 1.0E-6 then (0.0, 1.0) else Normal (Facing));
      Y : constant Point := (if Flip then U * (-1.0) else U);
      F : constant Natural := Buffer'First + Index * 8;
   begin
      Buffer (F .. F + 7) := [Y.Y, Y.X, 0.0, At_Point.X, -Y.X, Y.Y, 0.0, At_Point.Y];
   end Put;

   procedure Fill_Drones (Item : Game; Buffer : out Float_Array) is
   begin
      for I in 1 .. Item.Drone_Count loop
         Put (Buffer, I - 1, Item.Drones (I).Position, Item.Drones (I).Velocity, Flip => False);
      end loop;
   end Fill_Drones;

   procedure Fill_Bullets (Item : Game; Buffer : out Float_Array) is
   begin
      for I in 1 .. Item.Bullet_Count loop
         Put (Buffer, I - 1, Item.Bullets (I).Position, Item.Bullets (I).Velocity, Flip => True);
      end loop;
   end Fill_Bullets;

end Swarm_Simulation;
