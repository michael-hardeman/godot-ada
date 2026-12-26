with Ada.Unchecked_Deallocation;

package body Sand_Simulation is

   use Interfaces;

   --  xorshift32: reference.gd draws the same numbers.
   function Random (Item : in out World) return Unsigned_32 is
      S : Unsigned_32 := Item.Seed;
   begin
      S := S xor Shift_Left (S, 13);
      S := S xor Shift_Right (S, 17);
      S := S xor Shift_Left (S, 5);
      Item.Seed := S;
      return S;
   end Random;

   --  -1 or 1, at random.
   function Side (Item : in out World) return Integer is ((if (Random (Item) and 1) = 1 then 1 else -1));

   function New_World (Width, Height : Positive; Seed : Unsigned_32) return World_Access is
     (new World'(Width => Width, Height => Height, Last => Width * Height - 1,
                Seed  => (if Seed = 0 then 1 else Seed), others => <>));

   procedure Deallocate is new Ada.Unchecked_Deallocation (World, World_Access);

   procedure Free (Item : in out World_Access) is
   begin
      Deallocate (Item);
   end Free;

   function Index (Item : World; X, Y : Integer) return Natural is (Y * Item.Width + X);

   function Inside (Item : World; X, Y : Integer) return Boolean is
     (X in 0 .. Item.Width - 1 and then Y in 0 .. Item.Height - 1);

   --  The material at X, Y; outside the grid is wall.
   function At_Cell (Item : World; X, Y : Integer) return Material is
     (if Inside (Item, X, Y) then Item.Cells (Index (Item, X, Y)) else Wall);

   --  A fixed colour variation per position and material, so painting needs no random numbers.
   function Hash (X, Y : Integer; Kind : Material) return Byte is
      H : Unsigned_32 := Unsigned_32 (X) * 73_856_093 xor Unsigned_32 (Y) * 19_349_663
        xor Unsigned_32 (Material'Pos (Kind)) * 83_492_791;
   begin
      H := H xor Shift_Right (H, 13);
      return Byte (H and 31);
   end Hash;

   procedure Paint (Item : in out World; X, Y, Radius : Integer; Kind : Material) is
      Sprinkle : constant Boolean := Kind in Sand | Water | Oil;
   begin
      for DY in -Radius .. Radius loop
         for DX in -Radius .. Radius loop
            if DX * DX + DY * DY <= Radius * Radius and then Inside (Item, X + DX, Y + DY)
              and then (not Sprinkle or else (X + DX + Y + DY) mod 2 = 0)
            then
               declare
                  C : constant Natural := Index (Item, X + DX, Y + DY);
               begin
                  Item.Cells (C) := Kind;
                  Item.Life (C) := (if Kind = Fire then 60 elsif Kind = Smoke then 30 else 0);
                  Item.Shade (C) := Hash (X + DX, Y + DY, Kind);
               end;
            end if;
         end loop;
      end loop;
   end Paint;

   --  Move the grain at C to N, and what was at N to C.
   procedure Move (Item : in out World; C, N : Natural) is
      Kind  : constant Material := Item.Cells (N);
      Life  : constant Byte := Item.Life (N);
      Shade : constant Byte := Item.Shade (N);
   begin
      Item.Cells (N) := Item.Cells (C);
      Item.Life (N) := Item.Life (C);
      Item.Shade (N) := Item.Shade (C);
      Item.Cells (C) := Kind;
      Item.Life (C) := Life;
      Item.Shade (C) := Shade;
      Item.Stamp (N) := Item.Tick;
   end Move;

   --  Move the grain at X, Y to X + DX, Y + DY if that cell holds one of Into; True if it moved.
   function Try
     (Item : in out World; X, Y, DX, DY : Integer; Into : Material; Also : Material := Empty) return Boolean
   is
      Target : constant Material := At_Cell (Item, X + DX, Y + DY);
   begin
      if Target = Into or else Target = Also then
         Move (Item, Index (Item, X, Y), Index (Item, X + DX, Y + DY));
         return True;
      end if;
      return False;
   end Try;

   procedure Update_Sand (Item : in out World; X, Y : Integer) is
      function Sinks (DX : Integer) return Boolean is
        (At_Cell (Item, X + DX, Y + 1) in Empty | Water | Oil);
   begin
      if Sinks (0) then
         Move (Item, Index (Item, X, Y), Index (Item, X, Y + 1));
         return;
      end if;
      declare
         D : constant Integer := Side (Item);
      begin
         if Sinks (D) then
            Move (Item, Index (Item, X, Y), Index (Item, X + D, Y + 1));
         elsif Sinks (-D) then
            Move (Item, Index (Item, X, Y), Index (Item, X - D, Y + 1));
         end if;
      end;
   end Update_Sand;

   type Offset is record
      DX, DY : Integer;
   end record;
   type Offset_List is array (Positive range <>) of Offset;

   --  How far sideways a liquid or smoke slides in one step.
   REACH : constant := 4;

   --  Move the grain at X, Y into an empty cell diagonally DY rows away, else slide it sideways; a random side first.
   procedure Spread (Item : in out World; X, Y, DY : Integer) is
      D     : constant Integer := Side (Item);
      Count : Natural;
   begin
      if Try (Item, X, Y, D, DY, Empty) or else Try (Item, X, Y, -D, DY, Empty) then
         return;
      end if;
      for S of Offset_List'[(D, 0), (-D, 0)] loop
         Count := 0;
         while Count < REACH and then At_Cell (Item, X + S.DX * (Count + 1), Y) = Empty loop
            Count := Count + 1;
         end loop;
         if Count > 0 then
            Move (Item, Index (Item, X, Y), Index (Item, X + S.DX * Count, Y));
            return;
         end if;
      end loop;
   end Spread;

   --  Water sinks below oil; oil floats on water.
   procedure Update_Liquid (Item : in out World; X, Y : Integer; Kind : Material) is
   begin
      if Try (Item, X, Y, 0, 1, Empty, Also => (if Kind = Water then Oil else Empty)) then
         return;
      end if;
      Spread (Item, X, Y, 1);
   end Update_Liquid;

   NEIGHBOURS : constant array (1 .. 4) of Offset := [(0, -1), (1, 0), (0, 1), (-1, 0)];

   procedure Update_Fire (Item : in out World; X, Y : Integer) is
      C : constant Natural := Index (Item, X, Y);
   begin
      Item.Life (C) := Item.Life (C) - 1;
      for N of NEIGHBOURS loop
         if At_Cell (Item, X + N.DX, Y + N.DY) = Water then
            Item.Cells (C) := Smoke;
            Item.Life (C) := 20;
            return;
         end if;
      end loop;
      for N of NEIGHBOURS loop
         declare
            Kind : constant Material := At_Cell (Item, X + N.DX, Y + N.DY);
         begin
            if Kind in Wood | Oil
              and then Random (Item) mod 100 < (if Kind = Wood then 10 else 40)
            then
               declare
                  Target : constant Natural := Index (Item, X + N.DX, Y + N.DY);
               begin
                  Item.Cells (Target) := Fire;
                  Item.Life (Target) := Byte (30 + Random (Item) mod 20);
                  Item.Stamp (Target) := Item.Tick;
               end;
            end if;
         end;
      end loop;
      if Item.Life (C) = 0 then
         Item.Cells (C) := Smoke;
         Item.Life (C) := Byte (10 + Random (Item) mod 20);
      elsif At_Cell (Item, X, Y - 1) = Empty and then (Random (Item) and 3) = 0 then
         Move (Item, C, Index (Item, X, Y - 1));
      end if;
   end Update_Fire;

   procedure Update_Smoke (Item : in out World; X, Y : Integer) is
      C : constant Natural := Index (Item, X, Y);
   begin
      Item.Life (C) := Item.Life (C) - 1;
      if Item.Life (C) = 0 then
         Item.Cells (C) := Empty;
         return;
      end if;
      if Try (Item, X, Y, 0, -1, Empty) then
         return;
      end if;
      Spread (Item, X, Y, -1);
   end Update_Smoke;

   procedure Step (Item : in out World) is
      Left_To_Right : Boolean;
      X             : Integer;
   begin
      Item.Tick := Item.Tick mod 255 + 1;
      Item.Steps := Item.Steps + 1;
      Left_To_Right := Item.Steps mod 2 = 1;
      for Y in reverse 0 .. Item.Height - 1 loop
         for I in 0 .. Item.Width - 1 loop
            X := (if Left_To_Right then I else Item.Width - 1 - I);
            declare
               C : constant Natural := Index (Item, X, Y);
            begin
               if Item.Stamp (C) /= Item.Tick then
                  case Item.Cells (C) is
                     when Empty | Wall | Wood => null;
                     when Sand                => Update_Sand (Item, X, Y);
                     when Water | Oil         => Update_Liquid (Item, X, Y, Item.Cells (C));
                     when Fire                => Update_Fire (Item, X, Y);
                     when Smoke               => Update_Smoke (Item, X, Y);
                  end case;
               end if;
            end;
         end loop;
      end loop;
   end Step;

   function Count (Item : World; Kind : Material) return Natural is
      Result : Natural := 0;
   begin
      for Cell of Item.Cells loop
         if Cell = Kind then
            Result := Result + 1;
         end if;
      end loop;
      return Result;
   end Count;

   type Colour is record
      R, G, B : Byte;
   end record;

   PALETTE : constant array (Material) of Colour :=
     [Empty => (18, 16, 28), Wall => (110, 110, 120), Wood => (110, 70, 35), Sand => (215, 180, 100),
      Water => (40, 100, 220), Oil => (60, 45, 30), Fire => (255, 140, 20), Smoke => (90, 90, 95)];

   function Clamp (Value : Integer) return Byte is (Byte (Integer'Max (0, Integer'Min (255, Value))));

   procedure Render (Item : World; Pixels : out Byte_Array) is
      P : Natural := Pixels'First;
   begin
      for C in Item.Cells'Range loop
         declare
            Kind  : constant Material := Item.Cells (C);
            Base  : constant Colour := PALETTE (Kind);
            Shade : constant Integer := Integer (Item.Shade (C)) - 16;
            Glow  : constant Integer := Integer (Item.Life (C));
            R, G, B : Integer;
         begin
            case Kind is
               when Empty =>
                  R := Integer (Base.R); G := Integer (Base.G); B := Integer (Base.B);
               when Fire =>
                  R := 255; G := 60 + 3 * Glow; B := Glow;
               when Smoke =>
                  R := Integer (Base.R) + Glow; G := Integer (Base.G) + Glow; B := Integer (Base.B) + Glow;
               when others =>
                  R := Integer (Base.R) + Shade; G := Integer (Base.G) + Shade; B := Integer (Base.B) + Shade;
            end case;
            Pixels (P) := Clamp (R);
            Pixels (P + 1) := Clamp (G);
            Pixels (P + 2) := Clamp (B);
            Pixels (P + 3) := 255;
            P := P + 4;
         end;
      end loop;
   end Render;

end Sand_Simulation;
