package body Delve.Catalog is

   function Image (Roll : Dice) return String is
      function Img (N : Integer) return String is
         S : constant String := Integer'Image (N);
      begin
         return (if N < 0 then S else S (S'First + 1 .. S'Last));
      end Img;
      Base : constant String := Img (Roll.Count) & "d" & Img (Roll.Sides);
   begin
      if Roll.Count = 0 then
         return Img (Roll.Bonus);
      elsif Roll.Bonus > 0 then
         return Base & "+" & Img (Roll.Bonus);
      elsif Roll.Bonus < 0 then
         return Base & Img (Roll.Bonus);
      else
         return Base;
      end if;
   end Image;

end Delve.Catalog;
