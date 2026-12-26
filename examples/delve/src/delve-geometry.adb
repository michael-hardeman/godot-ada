package body Delve.Geometry is

   function Line (A, B : Point) return Point_Vector is
      DX     : constant Integer := abs (B.X - A.X);
      DY     : constant Integer := -abs (B.Y - A.Y);
      SX     : constant Integer := Sign (B.X - A.X);
      SY     : constant Integer := Sign (B.Y - A.Y);
      Err    : Integer := DX + DY;
      E2     : Integer;
      P      : Point := A;
      Result : Point_Vector;
   begin
      while P /= B loop
         E2 := 2 * Err;
         if E2 >= DY then
            Err := Err + DY;
            P.X := P.X + SX;
         end if;
         if E2 <= DX then
            Err := Err + DX;
            P.Y := P.Y + SY;
         end if;
         Result.Append (P);
      end loop;
      return Result;
   end Line;

   function Flood_Fill
     (Width, Height : Positive;
      Start         : Point;
      Open          : not null access function (P : Point) return Boolean) return Point_Vector
   is
      Seen  : Bool_Map (0 .. Width - 1, 0 .. Height - 1) := [others => [others => False]];
      Queue : Point_Vector;
      I     : Positive := 1;
   begin
      if not In_Bounds (Seen, Start) or else not Open (Start) then
         return Queue;
      end if;
      Seen (Start.X, Start.Y) := True;
      Queue.Append (Start);
      while I <= Natural (Queue.Length) loop
         for D of DIRS_4 loop
            declare
               Q : constant Point := Queue.Element (I) + D;
            begin
               if In_Bounds (Seen, Q) and then not Seen (Q.X, Q.Y) and then Open (Q) then
                  Seen (Q.X, Q.Y) := True;
                  Queue.Append (Q);
               end if;
            end;
         end loop;
         I := I + 1;
      end loop;
      return Queue;
   end Flood_Fill;

end Delve.Geometry;
