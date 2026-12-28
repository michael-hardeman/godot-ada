with Ada.Numerics.Elementary_Functions;
with Ada.Unchecked_Deallocation;
with Building_Shapes; use Building_Shapes;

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

   --  The race's road, in the order it is driven: east along the start straight, south through the suburb's
   --  S-bends, west to downtown and round its loop (north up the first stretch, round the top, and west across
   --  the first stretch over the jump), through the chicane, north past the fork, round the hairpin the shortcut
   --  skips, and home.
   Main_Controls : constant Point_List :=
     [(0.0, -180.0), (120.0, -190.0), (200.0, -130.0), (205.0, -30.0), (160.0, 60.0), (185.0, 150.0),
      (110.0, 190.0), (35.0, 180.0), (20.0, 120.0), (18.0, 40.0), (22.0, -30.0), (55.0, -65.0), (105.0, -62.0),
      (135.0, -25.0), (115.0, 18.0), (65.0, 30.0), (-25.0, 45.0), (-45.0, 95.0), (-48.0, 150.0), (-70.0, 186.0),
      (-98.0, 187.0), (-124.0, 189.0), (-146.0, 175.0), (-170.0, 171.0), (-196.0, 132.0),
      (-205.0, 40.0), (-95.0, -45.0), (-195.0, -110.0), (-130.0, -180.0)];

   SUBURB_FROM   : constant := 3;  --  Main_Controls between which the houses stand,
   SUBURB_TO     : constant := 5;
   DOWNTOWN_FROM : constant := 7;  --  the shops, round the loop,
   DOWNTOWN_TO   : constant := 19;
   CHICANE_TO    : constant := 24;
   --  Where the detours leave the main road and rejoin it, on fairly straight stretches so each can part from it
   --  and meet it at a shallow angle, and the points they pass through between.
   --  The underpass does not leave the main road: it starts across a gully, past the crest at UNDER_LAUNCH, in
   --  line with a car that leaves the crest on its right. UNDER_MOUTH begins it: a handle, then its start. From
   --  UNDER_FORK a driver taking it heads for the mouth.
   UNDER_FORK    : constant Point_2D := (203.0, -122.0);
   UNDER_LAUNCH  : constant Point_2D := (210.0, -80.0);
   UNDER_REJOIN  : constant Point_2D := (95.0, 190.0);
   UNDER_MOUTH   : constant Point_List := [(223.0, -58.0), (228.0, -40.0)];
   UNDER_VIA     : constant Point_List := [(237.0, -8.0), (232.0, 28.0), (205.0, 70.0), (176.0, 118.0), (140.0, 165.0)];
   UNDER_CREST   : constant := 5.0;
   GULLY_DEPTH   : constant := 4.0;
   GULLY_REACH   : constant := 24;  --  samples of the underpass's start the gully runs beside
   FORK          : constant Point_2D := (-204.0, 78.0);
   REJOIN        : constant Point_2D := (-185.0, -135.0);
   SHORTCUT_VIA  : constant Point_List := [(-218.0, 10.0), (-222.0, -40.0), (-218.0, -90.0)];
   JUMP_LIFT     : constant := 3.5;   --  The jump's lip, metres above the road it crosses, at the top of
   JUMP_RAMP     : constant := 22.0;  --  a ramp this long;
   JUMP_LAND     : constant := 3.0;   --  the top of the landing, which runs down to the road over
   JUMP_RUNOUT   : constant := 30.0;  --  this many metres.
   JUMP_MARGIN   : constant := 3.0;   --  Room beside the road crossed before the lip and the landing.
   CLEARANCE     : constant := 7.0;   --  Between the bridge's road and the underpass's.
   DECK_REACH    : constant := 0.8;   --  How far past the road's edge the deck reaches.
   DECK_APPROACH : constant := 10;    --  Samples of road before and after the deck driven on as the deck is.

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

   type Index_List is array (Positive range <>) of Natural;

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

   --  The main road's point K samples from I, moved Off metres to its side nearest Toward.
   function Beside (Self : World; I : Natural; K : Integer; Off : Float; Toward : Point_2D) return Point_2D is
      M    : Path_Samples renames Self.Roads (Main);
      P    : constant Vec3 := M.Points (Index (M, True, I + K));
      T    : constant Vec3 := Tangent (Self, Main, Index (M, True, I + K));
      Away : constant Float := (Toward.X - P.X) * T.Z - (Toward.Z - P.Z) * T.X;
      Sign : constant Float := (if Away >= 0.0 then 1.0 else -1.0);
   begin
      return (P.X + Sign * Off * T.Z, P.Z - Sign * Off * T.X);
   end Beside;

   --  A straight grade from the main road's height beside Path's start to its height beside its end, with a third
   --  of the hills' rise and fall.
   procedure Grade (Self : in out World; Path : Detour) is
      S         : Path_Samples renames Self.Roads (Path);
      M         : Path_Samples renames Self.Roads (Main);
      Start_Gap : constant Float :=
        M.Points (Nearest_To (M, (S.Points (0).X, S.Points (0).Z))).Y - S.Points (0).Y;
      End_Gap   : constant Float :=
        M.Points (Nearest_To (M, (S.Points (S.Count - 1).X, S.Points (S.Count - 1).Z))).Y - S.Points (S.Count - 1).Y;
      First     : constant Float := S.Points (0).Y;
      Last      : constant Float := S.Points (S.Count - 1).Y;
   begin
      for I in 0 .. S.Count - 1 loop
         declare
            T    : constant Float := Float (I) / Float (S.Count - 1);
            Line : constant Float := Lerp (First, Last, T);
         begin
            S.Points (I).Y := Line + 0.35 * (S.Points (I).Y - Line) + Lerp (Start_Gap, End_Gap, T);
         end;
      end loop;
   end Grade;

   --  Level Path with the main road near its ends, until the two roads are 12 m clear of each other, so where they
   --  overlap they are one surface; from 40 to 70 m from the ends it keeps its own height regardless. With
   --  Apart_Start, its start keeps level with the main road beside it however far apart they are.
   procedure Level_Ends (Self : in out World; Path : Detour; Apart_Start : Boolean := False) is
      M     : Path_Samples renames Self.Roads (Main);
      S     : Path_Samples renames Self.Roads (Path);
      Touch : constant Float := (Width (Main) + Width (Path)) / 2.0;
   begin
      for I in 0 .. S.Count - 1 loop
         declare
            Ends   : constant Float := Float (Integer'Min (I, S.Count - 1 - I)) * S.Spacing;
            At_I   : constant Natural := Nearest_To (M, (S.Points (I).X, S.Points (I).Z));
            Near   : Vec3 := M.Points (At_I);
            Apart  : constant Float := Flat_Distance (Near, S.Points (I));
         begin
            --  The main road's height level with the sample, between the main road's samples either side.
            for J of Index_List'[Index (M, True, At_I - 1), At_I] loop
               declare
                  A  : constant Vec3 := M.Points (J);
                  B  : constant Vec3 := M.Points (Index (M, True, J + 1));
                  DX : constant Float := B.X - A.X;
                  DZ : constant Float := B.Z - A.Z;
                  T  : constant Float :=
                    ((S.Points (I).X - A.X) * DX + (S.Points (I).Z - A.Z) * DZ) / Float'Max (1.0E-6, DX * DX + DZ * DZ);
               begin
                  if T in 0.0 .. 1.0 then
                     Near.Y := Lerp (A.Y, B.Y, T);
                  end if;
               end;
            end loop;
            S.Points (I).Y :=
              Lerp (Near.Y, S.Points (I).Y,
                    (if Apart_Start and then I < S.Count / 2 then Smoothstep (40.0, 70.0, Ends)
                     else Float'Max (Smoothstep (Touch, Touch + 12.0, Apart), Smoothstep (40.0, 70.0, Ends))));
         end;
      end loop;
   end Level_Ends;

   --  A detour's spline: from the main road at Fork, parting gently, through Via, and back beside it to Rejoin.
   --  A detour's spline: it peels off the main road at Fork, its outer edge just inside the main road's, easing away
   --  over Peel samples before it heads through Via, and comes back the same way to Rejoin, like a slip road. Given
   --  a Mouth, it starts there instead, apart from the main road.
   procedure Lay_Detour (Self : in out World; Path : Detour; Via : Point_List; Peel : Positive;
                         Mouth : Point_List := []) is
      Fork   : constant Natural := Self.Branch_From (Path);
      Rejoin : constant Natural := Self.Branch_To (Path);
      Edge   : constant Float := (Width (Main) - Width (Path)) / 2.0 - 1.5;
      Out_To : constant Point_2D := Via (Via'First);
      In_To  : constant Point_2D := Via (Via'Last);

      --  Off the main road K samples from I, eased out by the fraction F of the peel: 6 m in all.
      function Eased (I : Natural; K : Integer; F : Float; Toward : Point_2D) return Point_2D is
        (Beside (Self, I, K, Edge + 6.0 * F * F, Toward));
   begin
      Sample_Spline
        ((if Mouth'Length > 0 then Mouth
          else Point_List'[Eased (Fork, -8, 0.0, Out_To), Eased (Fork, 0, 0.0, Out_To),
                           Eased (Fork, Peel / 3, 1.0 / 3.0, Out_To), Eased (Fork, 2 * Peel / 3, 2.0 / 3.0, Out_To),
                           Eased (Fork, Peel, 1.0, Out_To)])
         & Via
         & Point_List'[Eased (Rejoin, -Peel, 1.0, In_To), Eased (Rejoin, -2 * Peel / 3, 2.0 / 3.0, In_To),
                       Eased (Rejoin, -Peel / 3, 1.0 / 3.0, In_To), Eased (Rejoin, 0, 0.0, In_To),
                       Eased (Rejoin, 8, 0.0, In_To)],
         False, Self.Roads (Path));
   end Lay_Detour;

   procedure Lay_Roads (Self : in out World) is
      M     : Path_Samples renames Self.Roads (Main);
      Jump  : Natural := 0;  --  The later stretch's sample over the earlier one's,
      Under : Natural := 0;  --  and that.
      Gap   : Float;         --  Metres along the later stretch from the crossing to the lip and to the landing.
   begin
      Sample_Spline (Main_Controls, True, M);
      Follow_Hills (M, True, 16);
      Self.Branch_From (Shortcut) := Nearest_To (M, FORK);
      Self.Branch_To (Shortcut) := Nearest_To (M, REJOIN);
      Self.Branch_From (Underpass) := Nearest_To (M, UNDER_FORK);
      Self.Branch_To (Underpass) := Nearest_To (M, UNDER_REJOIN);

      --  The loop's crossing: the two samples nearest each other that lie far apart along the road. Both stretches
      --  come level there.
      declare
         Best : Float := Float'Last;
      begin
         for I in 0 .. M.Count - 1 loop
            for J in I + 40 .. M.Count - 1 loop
               if M.Count - (J - I) > 40
                 and then (M.Points (I).X - M.Points (J).X) ** 2 + (M.Points (I).Z - M.Points (J).Z) ** 2 < Best
               then
                  Best := (M.Points (I).X - M.Points (J).X) ** 2 + (M.Points (I).Z - M.Points (J).Z) ** 2;
                  Under := I;
                  Jump := J;
               end if;
            end loop;
         end loop;
         declare
            A     : constant Vec3 := Tangent (Self, Main, Under);
            B     : constant Vec3 := Tangent (Self, Main, Jump);
            Level : constant Float := (M.Points (Under).Y + M.Points (Jump).Y) / 2.0;
         begin
            Gap := (Width (Main) / 2.0 + JUMP_MARGIN) / Float'Max (0.3, abs (A.X * B.Z - A.Z * B.X));
            for Centre of Index_List'[Under, Jump] loop
               for K in -30 .. 30 loop
                  declare
                     I : constant Natural := Index (M, True, Centre + K);
                  begin
                     M.Points (I).Y :=
                       Lerp (Level, M.Points (I).Y, Smoothstep (10.0, 70.0, abs (Float (K)) * M.Spacing));
                  end;
               end loop;
            end loop;
         end;
      end;

      declare
         Town_From : constant Natural := Nearest_To (M, Main_Controls (DOWNTOWN_FROM));
         Town_To   : constant Natural := Nearest_To (M, Main_Controls (CHICANE_TO));
         Blocked   : array (0 .. M.Count - 1) of Boolean := [others => False];
         type Float_List is array (Positive range <>) of Float;
         Crests    : constant Float_List := [6.0, 8.0];

         procedure Block (From, To : Integer) is
         begin
            for I in From .. To loop
               Blocked (Index (M, True, I)) := True;
            end loop;
         end Block;
      begin
         --  Two more big crests on the straightest stretches, away from the start grid, downtown, the chicane and the
         --  stretches the detours skip.
         Block (-24, 16);
         Block (Town_From - 16, Town_To + 16);
         for P in Detour loop
            Block (Self.Branch_From (P) - 16, Self.Branch_To (P) + 16);
         end loop;
         --  The crest that throws cars across the gully to the underpass, and over the main road's bend after it.
         Add_Crest (M, True, Nearest_To (M, UNDER_LAUNCH), UNDER_CREST, 64.0);
         Block (Nearest_To (M, UNDER_LAUNCH) - 44, Nearest_To (M, UNDER_LAUNCH) + 44);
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
               if Best_T < Float'Last then
                  Add_Crest (M, True, Best, Height, 64.0);
                  Block (Best - 44, Best + 44);
               end if;
            end;
         end loop;
      end;

      --  The jump: a ramp to a lip JUMP_LIFT up, a drop to the road crossed, and a steep face up to a landing that
      --  runs down to the road. A car that falls short lands on the earlier stretch.
      declare
         Reach : constant Integer := Integer ((Gap + JUMP_RAMP) / M.Spacing) + 1;
         Out_K : constant Integer := Integer ((Gap + JUMP_RUNOUT) / M.Spacing) + 1;
      begin
         for K in -Reach .. Out_K loop
            declare
               S    : constant Float := Float (K) * M.Spacing;
               I    : constant Natural := Index (M, True, Jump + K);
               Lift : constant Float :=
                 (if S <= -Gap then JUMP_LIFT * Clamp ((S + Gap + JUMP_RAMP) / JUMP_RAMP, 0.0, 1.0) ** 2
                  elsif S < -Gap + 2.0 then JUMP_LIFT * (1.0 - (S + Gap) / 2.0)
                  elsif S < Gap - 2.0 then 0.0
                  elsif S < Gap then JUMP_LAND * (S - Gap + 2.0) / 2.0
                  else JUMP_LAND * (1.0 - Smoothstep (Gap, Gap + JUMP_RUNOUT, S)));
            begin
               M.Points (I).Y := M.Points (I).Y + Lift;
            end;
         end loop;
         Self.Jump_Under := Under;
         Self.Jump_Lip := Index (M, True, Jump - Integer (Float'Floor (Gap / M.Spacing)));
         Self.Jump_Landing := Index (M, True, Jump + Integer (Float'Ceiling (Gap / M.Spacing)));
      end;

      --  The shortcut leaves at the fork, climbs the mountains' foot over a ramp and rejoins after the hairpin.
      declare
         S        : Path_Samples renames Self.Roads (Shortcut);
      begin
         Lay_Detour (Self, Shortcut, SHORTCUT_VIA, 10);
         Follow_Hills (S, False, 8);
         declare
            Ramp_At   : constant Natural := S.Count / 2;
            Ramp_Up   : constant Natural := Natural (24.0 / S.Spacing);
            Ramp_Down : constant Natural := Natural (6.0 / S.Spacing);
         begin
            --  The rim's foot is too steep to climb on dirt at speed.
            Grade (Self, Shortcut);
            Level_Ends (Self, Shortcut);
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

      --  The underpass cuts inside the suburb's S-bends and under the main road, which crosses it on a bridge:
      --  the one rises and the other dips to CLEARANCE apart.
      declare
         U      : Path_Samples renames Self.Roads (Underpass);
         Best   : Float := Float'Last;
         Over   : Natural := 0;
         Cross  : Natural := 0;

         function To_Under (I : Natural) return Float is
            D : Float := Float'Last;
         begin
            for K in 0 .. U.Count - 1 loop
               D := Float'Min (D, Flat_Distance (M.Points (I), U.Points (K)));
            end loop;
            return D;
         end To_Under;
      begin
         Lay_Detour (Self, Underpass, UNDER_VIA, 12, UNDER_MOUTH);
         Follow_Hills (U, False, 8);
         --  It parts from the main road slowly: on a grade, close to the main road's height at each end.
         Grade (Self, Underpass);
         Level_Ends (Self, Underpass, Apart_Start => True);
         for I in 12 .. U.Count - 13 loop
            for J in Self.Branch_From (Underpass) .. Self.Branch_To (Underpass) loop
               if Flat_Distance (U.Points (I), M.Points (J)) < Best then
                  Best := Flat_Distance (U.Points (I), M.Points (J));
                  Cross := I;
                  Over := J;
               end if;
            end loop;
         end loop;
         declare
            Middle : constant Float := (M.Points (Over).Y + U.Points (Cross).Y) / 2.0;
         begin
            Add_Crest (M, True, Over, Middle + CLEARANCE / 2.0 - M.Points (Over).Y, 90.0);
            Add_Crest (U, False, Cross, Middle - CLEARANCE / 2.0 - U.Points (Cross).Y, 60.0);
         end;
         Self.Deck_From := Over;
         Self.Deck_To := Over;
         --  The deck spans the underpass's road and 8 m either side, and no further: near its ends the underpass
         --  runs alongside the main road.
         while Over - Self.Deck_From < 16 and then To_Under (Self.Deck_From - 1) < Width (Underpass) / 2.0 + 8.0 loop
            Self.Deck_From := Self.Deck_From - 1;
         end loop;
         while Self.Deck_To - Over < 16 and then To_Under (Self.Deck_To + 1) < Width (Underpass) / 2.0 + 8.0 loop
            Self.Deck_To := Self.Deck_To + 1;
         end loop;
         Self.Under_Bridge := U.Points (Cross);
      end;
   end Lay_Roads;

   ---------------------------------------------------------------------------------------------------------------
   --  Terrain

   function Grid_X (I : Natural) return Float is (Float (I) * CELL - HALF);

   --  Cut the roads into the hills: flat to the road's height under it, blending back to the hills over 15 m.
   procedure Carve (Self : in out World) is
      function Shoulder (Path : Path_Kind) return Float is (if Path = Underpass then 4.0 else 0.0);
      --  The line a car flies to the underpass's start on: from its start back 40 m toward the crest.
      U     : Path_Samples renames Self.Roads (Underpass);
      Start : constant Vec3 := U.Points (0);
      Back  : constant Vec3 := Start + 40.0 / Flat_Distance (Start, U.Points (2)) * (Start - U.Points (2));
   begin
      for I in 0 .. GRID loop
         for J in 0 .. GRID loop
            declare
               X         : constant Float := Grid_X (I);
               Z         : constant Float := Grid_X (J);
               Best_Edge : Float := 1_000.0;
               Cut_Edge  : Float := 1_000.0;
               Road_Y    : Float := 0.0;
               Best_Path : Path_Kind := Main;
               Main_Edge : Float := 1_000.0;
               Main_Y    : Float := 0.0;
               Mouth     : Float := 1_000.0;
               Mouth_Y   : Float := 0.0;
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
                                    Best_Path := Path;
                                 end if;
                                 if Path = Main and then Edge < Main_Edge then
                                    Main_Edge := Edge;
                                    Main_Y := Lerp (A.Y, B.Y, T);
                                 elsif Path = Underpass and then K < 2 * GULLY_REACH and then Edge < Mouth then
                                    Mouth := Edge;
                                    Mouth_Y := Lerp (A.Y, B.Y, T);
                                 end if;
                                 --  The bridge's deck stands over the ground: it shapes none of it. The underpass
                                 --  runs in a cutting below the main road's ramps: it gets a flat shoulder 4 m wide
                                 --  before the bank climbs to them.
                                 if Edge - Shoulder (Path) < Cut_Edge
                                   and then (Path /= Main or else K not in Self.Deck_From .. Self.Deck_To - 1)
                                 then
                                    Cut_Edge := Edge - Shoulder (Path);
                                    Road_Y := Lerp (A.Y, B.Y, T);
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
                 (if Cut_Edge > 500.0 then Natural_Height (X, Z)
                  else Lerp (Road_Y, Natural_Height (X, Z), Smoothstep (1.0, 16.0, Cut_Edge)));
               --  Between the main road and the underpass's start the ground comes up to the lower road, so a car
               --  that overshoots the main road's bend lands on it; then the gully, beside and behind the start: a
               --  car that drives across instead of jumping drops into it.
               --  Beside the flight line, as well, a car must jump to reach the start.
               declare
                  DX : constant Float := Start.X - Back.X;
                  DZ : constant Float := Start.Z - Back.Z;
                  T  : constant Float :=
                    Clamp (((X - Back.X) * DX + (Z - Back.Z) * DZ) / (DX * DX + DZ * DZ), 0.0, 1.0);
                  To : constant Float :=
                    Sqrt ((Back.X + T * DX - X) ** 2 + (Back.Z + T * DZ - Z) ** 2) - Width (Underpass) / 2.0;
               begin
                  if To < Mouth then
                     Mouth := To;
                     Mouth_Y := Start.Y;
                  end if;
               end;
               if Main_Edge < 30.0 and then Mouth < 30.0 then
                  Self.Heights (I, J) := Float'Max (Self.Heights (I, J), Float'Min (Main_Y, Mouth_Y) - 0.5);
               end if;
               Self.Heights (I, J) := Self.Heights (I, J)
                 - GULLY_DEPTH * Smoothstep (0.5, 3.0, Best_Edge) * (1.0 - Smoothstep (6.0, 10.0, Mouth))
                   * (1.0 - Smoothstep (14.0, 20.0, Main_Edge));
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

   --  Whether (X, Z) is on the road over the bridge's deck or its approaches, and the road's height there. The
   --  approaches are DECK_APPROACH samples at each end: the ground there, smoothed over the grid, bulges and sags at
   --  the road's edges beside the underpass's cutting, so cars drive on the road's own surface instead.
   function On_Deck (Self : World; X, Z : Float; Deck_Y : out Float) return Boolean is
      R      : Path_Samples renames Self.Roads (Main);
      First  : constant Natural := Self.Deck_From - DECK_APPROACH;
      Last   : constant Natural := Self.Deck_To + DECK_APPROACH - 1;
      Reach  : constant Float := Float (Last - First + 1) * R.Spacing;
      Best   : Float := Width (Main) / 2.0 + DECK_REACH;
      Found  : Boolean := False;
   begin
      Deck_Y := 0.0;
      if abs (X - Self.Under_Bridge.X) > Reach or else abs (Z - Self.Under_Bridge.Z) > Reach then
         return False;
      end if;
      --  The nearest segment's height. Between segments T is held to their ends: round the outside of a bend there
      --  is a wedge past the end of one and before the start of the next.
      for K in First .. Last loop
         declare
            A    : constant Vec3 := R.Points (K);
            B    : constant Vec3 := R.Points (K + 1);
            DX   : constant Float := B.X - A.X;
            DZ   : constant Float := B.Z - A.Z;
            Free : constant Float := ((X - A.X) * DX + (Z - A.Z) * DZ) / Float'Max (1.0E-6, DX * DX + DZ * DZ);
            T    : constant Float := Clamp (Free, 0.0, 1.0);
            Away : constant Float := Sqrt ((A.X + T * DX - X) ** 2 + (A.Z + T * DZ - Z) ** 2);
         begin
            if Away < Best then
               Best := Away;
               Deck_Y := Lerp (A.Y, B.Y, T);
               --  Not before the first segment or past the last.
               Found := (K > First or else Free >= 0.0) and then (K < Last or else Free <= 1.0);
            end if;
         end;
      end loop;
      return Found;
   end On_Deck;

   function Ground (Self : World; X, Z, Y : Float) return Float is
      Deck_Y : Float;
      Result : Float :=
        (if On_Deck (Self, X, Z, Deck_Y) and then Y > Deck_Y - 2.5 then Deck_Y else Height (Self, X, Z));
   begin
      --  A roof under a car on it or coming down onto it.
      for K in 0 .. Self.Buildings - 1 loop
         declare
            P                  : Prop renames Self.Props (Self.Building_At (K));
            LX, LZ, X0, X1, Z0, Z1 : Float;
         begin
            if abs (P.Position.X - X) < P.Radius and then abs (P.Position.Z - Z) < P.Radius then
               To_Local (P, X, Z, LX, LZ);
               Footprint (P, X0, X1, Z0, Z1);
               if LX in X0 .. X1 and then LZ in Z0 .. Z1 and then Y > Roof (P, LX, LZ) - 2.5 then
                  Result := Float'Max (Result, Roof (P, LX, LZ));
               end if;
            end if;
         end;
      end loop;
      return Result;
   end Ground;

   function Ground_Normal (Self : World; X, Z, Y : Float) return Vec3 is
      E : constant := 0.5;
   begin
      return Unit ((Ground (Self, X - E, Z, Y) - Ground (Self, X + E, Z, Y), 2.0 * E,
                    Ground (Self, X, Z - E, Y) - Ground (Self, X, Z + E, Y)));
   end Ground_Normal;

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

      function Near (I, J : Natural) return Boolean is (abs (I - J) <= 12 or else abs (I - J) >= M.Count - 12);

      --  A stretch a detour skips, with 4 samples' room either side, or near a crossing, where a gate on the one
      --  road would stand across the other.
      function Skipped (I : Natural) return Boolean is
        ((for some P in Detour => I + 4 >= Self.Branch_From (P) and then I <= Self.Branch_To (P) + 4)
         or else Near (I, Self.Jump_Under) or else Near (I, Self.Jump_Lip) or else Near (I, Self.Jump_Landing));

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

   procedure Add (Self : in out World; Item : Prop) is
   begin
      if Self.Prop_Count < MAX_PROPS then
         Self.Props (Self.Prop_Count) := Item;
         if Is_Building (Item) then
            Self.Building_At (Self.Buildings) := Self.Prop_Count;
            Self.Buildings := Self.Buildings + 1;
         end if;
         Self.Prop_Count := Self.Prop_Count + 1;
      end if;
   end Add;

   function Shape_Of (Item : Prop) return Shape is
     (if Item.Kind = House then HOUSES (Item.Variant) else SHOPS (Item.Variant));

   procedure To_Local (Item : Prop; X, Z : Float; Along_X, Along_Z : out Float) is
      DX : constant Float := X - Item.Position.X;
      DZ : constant Float := Z - Item.Position.Z;
   begin
      Along_X := DX * Cos (Item.Yaw) - DZ * Sin (Item.Yaw);
      Along_Z := DX * Sin (Item.Yaw) + DZ * Cos (Item.Yaw);
   end To_Local;

   procedure Footprint (Item : Prop; X0, X1, Z0, Z1 : out Float) is
      S      : constant Shape := Shape_Of (Item);
      Cell_X : constant Float := 2.0 * S.Half_X / Float (ROOF_CELLS);
      Cell_Z : constant Float := 2.0 * S.Half_Z / Float (ROOF_CELLS);
   begin
      X0 := Item.Scale * (Float (S.I_From) * Cell_X - S.Half_X);
      X1 := Item.Scale * (Float (S.I_To + 1) * Cell_X - S.Half_X);
      Z0 := Item.Scale * (Float (S.J_From) * Cell_Z - S.Half_Z);
      Z1 := Item.Scale * (Float (S.J_To + 1) * Cell_Z - S.Half_Z);
   end Footprint;

   --  Between the cells' centres, and level with the outermost cells of the box to its walls.
   function Roof (Item : Prop; Along_X, Along_Z : Float) return Float is
      S  : constant Shape := Shape_Of (Item);
      FI : constant Float :=
        Clamp ((Along_X / Item.Scale + S.Half_X) / (2.0 * S.Half_X) * Float (ROOF_CELLS) - 0.5,
               Float (S.I_From), Float (S.I_To));
      FJ : constant Float :=
        Clamp ((Along_Z / Item.Scale + S.Half_Z) / (2.0 * S.Half_Z) * Float (ROOF_CELLS) - 0.5,
               Float (S.J_From), Float (S.J_To));
      I0 : constant Building_Shapes.Cell := Building_Shapes.Cell (Float'Floor (FI));
      J0 : constant Building_Shapes.Cell := Building_Shapes.Cell (Float'Floor (FJ));
      I1 : constant Building_Shapes.Cell := Building_Shapes.Cell'Min (I0 + 1, S.I_To);
      J1 : constant Building_Shapes.Cell := Building_Shapes.Cell'Min (J0 + 1, S.J_To);
      TI : constant Float := FI - Float (I0);
      TJ : constant Float := FJ - Float (J0);
   begin
      return Item.Position.Y + Item.Scale * Lerp (Lerp (S.Roof (I0, J0), S.Roof (I1, J0), TI),
                                                  Lerp (S.Roof (I0, J1), S.Roof (I1, J1), TI), TJ);
   end Roof;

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
      Scale   : Float)
   is
      M : Path_Samples renames Self.Roads (Main);
      I : Natural := From;
   begin
      while I <= To loop
         for Side of Sides loop
            declare
               T       : constant Vec3 := Tangent (Self, Main, I);
               Variant : constant Natural := Natural (Float'Floor (Next (G) * 5.99));
               S       : constant Shape := (if Kind = House then HOUSES (Variant) else SHOPS (Variant));
               --  Its front wall Setback to 2 m more from the road's edge.
               Off     : constant Float := Width (Main) / 2.0 + Setback + Scale * S.Half_Z + Between (G, 0.0, 2.0);
               X       : constant Float := M.Points (I).X + Side * T.Z * Off;
               Z       : constant Float := M.Points (I).Z - Side * T.X * Off;
               Base    : constant Float := Footing (Self, X, Z, Scale * S.Half_Z * 0.7);
               Highest : Float := 0.0;
            begin
               if Room (Self, X, Z, Scale * S.Half_Z, 1.0) then
                  for H of S.Roof loop
                     Highest := Float'Max (Highest, H);
                  end loop;
                  Add (Self, (Kind     => Kind,
                              Variant  => Variant,
                              Position => (X, Base, Z),
                              Yaw      => Arctan (M.Points (I).X - X, M.Points (I).Z - Z),
                              Scale    => Scale,
                              Radius   => Scale * Sqrt (S.Half_X ** 2 + S.Half_Z ** 2),
                              Top      => Base + Scale * Highest));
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

   --  Stand an Item Off metres left of sample I of Path, its centre High over the road or the ground beside it.
   procedure Stand (Self : in out World; Kind : Loose_Kind; Path : Path_Kind; I : Natural; Off, High : Float) is
      P : constant Vec3 := Self.Roads (Path).Points (I);
      T : constant Vec3 := Tangent (Self, Path, I);
      X : constant Float := P.X + Off * T.Z;
      Z : constant Float := P.Z - Off * T.X;
   begin
      if Self.Loose_Total < MAX_LOOSE then
         Self.Loose_Items (Self.Loose_Total) :=
           (Kind, (X, Ground (Self, X, Z, P.Y + 1.0) + High, Z), Arctan (T.X, T.Z));
         Self.Loose_Total := Self.Loose_Total + 1;
      end if;
   end Stand;

   --  Cones across a detour, side to side, at sample I.
   procedure Cone_Line (Self : in out World; Path : Detour; I : Natural) is
      GAPS : constant := 5;
      Half : constant Float := Width (Path) / 2.0 - 0.8;
   begin
      for K in 0 .. GAPS loop
         Stand (Self, Cone, Path, I, Half * (2.0 * Float (K) / Float (GAPS) - 1.0), LOOSE_CENTRE (Cone));
      end loop;
   end Cone_Line;

   --  Whether sample I of a detour lies wholly off the main road.
   function Clear_Of_Main (Self : World; Path : Detour; I : Natural) return Boolean is
      M : Path_Samples renames Self.Roads (Main);
   begin
      return (for all J in 0 .. M.Count - 1 =>
                Flat_Distance (M.Points (J), Self.Roads (Path).Points (I)) > (Width (Main) + Width (Path)) / 2.0 + 1.0);
   end Clear_Of_Main;

   --  Stacks of three tyres round the outside of the main road's bend at P.
   procedure Tyre_Wall (Self : in out World; P : Point_2D) is
      M     : Path_Samples renames Self.Roads (Main);
      I     : constant Natural := Nearest_To (M, P);
      --  Up if it turns left (the way Stand's Off grows).
      Turn  : constant Float := Cross (Tangent (Self, Main, I - 4), Tangent (Self, Main, I + 4)).Y;
      Off   : constant Float := (if Turn > 0.0 then -1.0 else 1.0) * (Width (Main) / 2.0 + 1.3);
   begin
      for K in -4 .. 4 loop
         for Level in 0 .. 2 loop
            Stand (Self, Tyre, Main, I + 2 * K, Off, 0.35 + 0.7 * Float (Level));
         end loop;
      end loop;
   end Tyre_Wall;

   procedure Set_Out_Loose (Self : in out World) is
      U     : Path_Samples renames Self.Roads (Underpass);
      Mouth : Natural := 0;
      Tail  : Natural := U.Count - 1;
      Wall  : Natural := 0;
      SIZE  : constant := 1.29;
   begin
      while not Clear_Of_Main (Self, Shortcut, Mouth) loop
         Mouth := Mouth + 1;
      end loop;
      Cone_Line (Self, Shortcut, Mouth);
      while not Clear_Of_Main (Self, Underpass, Tail) loop
         Tail := Tail - 1;
      end loop;
      Cone_Line (Self, Underpass, Tail);
      for K in 0 .. (Self.Deck_To - Self.Deck_From) / 2 loop
         for Side of Sides loop
            Stand (Self, Cone, Main, Self.Deck_From + 2 * K, Side * (Width (Main) / 2.0 - 0.1), LOOSE_CENTRE (Cone));
         end loop;
      end loop;
      for I in 0 .. U.Count - 1 loop
         if Flat_Distance (U.Points (I), Self.Under_Bridge) < Flat_Distance (U.Points (Wall), Self.Under_Bridge) then
            Wall := I;
         end if;
      end loop;
      for Level in 0 .. 2 loop
         for K in 0 .. 5 - Level loop
            Stand (Self, Box, Underpass, Wall, (SIZE + 0.05) * (Float (K) - Float (5 - Level) / 2.0),
                   SIZE * (0.5 + Float (Level)));
         end loop;
      end loop;
      Tyre_Wall (Self, Main_Controls (10 + 1));
      Tyre_Wall (Self, Main_Controls (CHICANE_TO));
      Tyre_Wall (Self, Main_Controls (CHICANE_TO + 2));
   end Set_Out_Loose;

   procedure Dress (Self : in out World) is
      G : Generator;
      M : Path_Samples renames Self.Roads (Main);
   begin
      --  Rocks along the foot of the jump's landing face: a car that falls short of the landing stops against them
      --  and drives the loop again.
      declare
         T     : constant Vec3 := Tangent (Self, Main, Self.Jump_Landing);
         Foot  : constant Vec3 := M.Points (Index (M, True, Self.Jump_Landing - 1));
         Floor : constant Float := M.Points (Self.Jump_Under).Y;
      begin
         for Off of Side_List'[-6.0, -3.0, 0.0, 3.0, 6.0] loop
            declare
               X : constant Float := Foot.X + Off * T.Z;
               Z : constant Float := Foot.Z - Off * T.X;
            begin
               Add (Self, (Track_World.Rock, 0, (X, Floor - 0.3, Z), Off, 4.0, 1.4, Floor + JUMP_LAND - 0.4));
            end;
         end loop;
      end;
      declare
         Mill  : constant Vec3 := Hilltop (Self, (1.0E6, 0.0, 0.0), 0.0);
         Tower : constant Vec3 := Hilltop (Self, Mill, 150.0);
      begin
         Add (Self, (Windmill, 0, (Mill.X, Footing (Self, Mill.X, Mill.Z, 4.0), Mill.Z), 0.6, 14.0, 5.0, 1.0E4));
         Add (Self, (Water_Tower, 0, (Tower.X, Footing (Self, Tower.X, Tower.Z, 4.0), Tower.Z), 2.0, 12.0, 5.0,
                     1.0E4));
      end;
      --  The houses start 40 m into the bend after the underpass's crest, clear of cars that overshoot it.
      Line_Street (Self, G, Nearest_To (M, Main_Controls (SUBURB_FROM)) + 16, Nearest_To (M, Main_Controls (SUBURB_TO)),
                   11, House, 4.0, 11.0);
      Line_Street (Self, G, Nearest_To (M, Main_Controls (DOWNTOWN_FROM)), Nearest_To (M, Main_Controls (DOWNTOWN_TO)),
                   7, Shop, 3.0, 12.0);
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
      Set_Out_Loose (Result.all);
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
   function Jump_Lip (Self : World) return Natural is (Self.Jump_Lip);
   function Jump_Landing (Self : World) return Natural is (Self.Jump_Landing);
   function Jump_Under (Self : World) return Natural is (Self.Jump_Under);
   function Deck_From (Self : World) return Natural is (Self.Deck_From);
   function Deck_To (Self : World) return Natural is (Self.Deck_To);
   function Under_Bridge (Self : World) return Vec3 is (Self.Under_Bridge);
   function Gate (Self : World; Number : Natural) return Natural is (Self.Gates (Number));
   function Props (Self : World) return Natural is (Self.Prop_Count);
   function Get_Prop (Self : World; Number : Natural) return Prop is (Self.Props (Number));
   function Loose_Count (Self : World) return Natural is (Self.Loose_Total);
   function Get_Loose (Self : World; Number : Natural) return Loose is (Self.Loose_Items (Number));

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
     (Self.Roads (Main).Count + Self.Roads (Shortcut).Count - 1 + Self.Roads (Underpass).Count - 1);
   --  Each segment of the road is three quads (two edges and the middle); each of the deck's, five more (its
   --  underside, and each side's face and kerb).
   DECK_PANELS : constant := 5;
   function Road_Vertices (Self : World) return Natural is
     (Segments (Self) * 12 + (Self.Deck_To - Self.Deck_From) * DECK_PANELS * 4);
   function Road_Indices (Self : World) return Natural is
     (Segments (Self) * 18 + (Self.Deck_To - Self.Deck_From) * DECK_PANELS * 6);

   procedure Fill_Road
     (Self     : World;
      Vertices : out Vec3_Array;
      Normals  : out Vec3_Array;
      Colors   : out Color_Array;
      Indices  : out Index_Array)
   is
      use type Interfaces.Integer_32;
      --  Over the ground; the main road the higher, so where a detour peels off it the main road is on top.
      function Lift (Path : Path_Kind) return Float is (if Path = Main then 0.15 else 0.05);
      STRIPE   : constant := 0.5;
      White    : constant Color := (0.92, 0.92, 0.88, 1.0);
      Asphalt  : constant Color := (0.20, 0.20, 0.22, 1.0);
      Dirt     : constant Color := (0.48, 0.36, 0.24, 1.0);
      Concrete : constant Color := (0.62, 0.60, 0.56, 1.0);
      DEPTH    : constant := 1.2;  --  The deck's thickness,
      KERB     : constant := 0.4;  --  and its kerbs' height.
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
               Corners (End_Index * 2) := P + Left * S + (0.0, Lift (Path), 0.0);
               Corners (End_Index * 2 + 1) := P + Right * S + (0.0, Lift (Path), 0.0);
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

      --  A flat panel facing Outward: corners 0 and 1 at one end, 2 and 3 at the other.
      procedure Panel (C0, C1, C2, C3 : Vec3; Outward : Vec3; Shade : Color) is
         Base : constant Interfaces.Integer_32 := Interfaces.Integer_32 (V);
      begin
         for C of Vec3_Array'[C0, C1, C2, C3] loop
            Vertices (Vertices'First + V) := C;
            Normals (Normals'First + V) := Outward;
            Colors (Colors'First + V) := Shade;
            V := V + 1;
         end loop;
         declare
            N : constant Vec3 := Cross (C1 - C0, C2 - C0);
         begin
            if N.X * Outward.X + N.Y * Outward.Y + N.Z * Outward.Z < 0.0 then
               Indices (Indices'First + K .. Indices'First + K + 5) :=
                 [Base, Base + 1, Base + 2, Base + 1, Base + 3, Base + 2];
            else
               Indices (Indices'First + K .. Indices'First + K + 5) :=
                 [Base, Base + 2, Base + 1, Base + 1, Base + 2, Base + 3];
            end if;
         end;
         K := K + 6;
      end Panel;

      --  The side (-1 left, 1 right of the quads' offsets, 0 neither) on which a detour peels off or joins main-road
      --  sample I: there the main road's edge line is left out, so the detour opens off it.
      function Opening (I : Natural) return Float is
         M : Path_Samples renames Self.Roads (Main);
      begin
         for P in Detour loop
            declare
               D    : Path_Samples renames Self.Roads (P);
               From : constant Natural := Self.Branch_From (P);
               To   : constant Natural := Self.Branch_To (P);
               J    : constant Integer :=
                 (if I in From .. From + 20 then I - From
                  elsif I + 20 >= To and then I <= To then D.Count - 1 - (To - I)
                  else -1);
            begin
               if J >= 0 and then Flat_Distance (D.Points (J), M.Points (I)) < Width (Main) then
                  declare
                     T    : constant Vec3 := Tangent (Self, Main, I);
                     Away : constant Vec3 := D.Points (J) - M.Points (I);
                  begin
                     return (if Away.X * T.Z - Away.Z * T.X >= 0.0 then 1.0 else -1.0);
                  end;
               end if;
            end;
         end loop;
         return 0.0;
      end Opening;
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
                  --  Across the jump's gap the later stretch is air, and a detour where it lies wholly on the main
                  --  road is under it: their quads shrink to nothing.
                  Gap   : constant Boolean :=
                    (if Path = Main then I in Self.Jump_Lip .. Self.Jump_Landing - 1
                     else (for all J of Index_List'[I, B] =>
                             Flat_Distance (R.Points (J), Self.Roads (Main).Points
                               (Nearest (Self, Main, R.Points (J).X, R.Points (J).Z, 0, 0))) + W
                             < Width (Main) / 2.0));
                  Room  : constant Float := (if Gap then 0.0 else W);
                  Edge  : constant Color := (if Path = Shortcut then Dirt else White);
                  Floor : constant Color :=
                    (if Path = Shortcut then Dirt elsif Path = Main and then I = 0 then White else Asphalt);
                  Open  : constant Float := (if Path = Main then Opening (I) else 0.0);
               begin
                  Quad (Path, I, B, -Room, -Room + (if Gap then 0.0 else STRIPE),
                        (if Open < 0.0 then Floor else Edge));
                  Quad (Path, I, B, -Room + (if Gap then 0.0 else STRIPE), Room - (if Gap then 0.0 else STRIPE), Floor);
                  Quad (Path, I, B, Room - (if Gap then 0.0 else STRIPE), Room, (if Open > 0.0 then Floor else Edge));
               end;
            end loop;
         end;
      end loop;
      for I in Self.Deck_From .. Self.Deck_To - 1 loop
         declare
            R    : Path_Samples renames Self.Roads (Main);
            W    : constant Float := Width (Main) / 2.0 + DECK_REACH;

            --  The corner at sample J, Off metres to the side and Up metres above the road.
            function At_Side (J : Natural; Off, Up : Float) return Vec3 is
               T : constant Vec3 := Tangent (Self, Main, J);
               S : constant Vec3 := Unit ((T.Z, 0.0, -T.X));
            begin
               return R.Points (J) + Off * S + (0.0, Up, 0.0);
            end At_Side;

            T    : constant Vec3 := Tangent (Self, Main, I);
            Side : constant Vec3 := Unit ((T.Z, 0.0, -T.X));
         begin
            Panel (At_Side (I, -W, -DEPTH), At_Side (I, W, -DEPTH), At_Side (I + 1, -W, -DEPTH),
                   At_Side (I + 1, W, -DEPTH), (0.0, -1.0, 0.0), Concrete);
            for Sign of Sides loop
               Panel (At_Side (I, Sign * W, KERB), At_Side (I, Sign * W, -DEPTH), At_Side (I + 1, Sign * W, KERB),
                      At_Side (I + 1, Sign * W, -DEPTH), Sign * Side, Concrete);
               Panel (At_Side (I, Sign * W, KERB), At_Side (I, Sign * Width (Main) / 2.0, 0.0),
                      At_Side (I + 1, Sign * W, KERB), At_Side (I + 1, Sign * Width (Main) / 2.0, 0.0),
                      (0.0, 1.0, 0.0) - Sign * Side, Concrete);
            end loop;
         end;
      end loop;
   end Fill_Road;

end Track_World;
