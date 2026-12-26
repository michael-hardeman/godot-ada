package body Colony_Economy is

   function Make (Size : Natural; Limits : Counts) return Store is ((NONE, Limits, Size));

   procedure Put (S : in out Store; G : Good; N : Positive := 1) is
   begin
      S.Held (G) := S.Held (G) + N;
   end Put;

   procedure Take (S : in out Store; G : Good; N : Positive := 1) is
   begin
      S.Held (G) := S.Held (G) - N;
   end Take;

   procedure Empty (S : in out Store; Lost : in out Counts) is
   begin
      for G in Good loop
         Lost (G) := Lost (G) + S.Held (G);
      end loop;
      S.Held := NONE;
   end Empty;

   procedure Sell (M : in out Market; G : Good; Income : out Coins) is
   begin
      Income := M.Prices (G);
      M.Prices (G) := Coins'Max (Floor (G), Coins'Round (M.Prices (G) * 0.97));
   end Sell;

   procedure Recover (M : in out Market) is
   begin
      for G in Good loop
         if M.Prices (G) < BASE_PRICES (G) then
            M.Prices (G) := M.Prices (G) + 0.01;
         end if;
      end loop;
   end Recover;

end Colony_Economy;
