with Ada.Numerics.Elementary_Functions;
with Ada.Numerics.Float_Random;
with Godot.Runtime;
with Godot.Thin;

package body Godot.Engine_Math is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   ---------------
   -- Arguments --
   ---------------

   --  Values in the ranges the engine's math is meant for: no zero divisors, unit axes and normals, unit quaternions.

   Dice : Ada.Numerics.Float_Random.Generator;

   function Uniform (Low, High : Float) return Float is
     (Low + (High - Low) * Ada.Numerics.Float_Random.Random (Dice));

   --  Round numbers now and then, so that components tie.
   TIES : constant array (0 .. 3) of Float := [0.5, 1.0, -1.0, 2.0];

   function Next return Float is
     (if Uniform (0.0, 1.0) < 0.1 then TIES (Integer (Float'Floor (Uniform (0.0, 3.99)))) else Uniform (-3.0, 3.0));
   function Next return Long_Float is (Long_Float (Float'(Next)));
   function Next return Boolean is (Uniform (0.0, 1.0) < 0.5);

   --  A small integer that is not zero.
   function Next return Integer is
      Magnitude : constant Integer := 1 + Integer (Float'Floor (Uniform (0.0, 19.99)));
   begin
      return (if Uniform (0.0, 1.0) < 0.5 then -Magnitude else Magnitude);
   end Next;

   function Next return Long_Long_Integer is (Long_Long_Integer (Integer'(Next)));
   function Next_Order return Long_Long_Integer is (Long_Long_Integer (Float'Floor (Uniform (0.0, 5.99))));

   --  Values of a type that now and then repeat the last one: equal arguments, as in V <= V or a slerp from a
   --  rotation to itself, take paths random ones never do.
   generic
      type Value is private;
      with function Fresh return Value;
   package Repeating is
      function Next return Value;
   end Repeating;

   package body Repeating is
      Last : Value := Fresh;

      function Next return Value is
      begin
         if Uniform (0.0, 1.0) >= 0.15 then
            Last := Fresh;
         end if;
         return Last;
      end Next;
   end Repeating;

   function Fresh_Vector2 return Godot.Vector2 is (Next, Next);
   function Fresh_Vector3 return Godot.Vector3 is (Next, Next, Next);
   function Fresh_Vector4 return Godot.Vector4 is (Next, Next, Next, Next);
   function Fresh_Vector2i return Godot.Vector2i is (Next, Next);
   function Fresh_Vector3i return Godot.Vector3i is (Next, Next, Next);
   function Fresh_Vector4i return Godot.Vector4i is (Next, Next, Next, Next);
   function Fresh_Color return Godot.Color is
     (Uniform (0.0, 1.0), Uniform (0.0, 1.0), Uniform (0.0, 1.0), Uniform (0.0, 1.0));

   --  A unit quaternion, from one not too close to zero.
   function Fresh_Quaternion return Godot.Quaternion is
      Q : Godot.Quaternion;
      L : Float;
   begin
      loop
         Q := (Uniform (-1.0, 1.0), Uniform (-1.0, 1.0), Uniform (-1.0, 1.0), Uniform (-1.0, 1.0));
         L := Ada.Numerics.Elementary_Functions.Sqrt (Q.X * Q.X + Q.Y * Q.Y + Q.Z * Q.Z + Q.W * Q.W);
         exit when L > 0.1;
      end loop;
      return (Q.X / L, Q.Y / L, Q.Z / L, Q.W / L);
   end Fresh_Quaternion;

   --  Any matrix.
   function Fresh_Basis return Godot.Basis is (Fresh_Vector3, Fresh_Vector3, Fresh_Vector3);

   package Vector2s is new Repeating (Godot.Vector2, Fresh_Vector2);
   package Vector3s is new Repeating (Godot.Vector3, Fresh_Vector3);
   package Vector4s is new Repeating (Godot.Vector4, Fresh_Vector4);
   package Vector2is is new Repeating (Godot.Vector2i, Fresh_Vector2i);
   package Vector3is is new Repeating (Godot.Vector3i, Fresh_Vector3i);
   package Vector4is is new Repeating (Godot.Vector4i, Fresh_Vector4i);
   package Colors is new Repeating (Godot.Color, Fresh_Color);
   package Quaternions is new Repeating (Godot.Quaternion, Fresh_Quaternion);
   package Bases is new Repeating (Godot.Basis, Fresh_Basis);

   function Next return Godot.Vector2 renames Vector2s.Next;
   function Next return Godot.Vector3 renames Vector3s.Next;
   function Next return Godot.Vector4 renames Vector4s.Next;
   function Next return Godot.Vector2i renames Vector2is.Next;
   function Next return Godot.Vector3i renames Vector3is.Next;
   function Next return Godot.Vector4i renames Vector4is.Next;
   function Next return Godot.Color renames Colors.Next;
   function Next return Godot.Quaternion renames Quaternions.Next;
   function Next return Godot.Basis renames Bases.Next;

   --  A unit vector, from one not too close to zero.
   function Next_Unit return Godot.Vector2 is
      V : Godot.Vector2;
      L : Float;
   begin
      loop
         V := Fresh_Vector2;
         L := Ada.Numerics.Elementary_Functions.Sqrt (V.X * V.X + V.Y * V.Y);
         exit when L > 0.1;
      end loop;
      return (V.X / L, V.Y / L);
   end Next_Unit;

   function Next_Unit return Godot.Vector3 is
      V : Godot.Vector3;
      L : Float;
   begin
      loop
         V := Fresh_Vector3;
         L := Ada.Numerics.Elementary_Functions.Sqrt (V.X * V.X + V.Y * V.Y + V.Z * V.Z);
         exit when L > 0.1;
      end loop;
      return (V.X / L, V.Y / L, V.Z / L);
   end Next_Unit;

   --  The rotation of a unit quaternion.
   function Next_Rotation return Godot.Basis is
      Q : constant Godot.Quaternion := Next;
   begin
      return ((1.0 - 2.0 * (Q.Y * Q.Y + Q.Z * Q.Z), 2.0 * (Q.X * Q.Y - Q.W * Q.Z), 2.0 * (Q.X * Q.Z + Q.W * Q.Y)),
              (2.0 * (Q.X * Q.Y + Q.W * Q.Z), 1.0 - 2.0 * (Q.X * Q.X + Q.Z * Q.Z), 2.0 * (Q.Y * Q.Z - Q.W * Q.X)),
              (2.0 * (Q.X * Q.Z - Q.W * Q.Y), 2.0 * (Q.Y * Q.Z + Q.W * Q.X), 1.0 - 2.0 * (Q.X * Q.X + Q.Y * Q.Y)));
   end Next_Rotation;

   --  A rotation scaled along each axis, by 0.5 to 2.
   function Next_Scaled return Godot.Basis is
      R : constant Godot.Basis := Next_Rotation;
      S : constant Godot.Vector3 := (Uniform (0.5, 2.0), Uniform (0.5, 2.0), Uniform (0.5, 2.0));
   begin
      return ((R.Row_X.X * S.X, R.Row_X.Y * S.Y, R.Row_X.Z * S.Z), (R.Row_Y.X * S.X, R.Row_Y.Y * S.Y, R.Row_Y.Z * S.Z),
              (R.Row_Z.X * S.X, R.Row_Z.Y * S.Y, R.Row_Z.Z * S.Z));
   end Next_Scaled;

   function Next_Scaled return Godot.Transform3D is (Next_Scaled, Next);

   function Next return Godot.Transform2D is (Fresh_Vector2, Fresh_Vector2, Fresh_Vector2);
   function Next return Godot.Transform3D is (Fresh_Basis, Fresh_Vector3);
   function Next return Godot.Plane is (Next_Unit, Next);

   -------------
   -- Results --
   -------------

   --  Equal to float precision, or both not a number.
   function Close (A, B : Float) return Boolean is
     (A = B or else (A /= A and then B /= B)
      or else abs (A - B) <= 1.0E-4 * Float'Max (1.0, Float'Max (abs A, abs B)));

   function Close (A, B : Long_Float) return Boolean is (Close (Float (A), Float (B)));
   function Close (A, B : Long_Long_Integer) return Boolean is (A = B);
   function Close (A, B : Boolean) return Boolean is (A = B);
   function Close (A, B : Godot.Vector2) return Boolean is (Close (A.X, B.X) and then Close (A.Y, B.Y));
   function Close (A, B : Godot.Vector3) return Boolean is
     (Close (A.X, B.X) and then Close (A.Y, B.Y) and then Close (A.Z, B.Z));
   function Close (A, B : Godot.Vector4) return Boolean is
     (Close (A.X, B.X) and then Close (A.Y, B.Y) and then Close (A.Z, B.Z) and then Close (A.W, B.W));
   function Close (A, B : Godot.Vector2i) return Boolean is (A = B);
   function Close (A, B : Godot.Vector3i) return Boolean is (A = B);
   function Close (A, B : Godot.Vector4i) return Boolean is (A = B);
   function Close (A, B : Godot.Color) return Boolean is
     (Close (A.R, B.R) and then Close (A.G, B.G) and then Close (A.B, B.B) and then Close (A.A, B.A));
   function Close (A, B : Godot.Quaternion) return Boolean is
     (Close (A.X, B.X) and then Close (A.Y, B.Y) and then Close (A.Z, B.Z) and then Close (A.W, B.W));
   function Close (A, B : Godot.Basis) return Boolean is
     (Close (A.Row_X, B.Row_X) and then Close (A.Row_Y, B.Row_Y) and then Close (A.Row_Z, B.Row_Z));
   function Close (A, B : Godot.Transform2D) return Boolean is
     (Close (A.X, B.X) and then Close (A.Y, B.Y) and then Close (A.Origin, B.Origin));
   function Close (A, B : Godot.Transform3D) return Boolean is
     (Close (A.Basis, B.Basis) and then Close (A.Origin, B.Origin));
   function Close (A, B : Godot.Plane) return Boolean is (Close (A.Normal, B.Normal) and then Close (A.D, B.D));

   --  Somewhere for Exercise's results to go, so that every call is made.
   Sunk : Natural := 0;

   procedure Sink (Text : String) is
   begin
      Sunk := (Sunk + Text'Length) mod 1_000_000;
   end Sink;

   -----------
   -- Check --
   -----------

   procedure Check
     (Trials  : Positive;
      Report  : not null access procedure (Text : String);
      Checked : out Natural;
      Failed  : out Natural) is
   begin
      Ada.Numerics.Float_Random.Reset (Dice, 2026);
      Checked := 0;
      Failed := 0;
--  @@check@@
   end Check;

   --------------
   -- Exercise --
   --------------

   procedure Exercise (Trials : Positive; Calls : out Natural) is
   begin
      Ada.Numerics.Float_Random.Reset (Dice, 2026);
      Calls := 0;
--  @@exercise@@
   end Exercise;

   ----------------------------
   -- The engine's versions --
   ----------------------------

--  @@body@@

end Godot.Engine_Math;
