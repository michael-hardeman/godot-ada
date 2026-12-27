with Ada.Numerics.Elementary_Functions;
with Ada.Unchecked_Deallocation;

package body Track_World is

   use Ada.Numerics.Elementary_Functions;

   Pi : constant := Ada.Numerics.Pi;

   function "+" (A, B : Vec3) return Vec3 is ((A.X + B.X, A.Y + B.Y, A.Z + B.Z));
   function "-" (A, B : Vec3) return Vec3 is ((A.X - B.X, A.Y - B.Y, A.Z - B.Z));
   function "*" (S : Float; A : Vec3) return Vec3 is ((S * A.X, S * A.Y, S * A.Z));
   function Cross (A, B : Vec3) return Vec3 is
     ((A.Y * B.Z - A.Z * B.Y, A.Z * B.X - A.X * B.Z, A.X * B.Y - A.Y * B.X));
   function Flat_Distance (A, B : Vec3) return Float is (Sqrt ((A.X - B.X) ** 2 + (A.Z - B.Z) ** 2));

   function Unit (A : Vec3) return Vec3 is
      L : constant Float := Sqrt (A.X ** 2 + A.Y ** 2 + A.Z ** 2);
   begin
      return (if L < 1.0E-6 then (0.0, 1.0, 0.0) else (1.0 / L) * A);
   end Unit;

   function Clamp (X, Low, High : Float) return Float is (Float'Max (Low, Float'Min (High, X)));
   function Lerp (A, B, T : Float) return Float is (A + (B - A) * T);

   function Smoothstep (Edge_0, Edge_1, X : Float) return Float is
      T : constant Float := Clamp ((X - Edge_0) / (Edge_1 - Edge_0), 0.0, 1.0);
   begin
      return T * T * (3.0 - 2.0 * T);
   end Smoothstep;

   --  The hills before any road is cut into them, with a rim of mountains around the map.
   function Natural_Height (X, Z : Float) return Float is
     (9.0 * Sin (X / 53.0 + 0.7) * Cos (Z / 67.0 - 0.3) + 6.0 * Sin ((X - Z) / 41.0)
      + 4.0 * Cos ((X + 0.5 * Z) / 29.0 + 1.1)
      + 35.0 * Smoothstep (195.0, HALF, Float'Max (abs X, abs Z)));

   --  A fixed generator, so the world is the same every run.
   type Generator is record
      State : Interfaces.Unsigned_32 := 16#2545_F491#;
   end record;

   function Next (G : in out Generator) return Float is
      use Interfaces;
      S : Unsigned_32 := G.State;
   begin
      S := S xor Shift_Left (S, 13);
      S := S xor Shift_Right (S, 17);
      S := S xor Shift_Left (S, 5);
      G.State := S;
      return Float (S mod 16_777_216) / 16_777_216.0;
   end Next;

   function Between (G : in out Generator; Low, High : Float) return Float is (Low + (High - Low) * Next (G));

   ---------------------------------------------------------------------------------------------------------------
   --  Roads

   type Point_2D is record
      X, Z : Float;
   end record;

   type Point_List is array (Natural range <>) of Point_2D;

   --  The race's road, in the order it is driven: east along the start straight, north through the suburb's
   --  S-bends, west into downtown and round its C (left, right, right, left) whose mouth the leap jumps, south
   --  past the fork, round the hairpin the shortcut skips, and home.
   Main_Controls : constant Point_List :=
     [(0.0, -180.0), (120.0, -190.0), (200.0, -130.0), (205.0, -30.0), (160.0, 60.0), (185.0, 150.0),
      (110.0, 190.0), (48.0, 187.0), (30.0, 150.0), (12.0, 112.0), (-22.0, 108.0), (-46.0, 140.0),
      (-42.0, 182.0), (-100.0, 181.0), (-185.0, 145.0), (-205.0, 40.0), (-95.0, -45.0), (-195.0, -110.0),
      (-130.0, -180.0)];

   SUBURB_FROM   : constant := 3;  --  Main_Controls between which the houses stand,
   SUBURB_TO     : constant := 5;
   DOWNTOWN_FROM : constant := 6;  --  the shops,
   DOWNTOWN_TO   : constant := 13;
   LEAP_FROM     : constant := 7;  --  where the leap leaves and rejoins,
   LEAP_TO       : constant := 12;
   FORK          : constant := 15;  --  and the shortcut.
   REJOIN        : constant := 17;
   LEAP_LIP      : constant := 26.0;  --  Metres along the leap to its ramp's lip (22 m of ramp, 3.5 m up, 18 degrees),
   LEAP_HOUSE    : constant := 10.0;  --  from there to the middle of the house,
   LEAP_LANDING  : constant := 17.0;  --  and to the top of the landing, which runs down to the road from 3 m.
   HOUSE_SCALE   : constant := 4.8;   --  The house model is 0.83 high: 4 m, under the flight of a car at 22 m/s.
   SHORTCUT_VIA  : constant Point_2D := (-220.0, -35.0);

   function Catmull_Rom (P0, P1, P2, P3 : Point_2D; T : Float) return Point_2D is
      function One (A, B, C, D : Float) return Float is
        (0.5 * (2.0 * B + (C - A) * T + (2.0 * A - 5.0 * B + 4.0 * C - D) * T ** 2
                + (3.0 * B - A - 3.0 * C + D) * T ** 3));
   begin
      return (One (P0.X, P1.X, P2.X, P3.X), One (P0.Z, P1.Z, P2.Z, P3.Z));
   end Catmull_Rom;

   --  Samples evenly spaced about 2.5 m apart along the spline through Controls: a loop through all of them if
   --  Closed, else from the second to the last but one (the ends only set the direction).
   procedure Sample_Spline (Controls : Point_List; Closed : Boolean; Path : out Path_Samples) is
      STEPS    : constant := 32;
      N        : constant Natural := Controls'Length;
      Segments : constant Natural := (if Closed then N else N - 3);
      Dense    : array (0 .. Segments * STEPS) of Point_2D;
      Along    : array (Dense'Range) of Float := [others => 0.0];

      function Control (I : Integer) return Point_2D is (Controls (Controls'First + I mod N));
   begin
      for S in 0 .. Segments - 1 loop
         for K in 0 .. STEPS - 1 loop
            declare
               Base : constant Integer := (if Closed then S else S + 1);
            begin
               Dense (S * STEPS + K) := Catmull_Rom
                 (Control (Base - 1), Control (Base), Control (Base + 1), Control (Base + 2),
                  Float (K) / Float (STEPS));
            end;
         end loop;
      end loop;
      Dense (Dense'Last) := (if Closed then Dense (0) else Control (N - 2));
      for I in 1 .. Dense'Last loop
         Along (I) := Along (I - 1)
           + Sqrt ((Dense (I).X - Dense (I - 1).X) ** 2 + (Dense (I).Z - Dense (I - 1).Z) ** 2);
      end loop;
      declare
         Total : constant Float := Along (Dense'Last);
         Count : constant Positive := Positive (Float'Rounding (Total / 2.5));
         J     : Natural := 0;
      begin
         Path.Length := Total;
         Path.Spacing := Total / Float (Count);
         Path.Count := (if Closed then Count else Count + 1);
         for I in 0 .. Path.Count - 1 loop
            declare
               S : constant Float := Float (I) * Path.Spacing;
               T : Float;
            begin
               while J < Dense'Last - 1 and then Along (J + 1) < S loop
                  J := J + 1;
               end loop;
               T := Clamp ((S - Along (J)) / Float'Max (1.0E-6, Along (J + 1) - Along (J)), 0.0, 1.0);
               Path.Points (I) := (Lerp (Dense (J).X, Dense (J + 1).X, T), 0.0, Lerp (Dense (J).Z, Dense (J + 1).Z, T));
            end;
         end loop;
      end;
   end Sample_Spline;

   function Index (Path : Path_Samples; Closed : Boolean; I : Integer) return Natural is
     (if Closed then I mod Path.Count else Integer'Max (0, Integer'Min (Path.Count - 1, I)));

   --  Set each sample's height to the average of the hills' over Radius samples either side, twice.
   procedure Follow_Hills (Path : in out Path_Samples; Closed : Boolean; Radius : Positive) is
      type Heights is array (0 .. Path.Count - 1) of Float;
      Raw : Heights;
   begin
      for I in Raw'Range loop
         Raw (I) := Natural_Height (Path.Points (I).X, Path.Points (I).Z);
      end loop;
      for Pass in 1 .. 2 loop
         declare
            Smooth : Heights;
         begin
            for I in Raw'Range loop
               Smooth (I) := 0.0;
               for K in -Radius .. Radius loop
                  Smooth (I) := Smooth (I) + Raw (Index (Path, Closed, I + K));
               end loop;
               Smooth (I) := Smooth (I) / Float (2 * Radius + 1);
            end loop;
            Raw := Smooth;
         end;
      end loop;
      for I in Raw'Range loop
         Path.Points (I).Y := Raw (I);
      end loop;
   end Follow_Hills;

   --  A smooth hill of Height and Length metres on the road, centred on sample Centre: a car fast enough leaves the
   --  road at its top.
   procedure Add_Crest (Path : in out Path_Samples; Closed : Boolean; Centre : Natural; Height, Length : Float) is
      Reach : constant Natural := Natural (Length / 2.0 / Path.Spacing);
   begin
      for K in -Reach .. Reach loop
         declare
            I : constant Natural := Index (Path, Closed, Centre + K);
            U : constant Float := Float (K) * Path.Spacing / (Length / 2.0);
         begin
            Path.Points (I).Y := Path.Points (I).Y + Height * 0.5 * (1.0 + Cos (Pi * Clamp (U, -1.0, 1.0)));
         end;
      end loop;
   end Add_Crest;

   --  How much the road turns over the 50 m around sample I: the straightest stretches carry the crests.
   function Turning (Path : Path_Samples; I : Natural) return Float is
      Total : Float := 0.0;
      Last  : Float := 0.0;
   begin
      for K in -10 .. 12 loop
         declare
            A : constant Vec3 := Path.Points (Index (Path, True, I + K));
            B : constant Vec3 := Path.Points (Index (Path, True, I + K + 1));
            H : constant Float := Arctan (B.Z - A.Z, B.X - A.X);
            D : Float := H - Last;
         begin
            if K > -10 then
               while D > Pi loop
                  D := D - 2.0 * Pi;
               end loop;
               while D < -Pi loop
                  D := D + 2.0 * Pi;
               end loop;
               Total := Total + abs D;
            end if;
            Last := H;
         end;
      end loop;
      return Total;
   end Turning;

   function Nearest_To (Path : Path_Samples; P : Point_2D) return Natural is
      Best   : Natural := 0;
      Best_D : Float := Float'Last;
   begin
      for I in 0 .. Path.Count - 1 loop
         declare
            D : constant Float := (Path.Points (I).X - P.X) ** 2 + (Path.Points (I).Z - P.Z) ** 2;
         begin
            if D < Best_D then
               Best_D := D;
               Best := I;
            end if;
         end;
      end loop;
      return Best;
   end Nearest_To;

   procedure Lay_Roads (Self : in out World) is
      M : Path_Samples renames Self.Roads (Main);
   begin
      Sample_Spline (Main_Controls, True, M);
      Follow_Hills (M, True, 16);
      Self.Branch_From (Shortcut) := Nearest_To (M, Main_Controls (FORK));
      Self.Branch_To (Shortcut) := Nearest_To (M, Main_Controls (REJOIN));
      Self.Branch_From (Leap) := Nearest_To (M, Main_Controls (LEAP_FROM));
      Self.Branch_To (Leap) := Nearest_To (M, Main_Controls (LEAP_TO));
      declare
         Town_From : constant Natural := Nearest_To (M, Main_Controls (DOWNTOWN_FROM));
         Town_To   : constant Natural := Nearest_To (M, Main_Controls (DOWNTOWN_TO));
         Blocked   : array (0 .. M.Count - 1) of Boolean := [others => False];
         type Float_List is array (Positive range <>) of Float;
         Crests    : constant Float_List := [7.0, 6.0, 8.0];
         Fork      : constant Natural := Self.Branch_From (Shortcut);
         Rejoin    : constant Natural := Self.Branch_To (Shortcut);

         procedure Block (From, To : Integer) is
         begin
            for I in From .. To loop
               Blocked (Index (M, True, I)) := True;
            end loop;
         end Block;
      begin
         --  Three big crests on the straightest stretches, away from the start grid, downtown and the
         --  stretch the shortcut skips.
         Block (-24, 16);
         Block (Town_From - 16, Town_To + 16);
         Block (Fork - 16, Rejoin + 16);
         for Height of Crests loop
            declare
               Best   : Natural := 0;
               Best_T : Float := Float'Last;
            begin
               for I in Blocked'Range loop
                  if not Blocked (I) and then Turning (M, I) < Best_T then
                     Best_T := Turning (M, I);
                     Best := I;
                  end if;
               end loop;
               Add_Crest (M, True, Best, Height, 64.0);
               Block (Best - 44, Best + 44);
            end;
         end loop;
      end;

      --  The shortcut leaves at the fork, climbs the mountains' foot over a ramp and rejoins after the hairpin.
      declare
         S        : Path_Samples renames Self.Roads (Shortcut);
         Fork     : constant Natural := Self.Branch_From (Shortcut);
         Rejoin   : constant Natural := Self.Branch_To (Shortcut);
         From     : constant Vec3 := M.Points (Fork);
         To       : constant Vec3 := M.Points (Rejoin);
         Before   : constant Vec3 := M.Points (Index (M, True, Fork - 8));
         After    : constant Vec3 := M.Points (Index (M, True, Rejoin + 8));

         --  The main road's point K samples from I, moved Off metres to the side the shortcut goes.
         function Beside (I : Natural; K : Integer; Off : Float) return Point_2D is
            P    : constant Vec3 := M.Points (Index (M, True, I + K));
            T    : constant Vec3 := Tangent (Self, Main, Index (M, True, I + K));
            Away : constant Float := (SHORTCUT_VIA.X - P.X) * T.Z - (SHORTCUT_VIA.Z - P.Z) * T.X;
            Sign : constant Float := (if Away >= 0.0 then 1.0 else -1.0);
         begin
            return (P.X + Sign * Off * T.Z, P.Z - Sign * Off * T.X);
         end Beside;

         --  It parts from the main road and meets it again gently, side by side for a few metres.
         Controls : constant Point_List :=
           [(Before.X, Before.Z), (From.X, From.Z), Beside (Fork, 8, 7.0), SHORTCUT_VIA,
            Beside (Rejoin, -8, 7.0), (To.X, To.Z), (After.X, After.Z)];
      begin
         Sample_Spline (Controls, False, S);
         Follow_Hills (S, False, 8);
         declare
            Start_Gap : constant Float := From.Y - S.Points (0).Y;
            End_Gap   : constant Float := To.Y - S.Points (S.Count - 1).Y;
            Ramp_At   : constant Natural := S.Count / 2;
            Ramp_Up   : constant Natural := Natural (24.0 / S.Spacing);
            Ramp_Down : constant Natural := Natural (6.0 / S.Spacing);
         begin
            --  A straight grade between its ends, with a third of the hills' rise and fall: the rim's foot is
            --  too steep to climb on dirt at speed.
            for I in 0 .. S.Count - 1 loop
               declare
                  Line : constant Float :=
                    Lerp (S.Points (0).Y, S.Points (S.Count - 1).Y, Float (I) / Float (S.Count - 1));
               begin
                  S.Points (I).Y := Line + 0.35 * (S.Points (I).Y - Line)
                    + Lerp (Start_Gap, End_Gap, Float (I) / Float (S.Count - 1));
               end;
            end loop;
            --  Level with the main road where the two run side by side.
            for I in 0 .. S.Count - 1 loop
               declare
                  Ends : constant Float := Float (Integer'Min (I, S.Count - 1 - I)) * S.Spacing;
                  Main_Y : constant Float := M.Points (Nearest_To (M, (S.Points (I).X, S.Points (I).Z))).Y;
               begin
                  S.Points (I).Y := Lerp (Main_Y, S.Points (I).Y, Smoothstep (8.0, 30.0, Ends));
               end;
            end loop;
            --  The ramp: a rising curve that throws the car up, then a short steep drop under it.
            for K in 0 .. Ramp_Up + Ramp_Down loop
               declare
                  Lift : constant Float :=
                    (if K <= Ramp_Up then 3.2 * (Float (K) / Float (Ramp_Up)) ** 2
                     else 3.2 * (1.0 - Float (K - Ramp_Up) / Float (Ramp_Down)));
               begin
                  S.Points (Ramp_At - Ramp_Up + K).Y := S.Points (Ramp_At - Ramp_Up + K).Y + Lift;
               end;
            end loop;
         end;
      end;

      --  The leap: straight across the C's mouth, level with the main road at both ends, with a ramp to a lip
      --  3.5 m up, a pit under the flight with the house in it, and a long landing that runs gently down to the road,
      --  so a car that clears the house comes down on a slope going its way. One that does not hits the house.
      declare
         L        : Path_Samples renames Self.Roads (Leap);
         From_I   : constant Natural := Self.Branch_From (Leap);
         To_I     : constant Natural := Self.Branch_To (Leap);
         From     : constant Vec3 := M.Points (From_I);
         To       : constant Vec3 := M.Points (To_I);
         Before   : constant Vec3 := M.Points (Index (M, True, From_I - 6));
         After    : constant Vec3 := M.Points (Index (M, True, To_I + 6));
         Controls : constant Point_List :=
           [(Before.X, Before.Z), (From.X, From.Z), (Lerp (From.X, To.X, 0.5), Lerp (From.Z, To.Z, 0.5)),
            (To.X, To.Z), (After.X, After.Z)];
      begin
         Sample_Spline (Controls, False, L);
         declare
            Lip_At  : constant Natural := Natural (LEAP_LIP / L.Spacing);
            Land_At : constant Natural := Natural ((LEAP_LIP + LEAP_LANDING) / L.Spacing);
         begin
            for I in 0 .. L.Count - 1 loop
               declare
                  S       : constant Float := Float (I) * L.Spacing;
                  Base    : constant Float := Lerp (From.Y, To.Y, Float (I) / Float (L.Count - 1));
                  Land    : constant Float := LEAP_LIP + LEAP_LANDING;
                  Ramp    : constant Float := 3.5 * Clamp ((S - (LEAP_LIP - 22.0)) / 22.0, 0.0, 1.0) ** 2;
                  Landing : constant Float :=
                    3.0 * Smoothstep (Land - 2.0, Land, S)
                    * (1.0 - Clamp ((S - Land) / (L.Length - 4.0 - Land), 0.0, 1.0));
               begin
                  L.Points (I).Y := Base + (if S <= LEAP_LIP then Ramp
                                            elsif S < LEAP_LIP + 3.0 then 3.5 * (1.0 - (S - LEAP_LIP) / 3.0)
                                            else Landing);
               end;
            end loop;
            Self.Gap_From := Lip_At;
            Self.Gap_To := Land_At;
         end;
      end;
   end Lay_Roads;

   ---------------------------------------------------------------------------------------------------------------
   --  Terrain

   function Grid_X (I : Natural) return Float is (Float (I) * CELL - HALF);

   --  Cut the roads into the hills: flat to the road's height under it, blending back to the hills over 15 m.
   procedure Carve (Self : in out World) is
   begin
      for I in 0 .. GRID loop
         for J in 0 .. GRID loop
            declare
               X         : constant Float := Grid_X (I);
               Z         : constant Float := Grid_X (J);
               Best_Edge : Float := 1_000.0;
               Road_Y    : Float := 0.0;
               Best_Path : Path_Kind := Main;
            begin
               for Path in Path_Kind loop
                  declare
                     R        : Path_Samples renames Self.Roads (Path);
                     Segments : constant Natural := (if Path = Main then R.Count else R.Count - 1);
                  begin
                     for K in 0 .. Segments - 1 loop
                        declare
                           A : constant Vec3 := R.Points (K);
                        begin
                           if abs (A.X - X) < 40.0 and then abs (A.Z - Z) < 40.0 then
                              declare
                                 B     : constant Vec3 := R.Points ((K + 1) mod R.Count);
                                 DX    : constant Float := B.X - A.X;
                                 DZ    : constant Float := B.Z - A.Z;
                                 T     : constant Float :=
                                   Clamp (((X - A.X) * DX + (Z - A.Z) * DZ) / Float'Max (1.0E-6, DX * DX + DZ * DZ),
                                          0.0, 1.0);
                                 Edge  : constant Float :=
                                   Sqrt ((A.X + T * DX - X) ** 2 + (A.Z + T * DZ - Z) ** 2) - Width (Path) / 2.0;
                              begin
                                 if Edge < Best_Edge then
                                    Best_Edge := Edge;
                                    Road_Y := Lerp (A.Y, B.Y, T);
                                    Best_Path := Path;
                                 end if;
                              end;
                           end if;
                        end;
                     end loop;
                  end;
               end loop;
               Self.Edges (I, J) := Best_Edge;
               Self.Nearest (I, J) := Best_Path;
               Self.Heights (I, J) :=
                 (if Best_Edge > 500.0 then Natural_Height (X, Z)
                  else Lerp (Road_Y, Natural_Height (X, Z), Smoothstep (1.0, 16.0, Best_Edge)));
            end;
         end loop;
      end loop;
   end Carve;

   --  Where (X, Z) falls on the grid: the cell and the fraction across it.
   procedure Locate (X, Z : Float; I, J : out Integer; FX, FZ : out Float) is
      GX : constant Float := Clamp ((X + HALF) / CELL, 0.0, Float (GRID) - 1.0E-3);
      GZ : constant Float := Clamp ((Z + HALF) / CELL, 0.0, Float (GRID) - 1.0E-3);
   begin
      I := Integer (Float'Floor (GX));
      J := Integer (Float'Floor (GZ));
      FX := GX - Float (I);
      FZ := GZ - Float (J);
   end Locate;

   function Height (Self : World; X, Z : Float) return Float is
      I, J   : Integer;
      FX, FZ : Float;

      function At_Grid (A, B : Integer) return Float is
        (Self.Heights (Integer'Max (0, Integer'Min (GRID, A)), Integer'Max (0, Integer'Min (GRID, B))));

      function Cubic (P0, P1, P2, P3, T : Float) return Float is
        (P1 + 0.5 * T * (P2 - P0 + T * (2.0 * P0 - 5.0 * P1 + 4.0 * P2 - P3 + T * (3.0 * (P1 - P2) + P3 - P0))));

      Rows : array (-1 .. 2) of Float;
   begin
      Locate (X, Z, I, J, FX, FZ);
      for K in Rows'Range loop
         Rows (K) := Cubic
           (At_Grid (I - 1, J + K), At_Grid (I, J + K), At_Grid (I + 1, J + K), At_Grid (I + 2, J + K), FX);
      end loop;
      return Cubic (Rows (-1), Rows (0), Rows (1), Rows (2), FZ);
   end Height;

   function Normal (Self : World; X, Z : Float) return Vec3 is
      E : constant := 0.5;
   begin
      return Unit ((Height (Self, X - E, Z) - Height (Self, X + E, Z), 2.0 * E,
                    Height (Self, X, Z - E) - Height (Self, X, Z + E)));
   end Normal;

   function Road_Edge (Self : World; X, Z : Float) return Float is
      I, J   : Integer;
      FX, FZ : Float;
   begin
      Locate (X, Z, I, J, FX, FZ);
      return Lerp (Lerp (Self.Edges (I, J), Self.Edges (I + 1, J), FX),
                   Lerp (Self.Edges (I, J + 1), Self.Edges (I + 1, J + 1), FX), FZ);
   end Road_Edge;

   function Nearest_Road (Self : World; X, Z : Float) return Path_Kind is
      I, J   : Integer;
      FX, FZ : Float;
   begin
      Locate (X, Z, I, J, FX, FZ);
      return Self.Nearest (I + (if FX > 0.5 then 1 else 0), J + (if FZ > 0.5 then 1 else 0));
   end Nearest_Road;

   ---------------------------------------------------------------------------------------------------------------
   --  Gates and scenery

   procedure Place_Gates (Self : in out World) is
      M : Path_Samples renames Self.Roads (Main);

      --  A stretch a detour skips, with 4 samples' room either side.
      function Skipped (I : Natural) return Boolean is
        (for some P in Detour => I + 4 >= Self.Branch_From (P) and then I <= Self.Branch_To (P) + 4);

      Shared : Natural := 0;
   begin
      for I in 0 .. M.Count - 1 loop
         if not Skipped (I) then
            Shared := Shared + 1;
         end if;
      end loop;
      --  Evenly spaced over the road every route shares.
      for K in 0 .. GATES - 1 loop
         declare
            Wanted : constant Natural := K * Shared / GATES;
            Seen   : Natural := 0;
         begin
            for I in 0 .. M.Count - 1 loop
               if not Skipped (I) then
                  if Seen = Wanted then
                     Self.Gates (K) := I;
                     exit;
                  end if;
                  Seen := Seen + 1;
               end if;
            end loop;
         end;
      end loop;
   end Place_Gates;

   type Side_List is array (Positive range <>) of Float;
   Sides : constant Side_List := [-1.0, 1.0];
   type Index_List is array (Positive range <>) of Natural;

   procedure Add (Self : in out World; Item : Prop) is
   begin
      if Self.Prop_Count < MAX_PROPS then
         Self.Props (Self.Prop_Count) := Item;
         Self.Prop_Count := Self.Prop_Count + 1;
      end if;
   end Add;

   --  Room at (X, Z) for something of Radius at least Edge metres from any road.
   function Room (Self : World; X, Z, Radius, Edge : Float) return Boolean is
   begin
      if abs X > HALF - 12.0 or else abs Z > HALF - 12.0 or else Road_Edge (Self, X, Z) < Edge + Radius then
         return False;
      end if;
      for K in 0 .. Self.Prop_Count - 1 loop
         if Flat_Distance (Self.Props (K).Position, (X, 0.0, Z)) < Radius + Self.Props (K).Radius + 1.5 then
            return False;
         end if;
      end loop;
      return True;
   end Room;

   --  The lowest ground under a footprint of Radius, so a building on a slope sinks into it rather than floating.
   function Footing (Self : World; X, Z, Radius : Float) return Float is
      Low : Float := Height (Self, X, Z);
   begin
      for A in 0 .. 7 loop
         Low := Float'Min (Low, Height (Self, X + Radius * Cos (Float (A) * Pi / 4.0),
                                          Z + Radius * Sin (Float (A) * Pi / 4.0)));
      end loop;
      return Low;
   end Footing;

   --  Buildings in a row on both sides of the main road from one control point to another, fronts to the road.
   procedure Line_Street
     (Self    : in out World;
      G       : in out Generator;
      From    : Natural;
      To      : Natural;
      Every   : Positive;
      Kind    : Prop_Kind;
      Setback : Float;
      Scale   : Float;
      Radius  : Float;
      Top     : Float)
   is
      M : Path_Samples renames Self.Roads (Main);
      I : Natural := From;
   begin
      while I <= To loop
         for Side of Sides loop
            declare
               T     : constant Vec3 := Tangent (Self, Main, I);
               Off   : constant Float := Width (Main) / 2.0 + Setback + Between (G, 0.0, 2.0);
               X     : constant Float := M.Points (I).X + Side * T.Z * Off;
               Z     : constant Float := M.Points (I).Z - Side * T.X * Off;
            begin
               if Room (Self, X, Z, Radius, 1.0) then
                  Add (Self, (Kind     => Kind,
                              Variant  => Natural (Float'Floor (Next (G) * 5.99)),
                              Position => (X, Footing (Self, X, Z, Radius * 0.7), Z),
                              Yaw      => Arctan (M.Points (I).X - X, M.Points (I).Z - Z),
                              Scale    => Scale,
                              Radius   => Radius,
                              Top      => Top));
               end if;
            end;
         end loop;
         I := I + Every;
      end loop;
   end Line_Street;

   --  The highest hilltop well away from the roads and from Away (if given), for a landmark.
   function Hilltop (Self : World; Away : Vec3; Keep : Float) return Vec3 is
      Best   : Vec3 := (0.0, -1.0E9, 0.0);
      Step   : constant := 8.0;
      X      : Float := -180.0;
   begin
      while X <= 180.0 loop
         declare
            Z : Float := -180.0;
         begin
            while Z <= 180.0 loop
               if Road_Edge (Self, X, Z) > 35.0 and then Flat_Distance ((X, 0.0, Z), Away) > Keep
                 and then Height (Self, X, Z) > Best.Y
               then
                  Best := (X, Height (Self, X, Z), Z);
               end if;
               Z := Z + Step;
            end loop;
         end;
         X := X + Step;
      end loop;
      return Best;
   end Hilltop;

   procedure Scatter
     (Self     : in out World;
      G        : in out Generator;
      Attempts : Natural;
      Centre   : Vec3;
      Spread   : Float;
      Edge     : Float;
      Rock     : Boolean)
   is
   begin
      for A in 1 .. Attempts loop
         declare
            X     : constant Float := Centre.X + Between (G, -Spread, Spread);
            Z     : constant Float := Centre.Z + Between (G, -Spread, Spread);
            Scale : constant Float := (if Rock then Between (G, 5.0, 8.0) else Between (G, 9.0, 13.0));
            Kind  : constant Prop_Kind := (if Rock then Track_World.Rock elsif Next (G) < 0.45 then Pine else Tree);
            R     : constant Float := (if Rock then 2.5 else 1.0);
            --  Cars cut across the wedge between the roads where they part and meet: keep it clear.
            Wedge : constant Boolean :=
              (for some P in Detour =>
                 Float'Min (Flat_Distance ((X, 0.0, Z), Self.Roads (Main).Points (Self.Branch_From (P))),
                            Flat_Distance ((X, 0.0, Z), Self.Roads (Main).Points (Self.Branch_To (P)))) < 45.0)
              and then Road_Edge (Self, X, Z) < 14.0;
         begin
            if not Wedge and then Room (Self, X, Z, R, Edge) then
               Add (Self, (Kind     => Kind,
                           Variant  => 0,
                           Position => (X, Height (Self, X, Z) - 0.2, Z),
                           Yaw      => Between (G, 0.0, 2.0 * Pi),
                           Scale    => Scale,
                           Radius   => R,
                           Top      => Height (Self, X, Z) + (if Rock then 0.5 else 0.7) * Scale));
            end if;
         end;
      end loop;
   end Scatter;

   procedure Dress (Self : in out World) is
      G : Generator;
      M : Path_Samples renames Self.Roads (Main);
      S : Path_Samples renames Self.Roads (Shortcut);
   begin
      --  Cones along both sides of the shortcut's mouth.
      for I of Index_List'[6, 9, 12] loop
         for Side of Sides loop
            declare
               T   : constant Vec3 := Tangent (Self, Shortcut, I);
               Off : constant Float := Width (Shortcut) / 2.0 + 0.8;
               X   : constant Float := S.Points (I).X + Side * T.Z * Off;
               Z   : constant Float := S.Points (I).Z - Side * T.X * Off;
            begin
               Add (Self, (Cone, 0, (X, Height (Self, X, Z), Z), 0.0, 2.0, 0.0, 0.0));
            end;
         end loop;
      end loop;
      --  The house in the leap's pit, end on to the leap so a car flies its length.
      declare
         L     : Path_Samples renames Self.Roads (Leap);
         At_I  : constant Natural := Natural ((LEAP_LIP + LEAP_HOUSE) / L.Spacing);
         T     : constant Vec3 := Tangent (Self, Leap, At_I);
         P     : constant Vec3 := L.Points (At_I);
         Floor : constant Float := Height (Self, P.X, P.Z);
      begin
         Add (Self, (House, 0, (P.X, Floor, P.Z), Arctan (T.X, T.Z) + Pi / 2.0, HOUSE_SCALE, 3.4,
                     Floor + 0.83 * HOUSE_SCALE));
      end;
      declare
         Mill  : constant Vec3 := Hilltop (Self, (1.0E6, 0.0, 0.0), 0.0);
         Tower : constant Vec3 := Hilltop (Self, Mill, 150.0);
      begin
         Add (Self, (Windmill, 0, (Mill.X, Footing (Self, Mill.X, Mill.Z, 4.0), Mill.Z), 0.6, 14.0, 5.0, 1.0E4));
         Add (Self, (Water_Tower, 0, (Tower.X, Footing (Self, Tower.X, Tower.Z, 4.0), Tower.Z), 2.0, 12.0, 5.0,
                     1.0E4));
      end;
      Line_Street (Self, G, Nearest_To (M, Main_Controls (SUBURB_FROM)), Nearest_To (M, Main_Controls (SUBURB_TO)),
                   11, House, 9.0, 11.0, 6.5, 1.0E4);
      Line_Street (Self, G, Nearest_To (M, Main_Controls (DOWNTOWN_FROM)), Nearest_To (M, Main_Controls (DOWNTOWN_TO)),
                   7, Shop, 6.5, 12.0, 6.0, 1.0E4);
      --  A thicket round the fork, half hiding the shortcut; then woods and rocks everywhere else.
      Scatter (Self, G, 60, M.Points (Self.Branch_From (Shortcut)), 35.0, 9.0, False);
      Scatter (Self, G, 700, (0.0, 0.0, 0.0), HALF - 14.0, 6.0, False);
      Scatter (Self, G, 50, (0.0, 0.0, 0.0), HALF - 14.0, 8.0, True);
   end Dress;

   function New_World return World_Access is
      Result : constant World_Access := new World;
   begin
      Lay_Roads (Result.all);
      Carve (Result.all);
      Place_Gates (Result.all);
      Dress (Result.all);
      return Result;
   end New_World;

   procedure Free (Item : in out World_Access) is
      procedure Release is new Ada.Unchecked_Deallocation (World, World_Access);
   begin
      Release (Item);
   end Free;

   ---------------------------------------------------------------------------------------------------------------
   --  Queries

   function Samples (Self : World; Path : Path_Kind) return Positive is (Self.Roads (Path).Count);
   function Point (Self : World; Path : Path_Kind; Index : Natural) return Vec3 is (Self.Roads (Path).Points (Index));
   function Length (Self : World; Path : Path_Kind) return Float is (Self.Roads (Path).Length);
   function Spacing (Self : World; Path : Path_Kind) return Float is (Self.Roads (Path).Spacing);
   function Branch_From (Self : World; Path : Detour) return Natural is (Self.Branch_From (Path));
   function Branch_To (Self : World; Path : Detour) return Natural is (Self.Branch_To (Path));
   function Gap_From (Self : World) return Natural is (Self.Gap_From);
   function Gap_To (Self : World) return Natural is (Self.Gap_To);
   function Gate (Self : World; Number : Natural) return Natural is (Self.Gates (Number));
   function Props (Self : World) return Natural is (Self.Prop_Count);
   function Get_Prop (Self : World; Number : Natural) return Prop is (Self.Props (Number));

   function Tangent (Self : World; Path : Path_Kind; Index : Natural) return Vec3 is
      R : Path_Samples renames Self.Roads (Path);
      C : constant Boolean := Path = Main;
   begin
      return Unit (R.Points (Track_World.Index (R, C, Index + 1)) - R.Points (Track_World.Index (R, C, Index - 1)));
   end Tangent;

   function Nearest (Self : World; Path : Path_Kind; X, Z : Float; Hint, Window : Natural) return Natural is
      R      : Path_Samples renames Self.Roads (Path);
      C      : constant Boolean := Path = Main;
      Best   : Natural := Hint;
      Best_D : Float := Float'Last;
      Reach  : constant Integer := (if Window = 0 or else 2 * Window + 1 >= R.Count then R.Count else Window);
   begin
      for K in (if Reach = R.Count then 0 else -Reach) .. (if Reach = R.Count then R.Count - 1 else Reach) loop
         declare
            I : constant Natural := (if Reach = R.Count then K else Index (R, C, Hint + K));
            D : constant Float := (R.Points (I).X - X) ** 2 + (R.Points (I).Z - Z) ** 2;
         begin
            if D < Best_D then
               Best_D := D;
               Best := I;
            end if;
         end;
      end loop;
      return Best;
   end Nearest;

   ---------------------------------------------------------------------------------------------------------------
   --  Meshes. Godot draws a triangle's front where its corners run clockwise seen from that side.

   procedure Fill_Terrain
     (Self     : World;
      Vertices : out Vec3_Array;
      Normals  : out Vec3_Array;
      Colors   : out Color_Array;
      Indices  : out Index_Array)
   is
      use type Interfaces.Integer_32;
      G : Generator;
   begin
      for I in 0 .. GRID loop
         for J in 0 .. GRID loop
            declare
               V     : constant Natural := Vertices'First + J * (GRID + 1) + I;
               X     : constant Float := Grid_X (I);
               Z     : constant Float := Grid_X (J);
               H     : constant Float := Self.Heights (I, J);
               N     : constant Vec3 :=
                 Unit ((Self.Heights (Integer'Max (0, I - 1), J) - Self.Heights (Integer'Min (GRID, I + 1), J),
                        2.0 * CELL,
                        Self.Heights (I, Integer'Max (0, J - 1)) - Self.Heights (I, Integer'Min (GRID, J + 1))));
               Speck : constant Float := Between (G, -0.04, 0.04);
               Edge  : constant Float := Self.Edges (I, J);
            begin
               Vertices (V) := (X, H, Z);
               Normals (Normals'First + (V - Vertices'First)) := N;
               Colors (Colors'First + (V - Vertices'First)) :=
                 (if Edge < 2.5 then (0.56 + Speck, 0.50 + Speck, 0.40, 1.0)
                  elsif N.Y < 0.8 or else H > 26.0 then (0.50 + Speck, 0.48 + Speck, 0.45 + Speck, 1.0)
                  else (0.30 + Speck + Clamp (H / 120.0, 0.0, 0.15), 0.52 + Speck, 0.22 + Clamp (H / 200.0, 0.0, 0.05),
                        1.0));
            end;
         end loop;
      end loop;
      for I in 0 .. GRID - 1 loop
         for J in 0 .. GRID - 1 loop
            declare
               K   : constant Natural := Indices'First + (J * GRID + I) * 6;
               V00 : constant Interfaces.Integer_32 := Interfaces.Integer_32 (J * (GRID + 1) + I);
               V10 : constant Interfaces.Integer_32 := V00 + 1;
               V01 : constant Interfaces.Integer_32 := V00 + (GRID + 1);
               V11 : constant Interfaces.Integer_32 := V01 + 1;
            begin
               Indices (K .. K + 5) := [V00, V10, V01, V10, V11, V01];
            end;
         end loop;
      end loop;
   end Fill_Terrain;

   function Segments (Self : World) return Natural is
     (Self.Roads (Main).Count + Self.Roads (Shortcut).Count - 1 + Self.Roads (Leap).Count - 1);
   function Road_Vertices (Self : World) return Natural is (Segments (Self) * 12);
   function Road_Indices (Self : World) return Natural is (Segments (Self) * 18);

   procedure Fill_Road
     (Self     : World;
      Vertices : out Vec3_Array;
      Normals  : out Vec3_Array;
      Colors   : out Color_Array;
      Indices  : out Index_Array)
   is
      use type Interfaces.Integer_32;
      LIFT     : constant := 0.05;
      STRIPE   : constant := 0.5;
      White    : constant Color := (0.92, 0.92, 0.88, 1.0);
      Asphalt  : constant Color := (0.20, 0.20, 0.22, 1.0);
      Dirt     : constant Color := (0.48, 0.36, 0.24, 1.0);
      V        : Natural := 0;
      K        : Natural := 0;

      --  One quad between the strips at offsets Left and Right from the centre line, at samples A and B.
      procedure Quad (Path : Path_Kind; A, B : Natural; Left, Right : Float; Shade : Color) is
         R       : Path_Samples renames Self.Roads (Path);
         Corners : array (0 .. 3) of Vec3;
         Base    : constant Interfaces.Integer_32 := Interfaces.Integer_32 (V);
      begin
         for End_Index in 0 .. 1 loop
            declare
               I : constant Natural := (if End_Index = 0 then A else B);
               T : constant Vec3 := Tangent (Self, Path, I);
               P : constant Vec3 := R.Points (I);
               S : constant Vec3 := Unit ((T.Z, 0.0, -T.X));
            begin
               Corners (End_Index * 2) := P + Left * S + (0.0, LIFT, 0.0);
               Corners (End_Index * 2 + 1) := P + Right * S + (0.0, LIFT, 0.0);
            end;
         end loop;
         for C of Corners loop
            Vertices (Vertices'First + V) := C;
            Normals (Normals'First + V) := Normal (Self, C.X, C.Z);
            Colors (Colors'First + V) := Shade;
            V := V + 1;
         end loop;
         --  Corners 0, 1 at A and 2, 3 at B; flip both triangles if they would face down.
         if Cross (Corners (1) - Corners (0), Corners (2) - Corners (0)).Y < 0.0 then
            Indices (Indices'First + K .. Indices'First + K + 5) :=
              [Base, Base + 1, Base + 2, Base + 1, Base + 3, Base + 2];
         else
            Indices (Indices'First + K .. Indices'First + K + 5) :=
              [Base, Base + 2, Base + 1, Base + 1, Base + 2, Base + 3];
         end if;
         K := K + 6;
      end Quad;
   begin
      for Path in Path_Kind loop
         declare
            R    : Path_Samples renames Self.Roads (Path);
            W    : constant Float := Width (Path) / 2.0;
            Last : constant Natural := (if Path = Main then R.Count - 1 else R.Count - 2);
         begin
            for I in 0 .. Last loop
               declare
                  B     : constant Natural := (I + 1) mod R.Count;
                  Gap   : constant Boolean := Path = Leap and then I in Self.Gap_From .. Self.Gap_To - 4;
                  Edge  : constant Color := (if Path = Shortcut or else Gap then Dirt else White);
                  Floor : constant Color :=
                    (if Path = Shortcut or else Gap then Dirt elsif Path = Main and then I = 0 then White
                     else Asphalt);
               begin
                  Quad (Path, I, B, -W, -W + STRIPE, Edge);
                  Quad (Path, I, B, -W + STRIPE, W - STRIPE, Floor);
                  Quad (Path, I, B, W - STRIPE, W, Edge);
               end;
            end loop;
         end;
      end loop;
   end Fill_Road;

end Track_World;
