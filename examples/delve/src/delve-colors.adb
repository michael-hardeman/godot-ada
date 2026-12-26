package body Delve.Colors is

   function Clamp (V : Long_Float) return Channel is
     (if V <= 0.0 then 0 elsif V >= 255.0 then 255 else Channel (Long_Float'Floor (V + 0.5)));

   function Scale (C : Color; F : Long_Float) return Color is
     ((Clamp (Long_Float (C.R) * F), Clamp (Long_Float (C.G) * F), Clamp (Long_Float (C.B) * F)));

   function Lerp (C, O : Color; T : Long_Float) return Color is
      function Mix (A, B : Channel) return Channel is
        (Clamp (Long_Float (A) + (Long_Float (B) - Long_Float (A)) * T));
   begin
      return (Mix (C.R, O.R), Mix (C.G, O.G), Mix (C.B, O.B));
   end Lerp;

   function Add (C, O : Color) return Color is
     ((Clamp (Long_Float (C.R) + Long_Float (O.R)), Clamp (Long_Float (C.G) + Long_Float (O.G)),
       Clamp (Long_Float (C.B) + Long_Float (O.B))));

   function Mul (C, O : Color) return Color is
     ((Channel (Natural (C.R) * Natural (O.R) / 255), Channel (Natural (C.G) * Natural (O.G) / 255),
       Channel (Natural (C.B) * Natural (O.B) / 255)));

   function Desaturate (C : Color; T : Long_Float) return Color is
      L : constant Channel := Clamp (0.299 * Long_Float (C.R) + 0.587 * Long_Float (C.G) + 0.114 * Long_Float (C.B));
   begin
      return Lerp (C, (L, L, L), T);
   end Desaturate;

end Delve.Colors;
