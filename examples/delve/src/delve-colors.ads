with Interfaces;

--  24-bit colours and the arithmetic to tint, blend and light them.
package Delve.Colors is

   subtype Channel is Interfaces.Unsigned_8;

   type Color is record
      R, G, B : Channel := 0;
   end record;

   function RGB (R, G, B : Natural) return Color is ((Channel (R), Channel (G), Channel (B)));

   BLACK      : constant Color := (0, 0, 0);
   WHITE      : constant Color := (255, 255, 255);
   GRAY       : constant Color := (128, 128, 128);
   RED        : constant Color := (220, 50, 50);
   GREEN      : constant Color := (50, 200, 50);
   YELLOW     : constant Color := (230, 220, 60);
   ORANGE     : constant Color := (240, 140, 30);
   LIGHT_BLUE : constant Color := (120, 170, 255);

   function Scale (C : Color; F : Long_Float) return Color;
   function Lerp (C, O : Color; T : Long_Float) return Color;
   function Add (C, O : Color) return Color;
   function Mul (C, O : Color) return Color;          --  Each channel as a fraction of 255: how light tints a surface.
   function Desaturate (C : Color; T : Long_Float) return Color;

   --  16#RRGGBB#, for GDScript's Color.hex (shifted) and for packing into arrays.
   function Packed (C : Color) return Integer is
     (Integer (C.R) * 65_536 + Integer (C.G) * 256 + Integer (C.B));

end Delve.Colors;
