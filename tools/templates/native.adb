--  Native math: Ada bodies for the operators and methods of Godot's value types (vectors, Color, Quaternion,
--  Basis, Transform2D, Transform3D, Plane). tools/api.py puts each body below in place of the engine call
--  it would otherwise generate, for the subprogram whose profile it matches; a body that matches nothing is an
--  error. These compute what the engine computes, in single precision as Godot's real_t, with the C library
--  functions Godot calls, so they need no engine: code that only does math runs without Godot loaded.
--
--  Ported from Godot Engine's core/math, under its license:
--
--    Copyright (c) 2014-present Godot Engine contributors (see AUTHORS.md).
--    Copyright (c) 2007-2014 Juan Linietsky, Ariel Manzur.
--
--    Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated
--    documentation files (the "Software"), to deal in the Software without restriction, including without
--    limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the
--    Software, and to permit persons to whom the Software is furnished to do so, subject to the following
--    conditions:
--
--    The above copyright notice and this permission notice shall be included in all copies or substantial portions
--    of the Software.
--
--    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED
--    TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
--    THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF
--    CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
--    DEALINGS IN THE SOFTWARE.
--
--  Where Godot checks an argument only in debug builds (an axis or normal must be normalized, a quaternion must be
--  a unit one), these compute what a release build of Godot computes and print nothing.
--
--  Everything before the "natives" marker (this notice too) is copied into the body of package Godot as it
--  is: the helpers.

   package Math is

      CMP_EPSILON  : constant Float := 0.00001;
      UNIT_EPSILON : constant Float := 0.001;
      PI           : constant Float := Float (Ada.Numerics.Pi);

      --  The C library's single-precision functions, as Godot's Math:: calls them.
      function Sqrt (X : Float) return Float
        with Import, Convention => C, External_Name => "sqrtf";
      function Sqrt (X : Long_Float) return Long_Float
        with Import, Convention => C, External_Name => "sqrt";
      function Sin (X : Float) return Float
        with Import, Convention => C, External_Name => "sinf";
      function Sin (X : Long_Float) return Long_Float
        with Import, Convention => C, External_Name => "sin";
      function Cos (X : Float) return Float
        with Import, Convention => C, External_Name => "cosf";
      function Atan2 (Y, X : Float) return Float
        with Import, Convention => C, External_Name => "atan2f";
      function Fmod (X, Y : Float) return Float
        with Import, Convention => C, External_Name => "fmodf";
      function Pow (X, Y : Float) return Float
        with Import, Convention => C, External_Name => "powf";
      function C_Acos (X : Float) return Float
        with Import, Convention => C, External_Name => "acosf";
      function C_Asin (X : Float) return Float
        with Import, Convention => C, External_Name => "asinf";

      function Acos (X : Float) return Float is
        (if X < -1.0 then PI elsif X > 1.0 then 0.0 else C_Acos (X));
      function Asin (X : Float) return Float is
        (if X < -1.0 then -PI / 2.0 elsif X > 1.0 then PI / 2.0 else C_Asin (X));

      function Lerp (From, To, Weight : Float) return Float is (From + (To - From) * Weight);
      function Sign (X : Float) return Float is (if X > 0.0 then 1.0 elsif X < 0.0 then -1.0 else 0.0);
      function Min (A, B : Float) return Float is (if A < B then A else B);
      function Max (A, B : Float) return Float is (if A > B then A else B);
      function Clamp (X, Low, High : Float) return Float is (if X < Low then Low elsif X > High then High else X);
      function Clamp (X, Low, High : Integer) return Integer is
        (if X < Low then Low elsif X > High then High else X);

      function Is_Equal_Approx (A, B, Tolerance : Float) return Boolean is (A = B or else abs (A - B) < Tolerance);
      function Is_Equal_Approx (A, B : Float) return Boolean is
        (A = B or else abs (A - B) < Float'Max (CMP_EPSILON * abs A, CMP_EPSILON));
      function Is_Zero_Approx (X : Float) return Boolean is (abs X < CMP_EPSILON);
      function Is_Finite (X : Float) return Boolean;

      function Fposmod (X, Y : Float) return Float;
      function Snapped (X, Step : Float) return Float;
      function Snapped (X, Step : Integer) return Integer;

      function Dot3 (A, B : Vector3) return Float is (A.X * B.X + A.Y * B.Y + A.Z * B.Z);
      function Cross3 (A, B : Vector3) return Vector3 is
        ((A.Y * B.Z) - (A.Z * B.Y), (A.Z * B.X) - (A.X * B.Z), (A.X * B.Y) - (A.Y * B.X));
      function Length3 (V : Vector3) return Float is (Sqrt (V.X * V.X + V.Y * V.Y + V.Z * V.Z));
      function Scale3 (V : Vector3; S : Float) return Vector3 is (V.X * S, V.Y * S, V.Z * S);
      function Dot2 (A, B : Vector2) return Float is (A.X * B.X + A.Y * B.Y);

      function Normalized (V : Vector2) return Vector2;
      function Normalized (V : Vector3) return Vector3;
      function Normalized (V : Vector4) return Vector4;

      --  Basis (its records are rows; the columns are its axes).
      function Column (B : Basis; Index : Natural) return Vector3 is
        (case Index is
            when 0 => (B.Row_X.X, B.Row_Y.X, B.Row_Z.X),
            when 1 => (B.Row_X.Y, B.Row_Y.Y, B.Row_Z.Y),
            when others => (B.Row_X.Z, B.Row_Y.Z, B.Row_Z.Z));
      function From_Columns (X, Y, Z : Vector3) return Basis is ((X.X, Y.X, Z.X), (X.Y, Y.Y, Z.Y), (X.Z, Y.Z, Z.Z));
      function Xform (B : Basis; V : Vector3) return Vector3 is (Dot3 (B.Row_X, V), Dot3 (B.Row_Y, V), Dot3 (B.Row_Z, V));
      function Xform_Inv (B : Basis; V : Vector3) return Vector3 is
        ((B.Row_X.X * V.X) + (B.Row_Y.X * V.Y) + (B.Row_Z.X * V.Z),
         (B.Row_X.Y * V.X) + (B.Row_Y.Y * V.Y) + (B.Row_Z.Y * V.Z),
         (B.Row_X.Z * V.X) + (B.Row_Y.Z * V.Y) + (B.Row_Z.Z * V.Z));
      function Multiply (A, B : Basis) return Basis;
      function Transposed (B : Basis) return Basis is
        ((B.Row_X.X, B.Row_Y.X, B.Row_Z.X), (B.Row_X.Y, B.Row_Y.Y, B.Row_Z.Y), (B.Row_X.Z, B.Row_Y.Z, B.Row_Z.Z));
      function Determinant (B : Basis) return Float is
        (B.Row_X.X * (B.Row_Y.Y * B.Row_Z.Z - B.Row_Z.Y * B.Row_Y.Z) - B.Row_Y.X * (B.Row_X.Y * B.Row_Z.Z - B.Row_Z.Y * B.Row_X.Z)
         + B.Row_Z.X * (B.Row_X.Y * B.Row_Y.Z - B.Row_Y.Y * B.Row_X.Z));
      function Inverse (B : Basis) return Basis;
      function Orthonormalized (B : Basis) return Basis;
      function Axis_Angle (Axis : Vector3; Angle : Float) return Basis;
      function From_Quaternion (Q : Quaternion) return Basis;
      function To_Quaternion (B : Basis) return Quaternion;
      function Rotation_Quaternion (B : Basis) return Quaternion;
      function Scale_Of (B : Basis) return Vector3;
      function Euler (B : Basis; Order : Long_Long_Integer) return Vector3;
      function From_Euler (E : Vector3; Order : Long_Long_Integer) return Basis;
      function Looking_At (Target, Up : Vector3; Use_Model_Front : Boolean) return Basis;
      function Diagonal (S : Vector3) return Basis is ((S.X, 0.0, 0.0), (0.0, S.Y, 0.0), (0.0, 0.0, S.Z));

      --  Quaternion.
      function Dot4 (A, B : Quaternion) return Float is (A.X * B.X + A.Y * B.Y + A.Z * B.Z + A.W * B.W);
      function Multiply (A, B : Quaternion) return Quaternion is
        (A.W * B.X + A.X * B.W + A.Y * B.Z - A.Z * B.Y,
         A.W * B.Y + A.Y * B.W + A.Z * B.X - A.X * B.Z,
         A.W * B.Z + A.Z * B.W + A.X * B.Y - A.Y * B.X,
         A.W * B.W - A.X * B.X - A.Y * B.Y - A.Z * B.Z);
      function Xform (Q : Quaternion; V : Vector3) return Vector3;
      function Slerp (From, To : Quaternion; Weight : Float) return Quaternion;
      function Normalized (Q : Quaternion) return Quaternion;

      --  Transform2D (its records are columns).
      function Tdotx (T : Transform2D; V : Vector2) return Float is (T.X.X * V.X + T.Y.X * V.Y);
      function Tdoty (T : Transform2D; V : Vector2) return Float is (T.X.Y * V.X + T.Y.Y * V.Y);
      function Xform (T : Transform2D; V : Vector2) return Vector2 is
        (Tdotx (T, V) + T.Origin.X, Tdoty (T, V) + T.Origin.Y);
      function Multiply (A, B : Transform2D) return Transform2D;
      function Rotation_2D (Angle : Float; Position : Vector2) return Transform2D;
      function Determinant (T : Transform2D) return Float is (T.X.X * T.Y.Y - T.X.Y * T.Y.X);

      --  Transform3D.
      function Xform (T : Transform3D; V : Vector3) return Vector3 is
        (Dot3 (T.Basis.Row_X, V) + T.Origin.X, Dot3 (T.Basis.Row_Y, V) + T.Origin.Y, Dot3 (T.Basis.Row_Z, V) + T.Origin.Z);

   end Math;

   package body Math is

      function Bits is new Ada.Unchecked_Conversion (Float, Interfaces.Unsigned_32);

      function Is_Finite (X : Float) return Boolean is
         use type Interfaces.Unsigned_32;
      begin
         return (Bits (X) and 16#7F80_0000#) /= 16#7F80_0000#;
      end Is_Finite;

      function Fposmod (X, Y : Float) return Float is
         Value : Float := Fmod (X, Y);
      begin
         if (Value < 0.0 and then Y > 0.0) or else (Value > 0.0 and then Y < 0.0) then
            Value := Value + Y;
         end if;
         return Value + 0.0;
      end Fposmod;

      --  Godot snaps in double precision.
      function Snapped (X, Step : Float) return Float is
      begin
         if Step = 0.0 then
            return X;
         end if;
         return Float (Long_Float'Floor (Long_Float (X) / Long_Float (Step) + 0.5) * Long_Float (Step));
      end Snapped;

      function Snapped (X, Step : Integer) return Integer is
      begin
         if Step = 0 then
            return X;
         end if;
         return Integer (Long_Float'Floor (Long_Float (X) / Long_Float (Step) + 0.5) * Long_Float (Step));
      end Snapped;

      function Normalized (V : Vector2) return Vector2 is
         L : Float := V.X * V.X + V.Y * V.Y;
      begin
         if not (Is_Finite (V.X) and then Is_Finite (V.Y)) or else L = 0.0 then
            return (0.0, 0.0);
         end if;
         L := Sqrt (L);
         return (V.X / L, V.Y / L);
      end Normalized;

      function Normalized (V : Vector3) return Vector3 is
         L : Float := V.X * V.X + V.Y * V.Y + V.Z * V.Z;
      begin
         if not (Is_Finite (V.X) and then Is_Finite (V.Y) and then Is_Finite (V.Z)) or else L = 0.0 then
            return (0.0, 0.0, 0.0);
         end if;
         L := Sqrt (L);
         return (V.X / L, V.Y / L, V.Z / L);
      end Normalized;

      function Normalized (V : Vector4) return Vector4 is
         L : Float := V.X * V.X + V.Y * V.Y + V.Z * V.Z + V.W * V.W;
      begin
         if not (Is_Finite (V.X) and then Is_Finite (V.Y) and then Is_Finite (V.Z) and then Is_Finite (V.W))
           or else L = 0.0
         then
            return (0.0, 0.0, 0.0, 0.0);
         end if;
         L := Sqrt (L);
         return (V.X / L, V.Y / L, V.Z / L, V.W / L);
      end Normalized;

      function Normalized (Q : Quaternion) return Quaternion is
         S : constant Float := 1.0 / Sqrt (Dot4 (Q, Q));
      begin
         --  Godot divides by the length as *this * (1 / length).
         return (Q.X * S, Q.Y * S, Q.Z * S, Q.W * S);
      end Normalized;

      function Multiply (A, B : Basis) return Basis is
         function Tdotx (V : Vector3) return Float is (B.Row_X.X * V.X + B.Row_Y.X * V.Y + B.Row_Z.X * V.Z);
         function Tdoty (V : Vector3) return Float is (B.Row_X.Y * V.X + B.Row_Y.Y * V.Y + B.Row_Z.Y * V.Z);
         function Tdotz (V : Vector3) return Float is (B.Row_X.Z * V.X + B.Row_Y.Z * V.Y + B.Row_Z.Z * V.Z);
      begin
         return ((Tdotx (A.Row_X), Tdoty (A.Row_X), Tdotz (A.Row_X)),
                 (Tdotx (A.Row_Y), Tdoty (A.Row_Y), Tdotz (A.Row_Y)),
                 (Tdotx (A.Row_Z), Tdoty (A.Row_Z), Tdotz (A.Row_Z)));
      end Multiply;

      function Inverse (B : Basis) return Basis is
         M : constant array (0 .. 2, 0 .. 2) of Float :=
           [[B.Row_X.X, B.Row_X.Y, B.Row_X.Z], [B.Row_Y.X, B.Row_Y.Y, B.Row_Y.Z], [B.Row_Z.X, B.Row_Z.Y, B.Row_Z.Z]];
         function Co (R1, C1, R2, C2 : Natural) return Float is (M (R1, C1) * M (R2, C2) - M (R1, C2) * M (R2, C1));
         C0 : constant Float := Co (1, 1, 2, 2);
         C1 : constant Float := Co (1, 2, 2, 0);
         C2 : constant Float := Co (1, 0, 2, 1);
         S  : constant Float := 1.0 / (M (0, 0) * C0 + M (0, 1) * C1 + M (0, 2) * C2);
      begin
         return ((C0 * S, Co (0, 2, 2, 1) * S, Co (0, 1, 1, 2) * S),
                 (C1 * S, Co (0, 0, 2, 2) * S, Co (0, 2, 1, 0) * S),
                 (C2 * S, Co (0, 1, 2, 0) * S, Co (0, 0, 1, 1) * S));
      end Inverse;

      function Orthonormalized (B : Basis) return Basis is
         X : constant Vector3 := Normalized (Column (B, 0));
         Y : Vector3 := Column (B, 1);
         Z : Vector3 := Column (B, 2);
      begin
         Y := Y - Scale3 (X, Dot3 (X, Y));
         Y := Normalized (Y);
         Z := Z - Scale3 (X, Dot3 (X, Z)) - Scale3 (Y, Dot3 (Y, Z));
         Z := Normalized (Z);
         return From_Columns (X, Y, Z);
      end Orthonormalized;

      function Axis_Angle (Axis : Vector3; Angle : Float) return Basis is
         Cosine : constant Float := Cos (Angle);
         Sine   : constant Float := Sin (Angle);
         T      : constant Float := 1.0 - Cosine;
         Sq     : constant Vector3 := (Axis.X * Axis.X, Axis.Y * Axis.Y, Axis.Z * Axis.Z);
         XYT    : constant Float := Axis.X * Axis.Y * T;
         XZT    : constant Float := Axis.X * Axis.Z * T;
         YZT    : constant Float := Axis.Y * Axis.Z * T;
      begin
         return ((Sq.X + Cosine * (1.0 - Sq.X), XYT - Axis.Z * Sine, XZT + Axis.Y * Sine),
                 (XYT + Axis.Z * Sine, Sq.Y + Cosine * (1.0 - Sq.Y), YZT - Axis.X * Sine),
                 (XZT - Axis.Y * Sine, YZT + Axis.X * Sine, Sq.Z + Cosine * (1.0 - Sq.Z)));
      end Axis_Angle;

      function From_Quaternion (Q : Quaternion) return Basis is
         S  : constant Float := 2.0 / Dot4 (Q, Q);
         XS : constant Float := Q.X * S;
         YS : constant Float := Q.Y * S;
         ZS : constant Float := Q.Z * S;
         WX : constant Float := Q.W * XS;
         WY : constant Float := Q.W * YS;
         WZ : constant Float := Q.W * ZS;
         XX : constant Float := Q.X * XS;
         XY : constant Float := Q.X * YS;
         XZ : constant Float := Q.X * ZS;
         YY : constant Float := Q.Y * YS;
         YZ : constant Float := Q.Y * ZS;
         ZZ : constant Float := Q.Z * ZS;
      begin
         return ((1.0 - (YY + ZZ), XY - WZ, XZ + WY),
                 (XY + WZ, 1.0 - (XX + ZZ), YZ - WX),
                 (XZ - WY, YZ + WX, 1.0 - (XX + YY)));
      end From_Quaternion;

      function To_Quaternion (B : Basis) return Quaternion is
         M     : constant array (0 .. 2, 0 .. 2) of Float :=
           [[B.Row_X.X, B.Row_X.Y, B.Row_X.Z], [B.Row_Y.X, B.Row_Y.Y, B.Row_Y.Z], [B.Row_Z.X, B.Row_Z.Y, B.Row_Z.Z]];
         Trace : constant Float := M (0, 0) + M (1, 1) + M (2, 2);
         Temp  : array (0 .. 3) of Float;
         S     : Float;
      begin
         if Trace > 0.0 then
            S := Sqrt (Trace + 1.0);
            Temp (3) := S * 0.5;
            S := 0.5 / S;
            Temp (0) := (M (2, 1) - M (1, 2)) * S;
            Temp (1) := (M (0, 2) - M (2, 0)) * S;
            Temp (2) := (M (1, 0) - M (0, 1)) * S;
         else
            declare
               I : constant Natural :=
                 (if M (0, 0) < M (1, 1) then (if M (1, 1) < M (2, 2) then 2 else 1)
                  else (if M (0, 0) < M (2, 2) then 2 else 0));
               J : constant Natural := (I + 1) mod 3;
               K : constant Natural := (I + 2) mod 3;
            begin
               S := Sqrt (M (I, I) - M (J, J) - M (K, K) + 1.0);
               Temp (I) := S * 0.5;
               S := 0.5 / S;
               Temp (3) := (M (K, J) - M (J, K)) * S;
               Temp (J) := (M (J, I) + M (I, J)) * S;
               Temp (K) := (M (K, I) + M (I, K)) * S;
            end;
         end if;
         return (Temp (0), Temp (1), Temp (2), Temp (3));
      end To_Quaternion;

      function Rotation_Quaternion (B : Basis) return Quaternion is
         M : Basis := Orthonormalized (B);
      begin
         if Float'(Determinant (M)) < 0.0 then
            M := (Scale3 (M.Row_X, -1.0), Scale3 (M.Row_Y, -1.0), Scale3 (M.Row_Z, -1.0));
         end if;
         return To_Quaternion (M);
      end Rotation_Quaternion;

      function Scale_Of (B : Basis) return Vector3 is
         S : constant Float := Sign (Float'(Determinant (B)));
      begin
         return (S * Length3 (Column (B, 0)), S * Length3 (Column (B, 1)), S * Length3 (Column (B, 2)));
      end Scale_Of;

      function Euler (B : Basis; Order : Long_Long_Integer) return Vector3 is
         EPSILON : constant Float := 0.000_000_25;
         M       : constant array (0 .. 2, 0 .. 2) of Float :=
           [[B.Row_X.X, B.Row_X.Y, B.Row_X.Z], [B.Row_Y.X, B.Row_Y.Y, B.Row_Y.Z], [B.Row_Z.X, B.Row_Z.Y, B.Row_Z.Z]];
         Half_Pi : constant Float := PI / 2.0;
      begin
         case Order is
            when 0 =>  -- XYZ
               declare
                  SY : constant Float := M (0, 2);
               begin
                  if SY < 1.0 - EPSILON then
                     if SY > -(1.0 - EPSILON) then
                        if M (1, 0) = 0.0 and then M (0, 1) = 0.0 and then M (1, 2) = 0.0 and then M (2, 1) = 0.0
                          and then M (1, 1) = 1.0
                        then
                           return (0.0, Atan2 (M (0, 2), M (0, 0)), 0.0);
                        end if;
                        return (Atan2 (-M (1, 2), M (2, 2)), Asin (SY), Atan2 (-M (0, 1), M (0, 0)));
                     end if;
                     return (Atan2 (M (2, 1), M (1, 1)), -Half_Pi, 0.0);
                  end if;
                  return (Atan2 (M (2, 1), M (1, 1)), Half_Pi, 0.0);
               end;
            when 1 =>  -- XZY
               declare
                  SZ : constant Float := M (0, 1);
               begin
                  if SZ < 1.0 - EPSILON then
                     if SZ > -(1.0 - EPSILON) then
                        return (Atan2 (M (2, 1), M (1, 1)), Atan2 (M (0, 2), M (0, 0)), Asin (-SZ));
                     end if;
                     return (-Atan2 (M (1, 2), M (2, 2)), 0.0, Half_Pi);
                  end if;
                  return (-Atan2 (M (1, 2), M (2, 2)), 0.0, -Half_Pi);
               end;
            when 2 =>  -- YXZ
               declare
                  M12 : constant Float := M (1, 2);
               begin
                  if M12 < 1.0 - EPSILON then
                     if M12 > -(1.0 - EPSILON) then
                        if M (1, 0) = 0.0 and then M (0, 1) = 0.0 and then M (0, 2) = 0.0 and then M (2, 0) = 0.0
                          and then M (0, 0) = 1.0
                        then
                           return (Atan2 (-M12, M (1, 1)), 0.0, 0.0);
                        end if;
                        return (Asin (-M12), Atan2 (M (0, 2), M (2, 2)), Atan2 (M (1, 0), M (1, 1)));
                     end if;
                     return (PI * 0.5, Atan2 (M (0, 1), M (0, 0)), 0.0);
                  end if;
                  return (-PI * 0.5, -Atan2 (M (0, 1), M (0, 0)), 0.0);
               end;
            when 3 =>  -- YZX
               declare
                  SZ : constant Float := M (1, 0);
               begin
                  if SZ < 1.0 - EPSILON then
                     if SZ > -(1.0 - EPSILON) then
                        return (Atan2 (-M (1, 2), M (1, 1)), Atan2 (-M (2, 0), M (0, 0)), Asin (SZ));
                     end if;
                     return (Atan2 (M (2, 1), M (2, 2)), 0.0, -Half_Pi);
                  end if;
                  return (Atan2 (M (2, 1), M (2, 2)), 0.0, Half_Pi);
               end;
            when 4 =>  -- ZXY
               declare
                  SX : constant Float := M (2, 1);
               begin
                  if SX < 1.0 - EPSILON then
                     if SX > -(1.0 - EPSILON) then
                        return (Asin (SX), Atan2 (-M (2, 0), M (2, 2)), Atan2 (-M (0, 1), M (1, 1)));
                     end if;
                     return (-Half_Pi, Atan2 (M (0, 2), M (0, 0)), 0.0);
                  end if;
                  return (Half_Pi, Atan2 (M (0, 2), M (0, 0)), 0.0);
               end;
            when 5 =>  -- ZYX
               declare
                  SY : constant Float := M (2, 0);
               begin
                  if SY < 1.0 - EPSILON then
                     if SY > -(1.0 - EPSILON) then
                        return (Atan2 (M (2, 1), M (2, 2)), Asin (-SY), Atan2 (M (1, 0), M (0, 0)));
                     end if;
                     return (0.0, Half_Pi, -Atan2 (M (0, 1), M (1, 1)));
                  end if;
                  return (0.0, -Half_Pi, -Atan2 (M (0, 1), M (1, 1)));
               end;
            when others =>
               raise Godot_Error with "Get_Euler: no Euler order" & Order'Image;
         end case;
      end Euler;

      function From_Euler (E : Vector3; Order : Long_Long_Integer) return Basis is
         CX : constant Float := Cos (E.X);
         SX : constant Float := Sin (E.X);
         CY : constant Float := Cos (E.Y);
         SY : constant Float := Sin (E.Y);
         CZ : constant Float := Cos (E.Z);
         SZ : constant Float := Sin (E.Z);
         X  : constant Basis := ((1.0, 0.0, 0.0), (0.0, CX, -SX), (0.0, SX, CX));
         Y  : constant Basis := ((CY, 0.0, SY), (0.0, 1.0, 0.0), (-SY, 0.0, CY));
         Z  : constant Basis := ((CZ, -SZ, 0.0), (SZ, CZ, 0.0), (0.0, 0.0, 1.0));
      begin
         return
           (case Order is
               when 0 => Multiply (X, Multiply (Y, Z)),
               when 1 => Multiply (Multiply (X, Z), Y),
               when 2 => Multiply (Multiply (Y, X), Z),
               when 3 => Multiply (Multiply (Y, Z), X),
               when 4 => Multiply (Multiply (Z, X), Y),
               when 5 => Multiply (Multiply (Z, Y), X),
               when others => raise Godot_Error with "From_Euler: no Euler order" & Order'Image);
      end From_Euler;

      function Looking_At (Target, Up : Vector3; Use_Model_Front : Boolean) return Basis is
         V_Z : Vector3 := Normalized (Target);
         V_X : Vector3;
      begin
         if not Use_Model_Front then
            V_Z := (-V_Z.X, -V_Z.Y, -V_Z.Z);
         end if;
         V_X := Cross3 (Up, V_Z);
         if Is_Zero_Approx (V_X.X) and then Is_Zero_Approx (V_X.Y) and then Is_Zero_Approx (V_X.Z) then
            --  Up and the target are parallel: any perpendicular to Up (Vector3.get_any_perpendicular).
            V_X := Normalized (Cross3 (Up, (if abs Up.X <= abs Up.Y and then abs Up.X <= abs Up.Z
                                            then (1.0, 0.0, 0.0) else (0.0, 1.0, 0.0))));
         end if;
         V_X := Normalized (V_X);
         return From_Columns (V_X, Cross3 (V_Z, V_X), V_Z);
      end Looking_At;

      function Xform (Q : Quaternion; V : Vector3) return Vector3 is
         U  : constant Vector3 := (Q.X, Q.Y, Q.Z);
         UV : constant Vector3 := Cross3 (U, V);
         T  : constant Vector3 := Scale3 (UV, Q.W) + Cross3 (U, UV);
      begin
         return V + Scale3 (T, 2.0);
      end Xform;

      function Slerp (From, To : Quaternion; Weight : Float) return Quaternion is
         Cosom  : Float := Dot4 (From, To);
         To_1   : Quaternion := To;
         Scale_0, Scale_1 : Float;
      begin
         if Cosom < 0.0 then
            Cosom := -Cosom;
            To_1 := (-To.X, -To.Y, -To.Z, -To.W);
         end if;
         if 1.0 - Cosom > CMP_EPSILON then
            declare
               Omega : constant Float := Acos (Cosom);
               Sinom : constant Float := Sin (Omega);
            begin
               --  Godot computes this one in double precision.
               Scale_0 := Float (Sin ((1.0 - Long_Float (Weight)) * Long_Float (Omega)) / Long_Float (Sinom));
               Scale_1 := Sin (Weight * Omega) / Sinom;
            end;
         else
            Scale_0 := 1.0 - Weight;
            Scale_1 := Weight;
         end if;
         return (Scale_0 * From.X + Scale_1 * To_1.X, Scale_0 * From.Y + Scale_1 * To_1.Y,
                 Scale_0 * From.Z + Scale_1 * To_1.Z, Scale_0 * From.W + Scale_1 * To_1.W);
      end Slerp;

      function Multiply (A, B : Transform2D) return Transform2D is
        ((Tdotx (A, B.X), Tdoty (A, B.X)), (Tdotx (A, B.Y), Tdoty (A, B.Y)), Xform (A, B.Origin));

      function Rotation_2D (Angle : Float; Position : Vector2) return Transform2D is
         C : constant Float := Cos (Angle);
         S : constant Float := Sin (Angle);
      begin
         return ((C, S), (-S, C), Position);
      end Rotation_2D;

   end Math;

--  natives
   --  Vector2

   function "-" (Left : Godot.Vector2) return Godot.Vector2 is
     ((-Left.X, -Left.Y));

   function "+" (Left : Godot.Vector2) return Godot.Vector2 is
     (Left);

   function "*" (Left : Godot.Vector2; Right : Long_Long_Integer) return Godot.Vector2 is
      S : constant Float := Float (Right);
   begin
      return (Left.X * S, Left.Y * S);
   end "*";

   function "/" (Left : Godot.Vector2; Right : Long_Long_Integer) return Godot.Vector2 is
      S : constant Float := Float (Right);
   begin
      return (Left.X / S, Left.Y / S);
   end "/";

   function "*" (Left : Godot.Vector2; Right : Long_Float) return Godot.Vector2 is
      S : constant Float := Float (Right);
   begin
      return (Left.X * S, Left.Y * S);
   end "*";

   function "/" (Left : Godot.Vector2; Right : Long_Float) return Godot.Vector2 is
      S : constant Float := Float (Right);
   begin
      return (Left.X / S, Left.Y / S);
   end "/";

   function "<" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean is
     ((if Left.X = Right.X then Left.Y < Right.Y else Left.X < Right.X));

   function "<=" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean is
     ((if Left.X = Right.X then Left.Y <= Right.Y else Left.X < Right.X));

   function ">" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean is
     ((if Left.X = Right.X then Left.Y > Right.Y else Left.X > Right.X));

   function ">=" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean is
     ((if Left.X = Right.X then Left.Y >= Right.Y else Left.X > Right.X));

   function "+" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2 is
     ((Left.X + Right.X, Left.Y + Right.Y));

   function "-" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2 is
     ((Left.X - Right.X, Left.Y - Right.Y));

   function "*" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2 is
     ((Left.X * Right.X, Left.Y * Right.Y));

   function "/" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2 is
     ((Left.X / Right.X, Left.Y / Right.Y));

   function Length (Self : Godot.Vector2) return Long_Float is
     (Long_Float (Math.Sqrt (Self.X * Self.X + Self.Y * Self.Y)));

   function Length_Squared (Self : Godot.Vector2) return Long_Float is
     (Long_Float (Self.X * Self.X + Self.Y * Self.Y));

   function Normalized (Self : Godot.Vector2) return Godot.Vector2 is
     (Math.Normalized (Self));

   function Is_Normalized (Self : Godot.Vector2) return Boolean is
     (Math.Is_Equal_Approx (Self.X * Self.X + Self.Y * Self.Y, 1.0, Math.UNIT_EPSILON));

   function Is_Equal_Approx (Self : Godot.Vector2; To : Godot.Vector2) return Boolean is
     (Math.Is_Equal_Approx (Self.X, To.X) and then Math.Is_Equal_Approx (Self.Y, To.Y));

   function Is_Zero_Approx (Self : Godot.Vector2) return Boolean is
     (Math.Is_Zero_Approx (Self.X) and then Math.Is_Zero_Approx (Self.Y));

   function Is_Finite (Self : Godot.Vector2) return Boolean is
     (Math.Is_Finite (Self.X) and then Math.Is_Finite (Self.Y));

   function Inverse (Self : Godot.Vector2) return Godot.Vector2 is
     ((1.0 / Self.X, 1.0 / Self.Y));

   function Posmod (Self : Godot.Vector2; Mod_Value : Long_Float) return Godot.Vector2 is
      M : constant Float := Float (Mod_Value);
   begin
      return (Math.Fposmod (Self.X, M), Math.Fposmod (Self.Y, M));
   end Posmod;

   function Posmodv (Self : Godot.Vector2; Modv : Godot.Vector2) return Godot.Vector2 is
     ((Math.Fposmod (Self.X, Modv.X), Math.Fposmod (Self.Y, Modv.Y)));

   function Lerp (Self : Godot.Vector2; To : Godot.Vector2; Weight : Long_Float) return Godot.Vector2 is
      W : constant Float := Float (Weight);
   begin
      return (Math.Lerp (Self.X, To.X, W), Math.Lerp (Self.Y, To.Y, W));
   end Lerp;

   function Abs_Value (Self : Godot.Vector2) return Godot.Vector2 is
     ((abs Self.X, abs Self.Y));

   function Sign (Self : Godot.Vector2) return Godot.Vector2 is
     ((Math.Sign (Self.X), Math.Sign (Self.Y)));

   function Floor (Self : Godot.Vector2) return Godot.Vector2 is
     ((Float'Floor (Self.X), Float'Floor (Self.Y)));

   function Ceil (Self : Godot.Vector2) return Godot.Vector2 is
     ((Float'Ceiling (Self.X), Float'Ceiling (Self.Y)));

   function Round (Self : Godot.Vector2) return Godot.Vector2 is
     ((Float'Rounding (Self.X), Float'Rounding (Self.Y)));

   function Clamp (Self : Godot.Vector2; Min : Godot.Vector2; Max : Godot.Vector2) return Godot.Vector2 is
     ((Math.Clamp (Self.X, Min.X, Max.X), Math.Clamp (Self.Y, Min.Y, Max.Y)));

   function Clampf (Self : Godot.Vector2; Min : Long_Float; Max : Long_Float) return Godot.Vector2 is
      Low : constant Float := Float (Min);
      High : constant Float := Float (Max);
   begin
      return (Math.Clamp (Self.X, Low, High), Math.Clamp (Self.Y, Low, High));
   end Clampf;

   function Snapped (Self : Godot.Vector2; Step : Godot.Vector2) return Godot.Vector2 is
     ((Math.Snapped (Self.X, Step.X), Math.Snapped (Self.Y, Step.Y)));

   function Snappedf (Self : Godot.Vector2; Step : Long_Float) return Godot.Vector2 is
     ((Math.Snapped (Self.X, Float (Step)), Math.Snapped (Self.Y, Float (Step))));

   function Min (Self : Godot.Vector2; With_Value : Godot.Vector2) return Godot.Vector2 is
     ((Math.Min (Self.X, With_Value.X), Math.Min (Self.Y, With_Value.Y)));

   function Minf (Self : Godot.Vector2; With_Value : Long_Float) return Godot.Vector2 is
      S : constant Float := Float (With_Value);
   begin
      return (Math.Min (Self.X, S), Math.Min (Self.Y, S));
   end Minf;

   function Max (Self : Godot.Vector2; With_Value : Godot.Vector2) return Godot.Vector2 is
     ((Math.Max (Self.X, With_Value.X), Math.Max (Self.Y, With_Value.Y)));

   function Maxf (Self : Godot.Vector2; With_Value : Long_Float) return Godot.Vector2 is
      S : constant Float := Float (With_Value);
   begin
      return (Math.Max (Self.X, S), Math.Max (Self.Y, S));
   end Maxf;

   function Distance_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float is
     (Long_Float (Math.Sqrt ((To.X - Self.X) * (To.X - Self.X) + (To.Y - Self.Y) * (To.Y - Self.Y))));

   function Distance_Squared_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float is
     (Long_Float ((To.X - Self.X) * (To.X - Self.X) + (To.Y - Self.Y) * (To.Y - Self.Y)));

   function Direction_To (Self : Godot.Vector2; To : Godot.Vector2) return Godot.Vector2 is
     (Math.Normalized (Godot.Vector2'(To.X - Self.X, To.Y - Self.Y)));

   function Dot (Self : Godot.Vector2; With_Value : Godot.Vector2) return Long_Float is
     (Long_Float (Self.X * With_Value.X + Self.Y * With_Value.Y));

   function To_Vector2 (From : Godot.Vector2i) return Godot.Vector2 is
     ((Float (From.X), Float (From.Y)));

   --  Vector3

   function "-" (Left : Godot.Vector3) return Godot.Vector3 is
     ((-Left.X, -Left.Y, -Left.Z));

   function "+" (Left : Godot.Vector3) return Godot.Vector3 is
     (Left);

   function "*" (Left : Godot.Vector3; Right : Long_Long_Integer) return Godot.Vector3 is
      S : constant Float := Float (Right);
   begin
      return (Left.X * S, Left.Y * S, Left.Z * S);
   end "*";

   function "/" (Left : Godot.Vector3; Right : Long_Long_Integer) return Godot.Vector3 is
      S : constant Float := Float (Right);
   begin
      return (Left.X / S, Left.Y / S, Left.Z / S);
   end "/";

   function "*" (Left : Godot.Vector3; Right : Long_Float) return Godot.Vector3 is
      S : constant Float := Float (Right);
   begin
      return (Left.X * S, Left.Y * S, Left.Z * S);
   end "*";

   function "/" (Left : Godot.Vector3; Right : Long_Float) return Godot.Vector3 is
      S : constant Float := Float (Right);
   begin
      return (Left.X / S, Left.Y / S, Left.Z / S);
   end "/";

   function "<" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then Left.Z < Right.Z else Left.Y < Right.Y)
       else Left.X < Right.X));

   function "<=" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then Left.Z <= Right.Z else Left.Y < Right.Y)
       else Left.X < Right.X));

   function ">" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then Left.Z > Right.Z else Left.Y > Right.Y)
       else Left.X > Right.X));

   function ">=" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then Left.Z >= Right.Z else Left.Y > Right.Y)
       else Left.X > Right.X));

   function "+" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3 is
     ((Left.X + Right.X, Left.Y + Right.Y, Left.Z + Right.Z));

   function "-" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3 is
     ((Left.X - Right.X, Left.Y - Right.Y, Left.Z - Right.Z));

   function "*" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3 is
     ((Left.X * Right.X, Left.Y * Right.Y, Left.Z * Right.Z));

   function "/" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3 is
     ((Left.X / Right.X, Left.Y / Right.Y, Left.Z / Right.Z));

   function Length (Self : Godot.Vector3) return Long_Float is
     (Long_Float (Math.Sqrt (Self.X * Self.X + Self.Y * Self.Y + Self.Z * Self.Z)));

   function Length_Squared (Self : Godot.Vector3) return Long_Float is
     (Long_Float (Self.X * Self.X + Self.Y * Self.Y + Self.Z * Self.Z));

   function Normalized (Self : Godot.Vector3) return Godot.Vector3 is
     (Math.Normalized (Self));

   function Is_Normalized (Self : Godot.Vector3) return Boolean is
     (Math.Is_Equal_Approx (Self.X * Self.X + Self.Y * Self.Y + Self.Z * Self.Z, 1.0, Math.UNIT_EPSILON));

   function Is_Equal_Approx (Self : Godot.Vector3; To : Godot.Vector3) return Boolean is
     (Math.Is_Equal_Approx (Self.X, To.X) and then Math.Is_Equal_Approx (Self.Y, To.Y)
       and then Math.Is_Equal_Approx (Self.Z, To.Z));

   function Is_Zero_Approx (Self : Godot.Vector3) return Boolean is
     (Math.Is_Zero_Approx (Self.X) and then Math.Is_Zero_Approx (Self.Y) and then Math.Is_Zero_Approx (Self.Z));

   function Is_Finite (Self : Godot.Vector3) return Boolean is
     (Math.Is_Finite (Self.X) and then Math.Is_Finite (Self.Y) and then Math.Is_Finite (Self.Z));

   function Inverse (Self : Godot.Vector3) return Godot.Vector3 is
     ((1.0 / Self.X, 1.0 / Self.Y, 1.0 / Self.Z));

   function Posmod (Self : Godot.Vector3; Mod_Value : Long_Float) return Godot.Vector3 is
      M : constant Float := Float (Mod_Value);
   begin
      return (Math.Fposmod (Self.X, M), Math.Fposmod (Self.Y, M), Math.Fposmod (Self.Z, M));
   end Posmod;

   function Posmodv (Self : Godot.Vector3; Modv : Godot.Vector3) return Godot.Vector3 is
     ((Math.Fposmod (Self.X, Modv.X), Math.Fposmod (Self.Y, Modv.Y), Math.Fposmod (Self.Z, Modv.Z)));

   function Lerp (Self : Godot.Vector3; To : Godot.Vector3; Weight : Long_Float) return Godot.Vector3 is
      W : constant Float := Float (Weight);
   begin
      return (Math.Lerp (Self.X, To.X, W), Math.Lerp (Self.Y, To.Y, W), Math.Lerp (Self.Z, To.Z, W));
   end Lerp;

   function Abs_Value (Self : Godot.Vector3) return Godot.Vector3 is
     ((abs Self.X, abs Self.Y, abs Self.Z));

   function Sign (Self : Godot.Vector3) return Godot.Vector3 is
     ((Math.Sign (Self.X), Math.Sign (Self.Y), Math.Sign (Self.Z)));

   function Floor (Self : Godot.Vector3) return Godot.Vector3 is
     ((Float'Floor (Self.X), Float'Floor (Self.Y), Float'Floor (Self.Z)));

   function Ceil (Self : Godot.Vector3) return Godot.Vector3 is
     ((Float'Ceiling (Self.X), Float'Ceiling (Self.Y), Float'Ceiling (Self.Z)));

   function Round (Self : Godot.Vector3) return Godot.Vector3 is
     ((Float'Rounding (Self.X), Float'Rounding (Self.Y), Float'Rounding (Self.Z)));

   function Clamp (Self : Godot.Vector3; Min : Godot.Vector3; Max : Godot.Vector3) return Godot.Vector3 is
     ((Math.Clamp (Self.X, Min.X, Max.X), Math.Clamp (Self.Y, Min.Y, Max.Y), Math.Clamp (Self.Z, Min.Z, Max.Z)));

   function Clampf (Self : Godot.Vector3; Min : Long_Float; Max : Long_Float) return Godot.Vector3 is
      Low : constant Float := Float (Min);
      High : constant Float := Float (Max);
   begin
      return (Math.Clamp (Self.X, Low, High), Math.Clamp (Self.Y, Low, High), Math.Clamp (Self.Z, Low, High));
   end Clampf;

   function Snapped (Self : Godot.Vector3; Step : Godot.Vector3) return Godot.Vector3 is
     ((Math.Snapped (Self.X, Step.X), Math.Snapped (Self.Y, Step.Y), Math.Snapped (Self.Z, Step.Z)));

   function Snappedf (Self : Godot.Vector3; Step : Long_Float) return Godot.Vector3 is
     ((Math.Snapped (Self.X, Float (Step)), Math.Snapped (Self.Y, Float (Step)), Math.Snapped (Self.Z, Float (Step))));

   function Min (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3 is
     ((Math.Min (Self.X, With_Value.X), Math.Min (Self.Y, With_Value.Y), Math.Min (Self.Z, With_Value.Z)));

   function Minf (Self : Godot.Vector3; With_Value : Long_Float) return Godot.Vector3 is
      S : constant Float := Float (With_Value);
   begin
      return (Math.Min (Self.X, S), Math.Min (Self.Y, S), Math.Min (Self.Z, S));
   end Minf;

   function Max (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3 is
     ((Math.Max (Self.X, With_Value.X), Math.Max (Self.Y, With_Value.Y), Math.Max (Self.Z, With_Value.Z)));

   function Maxf (Self : Godot.Vector3; With_Value : Long_Float) return Godot.Vector3 is
      S : constant Float := Float (With_Value);
   begin
      return (Math.Max (Self.X, S), Math.Max (Self.Y, S), Math.Max (Self.Z, S));
   end Maxf;

   function Distance_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float is
     (Long_Float (Math.Sqrt ((To.X - Self.X) * (To.X - Self.X) + (To.Y - Self.Y) * (To.Y - Self.Y)
       + (To.Z - Self.Z) * (To.Z - Self.Z))));

   function Distance_Squared_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float is
     (Long_Float ((To.X - Self.X) * (To.X - Self.X) + (To.Y - Self.Y) * (To.Y - Self.Y)
       + (To.Z - Self.Z) * (To.Z - Self.Z)));

   function Direction_To (Self : Godot.Vector3; To : Godot.Vector3) return Godot.Vector3 is
     (Math.Normalized (Godot.Vector3'(To.X - Self.X, To.Y - Self.Y, To.Z - Self.Z)));

   function Dot (Self : Godot.Vector3; With_Value : Godot.Vector3) return Long_Float is
     (Long_Float (Self.X * With_Value.X + Self.Y * With_Value.Y + Self.Z * With_Value.Z));

   function To_Vector3 (From : Godot.Vector3i) return Godot.Vector3 is
     ((Float (From.X), Float (From.Y), Float (From.Z)));

   --  Vector4

   function "-" (Left : Godot.Vector4) return Godot.Vector4 is
     ((-Left.X, -Left.Y, -Left.Z, -Left.W));

   function "+" (Left : Godot.Vector4) return Godot.Vector4 is
     (Left);

   function "*" (Left : Godot.Vector4; Right : Long_Long_Integer) return Godot.Vector4 is
      S : constant Float := Float (Right);
   begin
      return (Left.X * S, Left.Y * S, Left.Z * S, Left.W * S);
   end "*";

   function "/" (Left : Godot.Vector4; Right : Long_Long_Integer) return Godot.Vector4 is
      S : constant Float := Float (Right);
   begin
      return (Left.X / S, Left.Y / S, Left.Z / S, Left.W / S);
   end "/";

   function "*" (Left : Godot.Vector4; Right : Long_Float) return Godot.Vector4 is
      S : constant Float := Float (Right);
   begin
      return (Left.X * S, Left.Y * S, Left.Z * S, Left.W * S);
   end "*";

   function "/" (Left : Godot.Vector4; Right : Long_Float) return Godot.Vector4 is
      S : constant Float := Float (Right);
   begin
      return (Left.X / S, Left.Y / S, Left.Z / S, Left.W / S);
   end "/";

   function "<" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then (if Left.Z = Right.Z then Left.W < Right.W
       else Left.Z < Right.Z) else Left.Y < Right.Y) else Left.X < Right.X));

   function "<=" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then (if Left.Z = Right.Z then Left.W <= Right.W
       else Left.Z < Right.Z) else Left.Y < Right.Y) else Left.X < Right.X));

   function ">" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then (if Left.Z = Right.Z then Left.W > Right.W
       else Left.Z > Right.Z) else Left.Y > Right.Y) else Left.X > Right.X));

   function ">=" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then (if Left.Z = Right.Z then Left.W >= Right.W
       else Left.Z > Right.Z) else Left.Y > Right.Y) else Left.X > Right.X));

   function "+" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4 is
     ((Left.X + Right.X, Left.Y + Right.Y, Left.Z + Right.Z, Left.W + Right.W));

   function "-" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4 is
     ((Left.X - Right.X, Left.Y - Right.Y, Left.Z - Right.Z, Left.W - Right.W));

   function "*" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4 is
     ((Left.X * Right.X, Left.Y * Right.Y, Left.Z * Right.Z, Left.W * Right.W));

   function "/" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4 is
     ((Left.X / Right.X, Left.Y / Right.Y, Left.Z / Right.Z, Left.W / Right.W));

   function Length (Self : Godot.Vector4) return Long_Float is
     (Long_Float (Math.Sqrt (Self.X * Self.X + Self.Y * Self.Y + Self.Z * Self.Z + Self.W * Self.W)));

   function Length_Squared (Self : Godot.Vector4) return Long_Float is
     (Long_Float (Self.X * Self.X + Self.Y * Self.Y + Self.Z * Self.Z + Self.W * Self.W));

   function Normalized (Self : Godot.Vector4) return Godot.Vector4 is
     (Math.Normalized (Self));

   function Is_Normalized (Self : Godot.Vector4) return Boolean is
     (Math.Is_Equal_Approx (Self.X * Self.X + Self.Y * Self.Y + Self.Z * Self.Z + Self.W * Self.W, 1.0,
       Math.UNIT_EPSILON));

   function Is_Equal_Approx (Self : Godot.Vector4; To : Godot.Vector4) return Boolean is
     (Math.Is_Equal_Approx (Self.X, To.X) and then Math.Is_Equal_Approx (Self.Y, To.Y)
       and then Math.Is_Equal_Approx (Self.Z, To.Z) and then Math.Is_Equal_Approx (Self.W, To.W));

   function Is_Zero_Approx (Self : Godot.Vector4) return Boolean is
     (Math.Is_Zero_Approx (Self.X) and then Math.Is_Zero_Approx (Self.Y)
       and then Math.Is_Zero_Approx (Self.Z) and then Math.Is_Zero_Approx (Self.W));

   function Is_Finite (Self : Godot.Vector4) return Boolean is
     (Math.Is_Finite (Self.X) and then Math.Is_Finite (Self.Y) and then Math.Is_Finite (Self.Z)
       and then Math.Is_Finite (Self.W));

   function Inverse (Self : Godot.Vector4) return Godot.Vector4 is
     ((1.0 / Self.X, 1.0 / Self.Y, 1.0 / Self.Z, 1.0 / Self.W));

   function Posmod (Self : Godot.Vector4; Mod_Value : Long_Float) return Godot.Vector4 is
      M : constant Float := Float (Mod_Value);
   begin
      return (Math.Fposmod (Self.X, M), Math.Fposmod (Self.Y, M), Math.Fposmod (Self.Z, M), Math.Fposmod (Self.W, M));
   end Posmod;

   function Posmodv (Self : Godot.Vector4; Modv : Godot.Vector4) return Godot.Vector4 is
     ((Math.Fposmod (Self.X, Modv.X), Math.Fposmod (Self.Y, Modv.Y), Math.Fposmod (Self.Z, Modv.Z),
       Math.Fposmod (Self.W, Modv.W)));

   function Lerp (Self : Godot.Vector4; To : Godot.Vector4; Weight : Long_Float) return Godot.Vector4 is
      W : constant Float := Float (Weight);
   begin
      return (Math.Lerp (Self.X, To.X, W), Math.Lerp (Self.Y, To.Y, W), Math.Lerp (Self.Z, To.Z, W),
        Math.Lerp (Self.W, To.W, W));
   end Lerp;

   function Abs_Value (Self : Godot.Vector4) return Godot.Vector4 is
     ((abs Self.X, abs Self.Y, abs Self.Z, abs Self.W));

   function Sign (Self : Godot.Vector4) return Godot.Vector4 is
     ((Math.Sign (Self.X), Math.Sign (Self.Y), Math.Sign (Self.Z), Math.Sign (Self.W)));

   function Floor (Self : Godot.Vector4) return Godot.Vector4 is
     ((Float'Floor (Self.X), Float'Floor (Self.Y), Float'Floor (Self.Z), Float'Floor (Self.W)));

   function Ceil (Self : Godot.Vector4) return Godot.Vector4 is
     ((Float'Ceiling (Self.X), Float'Ceiling (Self.Y), Float'Ceiling (Self.Z), Float'Ceiling (Self.W)));

   function Round (Self : Godot.Vector4) return Godot.Vector4 is
     ((Float'Rounding (Self.X), Float'Rounding (Self.Y), Float'Rounding (Self.Z), Float'Rounding (Self.W)));

   function Clamp (Self : Godot.Vector4; Min : Godot.Vector4; Max : Godot.Vector4) return Godot.Vector4 is
     ((Math.Clamp (Self.X, Min.X, Max.X), Math.Clamp (Self.Y, Min.Y, Max.Y), Math.Clamp (Self.Z, Min.Z, Max.Z),
       Math.Clamp (Self.W, Min.W, Max.W)));

   function Clampf (Self : Godot.Vector4; Min : Long_Float; Max : Long_Float) return Godot.Vector4 is
      Low : constant Float := Float (Min);
      High : constant Float := Float (Max);
   begin
      return (Math.Clamp (Self.X, Low, High), Math.Clamp (Self.Y, Low, High), Math.Clamp (Self.Z, Low, High),
        Math.Clamp (Self.W, Low, High));
   end Clampf;

   function Snapped (Self : Godot.Vector4; Step : Godot.Vector4) return Godot.Vector4 is
     ((Math.Snapped (Self.X, Step.X), Math.Snapped (Self.Y, Step.Y), Math.Snapped (Self.Z, Step.Z),
       Math.Snapped (Self.W, Step.W)));

   function Snappedf (Self : Godot.Vector4; Step : Long_Float) return Godot.Vector4 is
     ((Math.Snapped (Self.X, Float (Step)), Math.Snapped (Self.Y, Float (Step)), Math.Snapped (Self.Z, Float (Step)),
       Math.Snapped (Self.W, Float (Step))));

   function Min (Self : Godot.Vector4; With_Value : Godot.Vector4) return Godot.Vector4 is
     ((Math.Min (Self.X, With_Value.X), Math.Min (Self.Y, With_Value.Y), Math.Min (Self.Z, With_Value.Z),
       Math.Min (Self.W, With_Value.W)));

   function Minf (Self : Godot.Vector4; With_Value : Long_Float) return Godot.Vector4 is
      S : constant Float := Float (With_Value);
   begin
      return (Math.Min (Self.X, S), Math.Min (Self.Y, S), Math.Min (Self.Z, S), Math.Min (Self.W, S));
   end Minf;

   function Max (Self : Godot.Vector4; With_Value : Godot.Vector4) return Godot.Vector4 is
     ((Math.Max (Self.X, With_Value.X), Math.Max (Self.Y, With_Value.Y), Math.Max (Self.Z, With_Value.Z),
       Math.Max (Self.W, With_Value.W)));

   function Maxf (Self : Godot.Vector4; With_Value : Long_Float) return Godot.Vector4 is
      S : constant Float := Float (With_Value);
   begin
      return (Math.Max (Self.X, S), Math.Max (Self.Y, S), Math.Max (Self.Z, S), Math.Max (Self.W, S));
   end Maxf;

   function Distance_To (Self : Godot.Vector4; To : Godot.Vector4) return Long_Float is
     (Long_Float (Math.Sqrt ((To.X - Self.X) * (To.X - Self.X) + (To.Y - Self.Y) * (To.Y - Self.Y)
       + (To.Z - Self.Z) * (To.Z - Self.Z) + (To.W - Self.W) * (To.W - Self.W))));

   function Distance_Squared_To (Self : Godot.Vector4; To : Godot.Vector4) return Long_Float is
     (Long_Float ((To.X - Self.X) * (To.X - Self.X) + (To.Y - Self.Y) * (To.Y - Self.Y)
       + (To.Z - Self.Z) * (To.Z - Self.Z) + (To.W - Self.W) * (To.W - Self.W)));

   function Direction_To (Self : Godot.Vector4; To : Godot.Vector4) return Godot.Vector4 is
     (Math.Normalized (Godot.Vector4'(To.X - Self.X, To.Y - Self.Y, To.Z - Self.Z, To.W - Self.W)));

   function Dot (Self : Godot.Vector4; With_Value : Godot.Vector4) return Long_Float is
     (Long_Float (Self.X * With_Value.X + Self.Y * With_Value.Y + Self.Z * With_Value.Z + Self.W * With_Value.W));

   function To_Vector4 (From : Godot.Vector4i) return Godot.Vector4 is
     ((Float (From.X), Float (From.Y), Float (From.Z), Float (From.W)));

   --  Vector2i

   function "-" (Left : Godot.Vector2i) return Godot.Vector2i is
     ((-Left.X, -Left.Y));

   function "+" (Left : Godot.Vector2i) return Godot.Vector2i is
     (Left);

   function "*" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i is
      S : constant Integer := Integer (Right);
   begin
      return (Left.X * S, Left.Y * S);
   end "*";

   function "/" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i is
      S : constant Integer := Integer (Right);
   begin
      return (Left.X / S, Left.Y / S);
   end "/";

   function "rem" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i is
      S : constant Integer := Integer (Right);
   begin
      return (Left.X rem S, Left.Y rem S);
   end "rem";

   function "*" (Left : Godot.Vector2i; Right : Long_Float) return Godot.Vector2 is
      S : constant Float := Float (Right);
   begin
      return (Float (Left.X) * S, Float (Left.Y) * S);
   end "*";

   function "/" (Left : Godot.Vector2i; Right : Long_Float) return Godot.Vector2 is
      S : constant Float := Float (Right);
   begin
      return (Float (Left.X) / S, Float (Left.Y) / S);
   end "/";

   function "<" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean is
     ((if Left.X = Right.X then Left.Y < Right.Y else Left.X < Right.X));

   function "<=" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean is
     ((if Left.X = Right.X then Left.Y <= Right.Y else Left.X < Right.X));

   function ">" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean is
     ((if Left.X = Right.X then Left.Y > Right.Y else Left.X > Right.X));

   function ">=" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean is
     ((if Left.X = Right.X then Left.Y >= Right.Y else Left.X > Right.X));

   function "+" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
     ((Left.X + Right.X, Left.Y + Right.Y));

   function "-" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
     ((Left.X - Right.X, Left.Y - Right.Y));

   function "*" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
     ((Left.X * Right.X, Left.Y * Right.Y));

   function "/" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
     ((Left.X / Right.X, Left.Y / Right.Y));

   function "rem" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
     ((Left.X rem Right.X, Left.Y rem Right.Y));

   function Length_Squared (Self : Godot.Vector2i) return Long_Long_Integer is
     (Long_Long_Integer (Self.X) * Long_Long_Integer (Self.X)
       + Long_Long_Integer (Self.Y) * Long_Long_Integer (Self.Y));

   function Length (Self : Godot.Vector2i) return Long_Float is
     (Math.Sqrt (Long_Float (Long_Long_Integer (Self.X) * Long_Long_Integer (Self.X)
       + Long_Long_Integer (Self.Y) * Long_Long_Integer (Self.Y))));

   function Distance_Squared_To (Self : Godot.Vector2i; To : Godot.Vector2i) return Long_Long_Integer is
     (Long_Long_Integer (To.X - Self.X) * Long_Long_Integer (To.X - Self.X)
       + Long_Long_Integer (To.Y - Self.Y) * Long_Long_Integer (To.Y - Self.Y));

   function Distance_To (Self : Godot.Vector2i; To : Godot.Vector2i) return Long_Float is
     (Math.Sqrt (Long_Float (Long_Long_Integer (To.X - Self.X) * Long_Long_Integer (To.X - Self.X)
       + Long_Long_Integer (To.Y - Self.Y) * Long_Long_Integer (To.Y - Self.Y))));

   function Sign (Self : Godot.Vector2i) return Godot.Vector2i is
     ((Integer (Math.Sign (Float (Self.X))), Integer (Math.Sign (Float (Self.Y)))));

   function Abs_Value (Self : Godot.Vector2i) return Godot.Vector2i is
     ((abs Self.X, abs Self.Y));

   function Clamp (Self : Godot.Vector2i; Min : Godot.Vector2i; Max : Godot.Vector2i) return Godot.Vector2i is
     ((Math.Clamp (Self.X, Min.X, Max.X), Math.Clamp (Self.Y, Min.Y, Max.Y)));

   function Clampi (Self : Godot.Vector2i; Min : Long_Long_Integer; Max : Long_Long_Integer) return Godot.Vector2i is
      Low : constant Integer := Integer (Min);
      High : constant Integer := Integer (Max);
   begin
      return (Math.Clamp (Self.X, Low, High), Math.Clamp (Self.Y, Low, High));
   end Clampi;

   function Snapped (Self : Godot.Vector2i; Step : Godot.Vector2i) return Godot.Vector2i is
     ((Math.Snapped (Self.X, Step.X), Math.Snapped (Self.Y, Step.Y)));

   function Snappedi (Self : Godot.Vector2i; Step : Long_Long_Integer) return Godot.Vector2i is
      S : constant Integer := Integer (Step);
   begin
      return (Math.Snapped (Self.X, S), Math.Snapped (Self.Y, S));
   end Snappedi;

   function Min (Self : Godot.Vector2i; With_Value : Godot.Vector2i) return Godot.Vector2i is
     ((Integer'Min (Self.X, With_Value.X), Integer'Min (Self.Y, With_Value.Y)));

   function Mini (Self : Godot.Vector2i; With_Value : Long_Long_Integer) return Godot.Vector2i is
      S : constant Integer := Integer (With_Value);
   begin
      return (Integer'Min (Self.X, S), Integer'Min (Self.Y, S));
   end Mini;

   function Max (Self : Godot.Vector2i; With_Value : Godot.Vector2i) return Godot.Vector2i is
     ((Integer'Max (Self.X, With_Value.X), Integer'Max (Self.Y, With_Value.Y)));

   function Maxi (Self : Godot.Vector2i; With_Value : Long_Long_Integer) return Godot.Vector2i is
      S : constant Integer := Integer (With_Value);
   begin
      return (Integer'Max (Self.X, S), Integer'Max (Self.Y, S));
   end Maxi;

   function To_Vector2i (From : Godot.Vector2) return Godot.Vector2i is
     ((Integer (Float'Truncation (From.X)), Integer (Float'Truncation (From.Y))));

   --  Vector3i

   function "-" (Left : Godot.Vector3i) return Godot.Vector3i is
     ((-Left.X, -Left.Y, -Left.Z));

   function "+" (Left : Godot.Vector3i) return Godot.Vector3i is
     (Left);

   function "*" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i is
      S : constant Integer := Integer (Right);
   begin
      return (Left.X * S, Left.Y * S, Left.Z * S);
   end "*";

   function "/" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i is
      S : constant Integer := Integer (Right);
   begin
      return (Left.X / S, Left.Y / S, Left.Z / S);
   end "/";

   function "rem" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i is
      S : constant Integer := Integer (Right);
   begin
      return (Left.X rem S, Left.Y rem S, Left.Z rem S);
   end "rem";

   function "*" (Left : Godot.Vector3i; Right : Long_Float) return Godot.Vector3 is
      S : constant Float := Float (Right);
   begin
      return (Float (Left.X) * S, Float (Left.Y) * S, Float (Left.Z) * S);
   end "*";

   function "/" (Left : Godot.Vector3i; Right : Long_Float) return Godot.Vector3 is
      S : constant Float := Float (Right);
   begin
      return (Float (Left.X) / S, Float (Left.Y) / S, Float (Left.Z) / S);
   end "/";

   function "<" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then Left.Z < Right.Z else Left.Y < Right.Y)
       else Left.X < Right.X));

   function "<=" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then Left.Z <= Right.Z else Left.Y < Right.Y)
       else Left.X < Right.X));

   function ">" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then Left.Z > Right.Z else Left.Y > Right.Y)
       else Left.X > Right.X));

   function ">=" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then Left.Z >= Right.Z else Left.Y > Right.Y)
       else Left.X > Right.X));

   function "+" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
     ((Left.X + Right.X, Left.Y + Right.Y, Left.Z + Right.Z));

   function "-" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
     ((Left.X - Right.X, Left.Y - Right.Y, Left.Z - Right.Z));

   function "*" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
     ((Left.X * Right.X, Left.Y * Right.Y, Left.Z * Right.Z));

   function "/" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
     ((Left.X / Right.X, Left.Y / Right.Y, Left.Z / Right.Z));

   function "rem" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
     ((Left.X rem Right.X, Left.Y rem Right.Y, Left.Z rem Right.Z));

   function Length_Squared (Self : Godot.Vector3i) return Long_Long_Integer is
     (Long_Long_Integer (Self.X) * Long_Long_Integer (Self.X)
       + Long_Long_Integer (Self.Y) * Long_Long_Integer (Self.Y)
       + Long_Long_Integer (Self.Z) * Long_Long_Integer (Self.Z));

   function Length (Self : Godot.Vector3i) return Long_Float is
     (Math.Sqrt (Long_Float (Long_Long_Integer (Self.X) * Long_Long_Integer (Self.X)
       + Long_Long_Integer (Self.Y) * Long_Long_Integer (Self.Y)
       + Long_Long_Integer (Self.Z) * Long_Long_Integer (Self.Z))));

   function Distance_Squared_To (Self : Godot.Vector3i; To : Godot.Vector3i) return Long_Long_Integer is
     (Long_Long_Integer (To.X - Self.X) * Long_Long_Integer (To.X - Self.X)
       + Long_Long_Integer (To.Y - Self.Y) * Long_Long_Integer (To.Y - Self.Y)
       + Long_Long_Integer (To.Z - Self.Z) * Long_Long_Integer (To.Z - Self.Z));

   function Distance_To (Self : Godot.Vector3i; To : Godot.Vector3i) return Long_Float is
     (Math.Sqrt (Long_Float (Long_Long_Integer (To.X - Self.X) * Long_Long_Integer (To.X - Self.X)
       + Long_Long_Integer (To.Y - Self.Y) * Long_Long_Integer (To.Y - Self.Y)
       + Long_Long_Integer (To.Z - Self.Z) * Long_Long_Integer (To.Z - Self.Z))));

   function Sign (Self : Godot.Vector3i) return Godot.Vector3i is
     ((Integer (Math.Sign (Float (Self.X))), Integer (Math.Sign (Float (Self.Y))),
       Integer (Math.Sign (Float (Self.Z)))));

   function Abs_Value (Self : Godot.Vector3i) return Godot.Vector3i is
     ((abs Self.X, abs Self.Y, abs Self.Z));

   function Clamp (Self : Godot.Vector3i; Min : Godot.Vector3i; Max : Godot.Vector3i) return Godot.Vector3i is
     ((Math.Clamp (Self.X, Min.X, Max.X), Math.Clamp (Self.Y, Min.Y, Max.Y), Math.Clamp (Self.Z, Min.Z, Max.Z)));

   function Clampi (Self : Godot.Vector3i; Min : Long_Long_Integer; Max : Long_Long_Integer) return Godot.Vector3i is
      Low : constant Integer := Integer (Min);
      High : constant Integer := Integer (Max);
   begin
      return (Math.Clamp (Self.X, Low, High), Math.Clamp (Self.Y, Low, High), Math.Clamp (Self.Z, Low, High));
   end Clampi;

   function Snapped (Self : Godot.Vector3i; Step : Godot.Vector3i) return Godot.Vector3i is
     ((Math.Snapped (Self.X, Step.X), Math.Snapped (Self.Y, Step.Y), Math.Snapped (Self.Z, Step.Z)));

   function Snappedi (Self : Godot.Vector3i; Step : Long_Long_Integer) return Godot.Vector3i is
      S : constant Integer := Integer (Step);
   begin
      return (Math.Snapped (Self.X, S), Math.Snapped (Self.Y, S), Math.Snapped (Self.Z, S));
   end Snappedi;

   function Min (Self : Godot.Vector3i; With_Value : Godot.Vector3i) return Godot.Vector3i is
     ((Integer'Min (Self.X, With_Value.X), Integer'Min (Self.Y, With_Value.Y), Integer'Min (Self.Z, With_Value.Z)));

   function Mini (Self : Godot.Vector3i; With_Value : Long_Long_Integer) return Godot.Vector3i is
      S : constant Integer := Integer (With_Value);
   begin
      return (Integer'Min (Self.X, S), Integer'Min (Self.Y, S), Integer'Min (Self.Z, S));
   end Mini;

   function Max (Self : Godot.Vector3i; With_Value : Godot.Vector3i) return Godot.Vector3i is
     ((Integer'Max (Self.X, With_Value.X), Integer'Max (Self.Y, With_Value.Y), Integer'Max (Self.Z, With_Value.Z)));

   function Maxi (Self : Godot.Vector3i; With_Value : Long_Long_Integer) return Godot.Vector3i is
      S : constant Integer := Integer (With_Value);
   begin
      return (Integer'Max (Self.X, S), Integer'Max (Self.Y, S), Integer'Max (Self.Z, S));
   end Maxi;

   function To_Vector3i (From : Godot.Vector3) return Godot.Vector3i is
     ((Integer (Float'Truncation (From.X)), Integer (Float'Truncation (From.Y)), Integer (Float'Truncation (From.Z))));

   --  Vector4i

   function "-" (Left : Godot.Vector4i) return Godot.Vector4i is
     ((-Left.X, -Left.Y, -Left.Z, -Left.W));

   function "+" (Left : Godot.Vector4i) return Godot.Vector4i is
     (Left);

   function "*" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i is
      S : constant Integer := Integer (Right);
   begin
      return (Left.X * S, Left.Y * S, Left.Z * S, Left.W * S);
   end "*";

   function "/" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i is
      S : constant Integer := Integer (Right);
   begin
      return (Left.X / S, Left.Y / S, Left.Z / S, Left.W / S);
   end "/";

   function "rem" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i is
      S : constant Integer := Integer (Right);
   begin
      return (Left.X rem S, Left.Y rem S, Left.Z rem S, Left.W rem S);
   end "rem";

   function "*" (Left : Godot.Vector4i; Right : Long_Float) return Godot.Vector4 is
      S : constant Float := Float (Right);
   begin
      return (Float (Left.X) * S, Float (Left.Y) * S, Float (Left.Z) * S, Float (Left.W) * S);
   end "*";

   function "/" (Left : Godot.Vector4i; Right : Long_Float) return Godot.Vector4 is
      S : constant Float := Float (Right);
   begin
      return (Float (Left.X) / S, Float (Left.Y) / S, Float (Left.Z) / S, Float (Left.W) / S);
   end "/";

   function "<" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then (if Left.Z = Right.Z then Left.W < Right.W
       else Left.Z < Right.Z) else Left.Y < Right.Y) else Left.X < Right.X));

   function "<=" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then (if Left.Z = Right.Z then Left.W <= Right.W
       else Left.Z < Right.Z) else Left.Y < Right.Y) else Left.X < Right.X));

   function ">" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then (if Left.Z = Right.Z then Left.W > Right.W
       else Left.Z > Right.Z) else Left.Y > Right.Y) else Left.X > Right.X));

   function ">=" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean is
     ((if Left.X = Right.X then (if Left.Y = Right.Y then (if Left.Z = Right.Z then Left.W >= Right.W
       else Left.Z > Right.Z) else Left.Y > Right.Y) else Left.X > Right.X));

   function "+" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
     ((Left.X + Right.X, Left.Y + Right.Y, Left.Z + Right.Z, Left.W + Right.W));

   function "-" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
     ((Left.X - Right.X, Left.Y - Right.Y, Left.Z - Right.Z, Left.W - Right.W));

   function "*" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
     ((Left.X * Right.X, Left.Y * Right.Y, Left.Z * Right.Z, Left.W * Right.W));

   function "/" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
     ((Left.X / Right.X, Left.Y / Right.Y, Left.Z / Right.Z, Left.W / Right.W));

   function "rem" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
     ((Left.X rem Right.X, Left.Y rem Right.Y, Left.Z rem Right.Z, Left.W rem Right.W));

   function Length_Squared (Self : Godot.Vector4i) return Long_Long_Integer is
     (Long_Long_Integer (Self.X) * Long_Long_Integer (Self.X)
       + Long_Long_Integer (Self.Y) * Long_Long_Integer (Self.Y)
       + Long_Long_Integer (Self.Z) * Long_Long_Integer (Self.Z)
       + Long_Long_Integer (Self.W) * Long_Long_Integer (Self.W));

   function Length (Self : Godot.Vector4i) return Long_Float is
     (Math.Sqrt (Long_Float (Long_Long_Integer (Self.X) * Long_Long_Integer (Self.X)
       + Long_Long_Integer (Self.Y) * Long_Long_Integer (Self.Y)
       + Long_Long_Integer (Self.Z) * Long_Long_Integer (Self.Z)
       + Long_Long_Integer (Self.W) * Long_Long_Integer (Self.W))));

   function Distance_Squared_To (Self : Godot.Vector4i; To : Godot.Vector4i) return Long_Long_Integer is
     (Long_Long_Integer (To.X - Self.X) * Long_Long_Integer (To.X - Self.X)
       + Long_Long_Integer (To.Y - Self.Y) * Long_Long_Integer (To.Y - Self.Y)
       + Long_Long_Integer (To.Z - Self.Z) * Long_Long_Integer (To.Z - Self.Z)
       + Long_Long_Integer (To.W - Self.W) * Long_Long_Integer (To.W - Self.W));

   function Distance_To (Self : Godot.Vector4i; To : Godot.Vector4i) return Long_Float is
     (Math.Sqrt (Long_Float (Long_Long_Integer (To.X - Self.X) * Long_Long_Integer (To.X - Self.X)
       + Long_Long_Integer (To.Y - Self.Y) * Long_Long_Integer (To.Y - Self.Y)
       + Long_Long_Integer (To.Z - Self.Z) * Long_Long_Integer (To.Z - Self.Z)
       + Long_Long_Integer (To.W - Self.W) * Long_Long_Integer (To.W - Self.W))));

   function Sign (Self : Godot.Vector4i) return Godot.Vector4i is
     ((Integer (Math.Sign (Float (Self.X))), Integer (Math.Sign (Float (Self.Y))),
       Integer (Math.Sign (Float (Self.Z))), Integer (Math.Sign (Float (Self.W)))));

   function Abs_Value (Self : Godot.Vector4i) return Godot.Vector4i is
     ((abs Self.X, abs Self.Y, abs Self.Z, abs Self.W));

   function Clamp (Self : Godot.Vector4i; Min : Godot.Vector4i; Max : Godot.Vector4i) return Godot.Vector4i is
     ((Math.Clamp (Self.X, Min.X, Max.X), Math.Clamp (Self.Y, Min.Y, Max.Y), Math.Clamp (Self.Z, Min.Z, Max.Z),
       Math.Clamp (Self.W, Min.W, Max.W)));

   function Clampi (Self : Godot.Vector4i; Min : Long_Long_Integer; Max : Long_Long_Integer) return Godot.Vector4i is
      Low : constant Integer := Integer (Min);
      High : constant Integer := Integer (Max);
   begin
      return (Math.Clamp (Self.X, Low, High), Math.Clamp (Self.Y, Low, High), Math.Clamp (Self.Z, Low, High),
        Math.Clamp (Self.W, Low, High));
   end Clampi;

   function Snapped (Self : Godot.Vector4i; Step : Godot.Vector4i) return Godot.Vector4i is
     ((Math.Snapped (Self.X, Step.X), Math.Snapped (Self.Y, Step.Y), Math.Snapped (Self.Z, Step.Z),
       Math.Snapped (Self.W, Step.W)));

   function Snappedi (Self : Godot.Vector4i; Step : Long_Long_Integer) return Godot.Vector4i is
      S : constant Integer := Integer (Step);
   begin
      return (Math.Snapped (Self.X, S), Math.Snapped (Self.Y, S), Math.Snapped (Self.Z, S), Math.Snapped (Self.W, S));
   end Snappedi;

   function Min (Self : Godot.Vector4i; With_Value : Godot.Vector4i) return Godot.Vector4i is
     ((Integer'Min (Self.X, With_Value.X), Integer'Min (Self.Y, With_Value.Y), Integer'Min (Self.Z, With_Value.Z),
       Integer'Min (Self.W, With_Value.W)));

   function Mini (Self : Godot.Vector4i; With_Value : Long_Long_Integer) return Godot.Vector4i is
      S : constant Integer := Integer (With_Value);
   begin
      return (Integer'Min (Self.X, S), Integer'Min (Self.Y, S), Integer'Min (Self.Z, S), Integer'Min (Self.W, S));
   end Mini;

   function Max (Self : Godot.Vector4i; With_Value : Godot.Vector4i) return Godot.Vector4i is
     ((Integer'Max (Self.X, With_Value.X), Integer'Max (Self.Y, With_Value.Y), Integer'Max (Self.Z, With_Value.Z),
       Integer'Max (Self.W, With_Value.W)));

   function Maxi (Self : Godot.Vector4i; With_Value : Long_Long_Integer) return Godot.Vector4i is
      S : constant Integer := Integer (With_Value);
   begin
      return (Integer'Max (Self.X, S), Integer'Max (Self.Y, S), Integer'Max (Self.Z, S), Integer'Max (Self.W, S));
   end Maxi;

   function To_Vector4i (From : Godot.Vector4) return Godot.Vector4i is
     ((Integer (Float'Truncation (From.X)), Integer (Float'Truncation (From.Y)), Integer (Float'Truncation (From.Z)),
       Integer (Float'Truncation (From.W))));

   --  Vector2, beyond the componentwise

   function Angle (Self : Godot.Vector2) return Long_Float is (Long_Float (Math.Atan2 (Self.Y, Self.X)));

   function Angle_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float is
     (Long_Float (Math.Atan2 (Self.X * To.Y - Self.Y * To.X, Math.Dot2 (Self, To))));

   function Angle_To_Point (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float is
     (Long_Float (Math.Atan2 (To.Y - Self.Y, To.X - Self.X)));

   function Limit_Length (Self : Godot.Vector2; Length : Long_Float := 1.0) return Godot.Vector2 is
      L     : constant Float := Math.Sqrt (Self.X * Self.X + Self.Y * Self.Y);
      Limit : constant Float := Float (Length);
   begin
      if L > 0.0 and then Limit < L then
         return ((Self.X / L) * Limit, (Self.Y / L) * Limit);
      end if;
      return Self;
   end Limit_Length;

   function Project (Self : Godot.Vector2; B : Godot.Vector2) return Godot.Vector2 is
      S : constant Float := Math.Dot2 (Self, B) / (B.X * B.X + B.Y * B.Y);
   begin
      return (B.X * S, B.Y * S);
   end Project;

   function Rotated (Self : Godot.Vector2; Angle : Long_Float) return Godot.Vector2 is
      Sine   : constant Float := Math.Sin (Float (Angle));
      Cosine : constant Float := Math.Cos (Float (Angle));
   begin
      return (Self.X * Cosine - Self.Y * Sine, Self.X * Sine + Self.Y * Cosine);
   end Rotated;

   function Slerp (Self : Godot.Vector2; To : Godot.Vector2; Weight : Long_Float) return Godot.Vector2 is
      W        : constant Float := Float (Weight);
      Start_Sq : constant Float := Self.X * Self.X + Self.Y * Self.Y;
      End_Sq   : constant Float := To.X * To.X + To.Y * To.Y;
   begin
      if Start_Sq = 0.0 or else End_Sq = 0.0 then
         return (Math.Lerp (Self.X, To.X, W), Math.Lerp (Self.Y, To.Y, W));
      end if;
      declare
         Start_Length  : constant Float := Math.Sqrt (Start_Sq);
         Result_Length : constant Float := Math.Lerp (Start_Length, Math.Sqrt (End_Sq), W);
         Angle         : constant Float := Math.Atan2 (Self.X * To.Y - Self.Y * To.X, Math.Dot2 (Self, To));
         Turned        : constant Godot.Vector2 := Rotated (Self, Long_Float (Angle * W));
         S             : constant Float := Result_Length / Start_Length;
      begin
         return (Turned.X * S, Turned.Y * S);
      end;
   end Slerp;

   function Max_Axis_Index (Self : Godot.Vector2) return Long_Long_Integer is (if Self.X < Self.Y then 1 else 0);

   function Min_Axis_Index (Self : Godot.Vector2) return Long_Long_Integer is (if Self.X < Self.Y then 0 else 1);

   function Move_Toward (Self : Godot.Vector2; To : Godot.Vector2; Delta_Value : Long_Float) return Godot.Vector2 is
      D   : constant Float := Float (Delta_Value);
      VD  : constant Godot.Vector2 := (To.X - Self.X, To.Y - Self.Y);
      Len : constant Float := Math.Sqrt (VD.X * VD.X + VD.Y * VD.Y);
   begin
      if Len <= D or else Len < Math.CMP_EPSILON then
         return To;
      end if;
      return (Self.X + (VD.X / Len) * D, Self.Y + (VD.Y / Len) * D);
   end Move_Toward;

   function Orthogonal (Self : Godot.Vector2) return Godot.Vector2 is ((Self.Y, -Self.X));

   function Aspect (Self : Godot.Vector2) return Long_Float is (Long_Float (Self.X / Self.Y));

   function Slide (Self : Godot.Vector2; N : Godot.Vector2) return Godot.Vector2 is
      D : constant Float := Math.Dot2 (Self, N);
   begin
      return (Self.X - N.X * D, Self.Y - N.Y * D);
   end Slide;

   function Reflect (Self : Godot.Vector2; Line : Godot.Vector2) return Godot.Vector2 is
      D : constant Float := Math.Dot2 (Self, Line);
   begin
      return ((2.0 * Line.X) * D - Self.X, (2.0 * Line.Y) * D - Self.Y);
   end Reflect;

   function Bounce (Self : Godot.Vector2; N : Godot.Vector2) return Godot.Vector2 is
      R : constant Godot.Vector2 := Reflect (Self, N);
   begin
      return (-R.X, -R.Y);
   end Bounce;

   function Cross (Self : Godot.Vector2; With_Value : Godot.Vector2) return Long_Float is
     (Long_Float (Self.X * With_Value.Y - Self.Y * With_Value.X));

   function From_Angle (Angle : Long_Float) return Godot.Vector2 is
     ((Math.Cos (Float (Angle)), Math.Sin (Float (Angle))));

   function "*" (Left : Godot.Vector2; Right : Godot.Transform2D) return Godot.Vector2 is
      V : constant Godot.Vector2 := (Left.X - Right.Origin.X, Left.Y - Right.Origin.Y);
   begin
      return (Math.Dot2 (Right.X, V), Math.Dot2 (Right.Y, V));
   end "*";

   --  Vector2i, Vector3i and Vector4i, beyond the componentwise

   function Aspect (Self : Godot.Vector2i) return Long_Float is (Long_Float (Float (Self.X) / Float (Self.Y)));

   function Max_Axis_Index (Self : Godot.Vector2i) return Long_Long_Integer is (if Self.X < Self.Y then 1 else 0);

   function Min_Axis_Index (Self : Godot.Vector2i) return Long_Long_Integer is (if Self.X < Self.Y then 0 else 1);

   function Min_Axis_Index (Self : Godot.Vector3i) return Long_Long_Integer is
     (if Self.X < Self.Y then (if Self.X < Self.Z then 0 else 2) else (if Self.Y < Self.Z then 1 else 2));

   function Max_Axis_Index (Self : Godot.Vector3i) return Long_Long_Integer is
     (if Self.X < Self.Y then (if Self.Y < Self.Z then 2 else 1) else (if Self.X < Self.Z then 2 else 0));

   function Min_Axis_Index (Self : Godot.Vector4i) return Long_Long_Integer is
      Values : constant array (Long_Long_Integer range 0 .. 3) of Integer := [Self.X, Self.Y, Self.Z, Self.W];
      Index  : Long_Long_Integer := 0;
   begin
      for I in 1 .. Long_Long_Integer'(3) loop
         if Values (I) <= Values (Index) then
            Index := I;
         end if;
      end loop;
      return Index;
   end Min_Axis_Index;

   function Max_Axis_Index (Self : Godot.Vector4i) return Long_Long_Integer is
      Values : constant array (Long_Long_Integer range 0 .. 3) of Integer := [Self.X, Self.Y, Self.Z, Self.W];
      Index  : Long_Long_Integer := 0;
   begin
      for I in 1 .. Long_Long_Integer'(3) loop
         if Values (I) > Values (Index) then
            Index := I;
         end if;
      end loop;
      return Index;
   end Max_Axis_Index;

   --  Vector3, beyond the componentwise

   function Min_Axis_Index (Self : Godot.Vector3) return Long_Long_Integer is
     (if Self.X < Self.Y then (if Self.X < Self.Z then 0 else 2) else (if Self.Y < Self.Z then 1 else 2));

   function Max_Axis_Index (Self : Godot.Vector3) return Long_Long_Integer is
     (if Self.X < Self.Y then (if Self.Y < Self.Z then 2 else 1) else (if Self.X < Self.Z then 2 else 0));

   function Angle_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float is
     (Long_Float (Math.Atan2 (Math.Length3 (Math.Cross3 (Self, To)), Math.Dot3 (Self, To))));

   function Signed_Angle_To (Self : Godot.Vector3; To : Godot.Vector3; Axis : Godot.Vector3) return Long_Float is
      Cross_To : constant Godot.Vector3 := Math.Cross3 (Self, To);
      Unsigned : constant Float := Math.Atan2 (Math.Length3 (Cross_To), Math.Dot3 (Self, To));
   begin
      return Long_Float (if Math.Dot3 (Cross_To, Axis) < 0.0 then -Unsigned else Unsigned);
   end Signed_Angle_To;

   function Limit_Length (Self : Godot.Vector3; Length : Long_Float := 1.0) return Godot.Vector3 is
      L     : constant Float := Math.Length3 (Self);
      Limit : constant Float := Float (Length);
   begin
      if L > 0.0 and then Limit < L then
         return ((Self.X / L) * Limit, (Self.Y / L) * Limit, (Self.Z / L) * Limit);
      end if;
      return Self;
   end Limit_Length;

   function Rotated (Self : Godot.Vector3; Axis : Godot.Vector3; Angle : Long_Float) return Godot.Vector3 is
     (Math.Xform (Math.Axis_Angle (Axis, Float (Angle)), Self));

   function Slerp (Self : Godot.Vector3; To : Godot.Vector3; Weight : Long_Float) return Godot.Vector3 is
      W        : constant Float := Float (Weight);
      Start_Sq : constant Float := Math.Dot3 (Self, Self);
      End_Sq   : constant Float := Math.Dot3 (To, To);
      Axis     : Godot.Vector3 := Math.Cross3 (Self, To);
      Axis_Sq  : constant Float := Math.Dot3 (Axis, Axis);
   begin
      if Start_Sq = 0.0 or else End_Sq = 0.0 or else Axis_Sq = 0.0 then
         return (Math.Lerp (Self.X, To.X, W), Math.Lerp (Self.Y, To.Y, W), Math.Lerp (Self.Z, To.Z, W));
      end if;
      declare
         Axis_Length   : constant Float := Math.Sqrt (Axis_Sq);
         Start_Length  : constant Float := Math.Sqrt (Start_Sq);
         Result_Length : constant Float := Math.Lerp (Start_Length, Math.Sqrt (End_Sq), W);
         Angle         : constant Float := Math.Atan2 (Axis_Length, Math.Dot3 (Self, To));
      begin
         Axis := (Axis.X / Axis_Length, Axis.Y / Axis_Length, Axis.Z / Axis_Length);
         return Math.Scale3 (Math.Xform (Math.Axis_Angle (Axis, Angle * W), Self), Result_Length / Start_Length);
      end;
   end Slerp;

   function Move_Toward (Self : Godot.Vector3; To : Godot.Vector3; Delta_Value : Long_Float) return Godot.Vector3 is
      D   : constant Float := Float (Delta_Value);
      VD  : constant Godot.Vector3 := (To.X - Self.X, To.Y - Self.Y, To.Z - Self.Z);
      Len : constant Float := Math.Length3 (VD);
   begin
      if Len <= D or else Len < Math.CMP_EPSILON then
         return To;
      end if;
      return (Self.X + (VD.X / Len) * D, Self.Y + (VD.Y / Len) * D, Self.Z + (VD.Z / Len) * D);
   end Move_Toward;

   function Cross (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3 is
     (Math.Cross3 (Self, With_Value));

   function Outer (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Basis is
     (Math.Scale3 (With_Value, Self.X), Math.Scale3 (With_Value, Self.Y), Math.Scale3 (With_Value, Self.Z));

   function Project (Self : Godot.Vector3; B : Godot.Vector3) return Godot.Vector3 is
     (Math.Scale3 (B, Math.Dot3 (Self, B) / Math.Dot3 (B, B)));

   function Slide (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3 is
     (Self - Math.Scale3 (N, Math.Dot3 (Self, N)));

   function Reflect (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3 is
     (Math.Scale3 (Math.Scale3 (N, 2.0), Math.Dot3 (Self, N)) - Self);

   function Bounce (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3 is
     (Self - Math.Scale3 (Math.Scale3 (N, 2.0), Math.Dot3 (Self, N)));

   function "*" (Left : Godot.Vector3; Right : Godot.Quaternion) return Godot.Vector3 is
     (Math.Xform (Godot.Quaternion'(-Right.X, -Right.Y, -Right.Z, Right.W), Left));

   function "*" (Left : Godot.Vector3; Right : Godot.Basis) return Godot.Vector3 is (Math.Xform_Inv (Right, Left));

   function "*" (Left : Godot.Vector3; Right : Godot.Transform3D) return Godot.Vector3 is
     (Math.Xform_Inv (Right.Basis, Left - Right.Origin));

   --  Vector4, beyond the componentwise

   function Min_Axis_Index (Self : Godot.Vector4) return Long_Long_Integer is
      Values : constant array (Long_Long_Integer range 0 .. 3) of Float := [Self.X, Self.Y, Self.Z, Self.W];
      Index  : Long_Long_Integer := 0;
   begin
      for I in 1 .. Long_Long_Integer'(3) loop
         if Values (I) <= Values (Index) then
            Index := I;
         end if;
      end loop;
      return Index;
   end Min_Axis_Index;

   function Max_Axis_Index (Self : Godot.Vector4) return Long_Long_Integer is
      Values : constant array (Long_Long_Integer range 0 .. 3) of Float := [Self.X, Self.Y, Self.Z, Self.W];
      Index  : Long_Long_Integer := 0;
   begin
      for I in 1 .. Long_Long_Integer'(3) loop
         if Values (I) > Values (Index) then
            Index := I;
         end if;
      end loop;
      return Index;
   end Max_Axis_Index;

   --  Quaternion

   function To_Quaternion (From : Godot.Basis) return Godot.Quaternion is (Math.To_Quaternion (From));

   function To_Quaternion (Axis : Godot.Vector3; Angle : Long_Float) return Godot.Quaternion is
      D : constant Float := Math.Length3 (Axis);
   begin
      if D = 0.0 then
         return (0.0, 0.0, 0.0, 0.0);
      end if;
      declare
         S : constant Float := Math.Sin (Float (Angle) * 0.5) / D;
      begin
         return (Axis.X * S, Axis.Y * S, Axis.Z * S, Math.Cos (Float (Angle) * 0.5));
      end;
   end To_Quaternion;

   function Length (Self : Godot.Quaternion) return Long_Float is (Long_Float (Math.Sqrt (Math.Dot4 (Self, Self))));

   function Length_Squared (Self : Godot.Quaternion) return Long_Float is (Long_Float (Math.Dot4 (Self, Self)));

   function Normalized (Self : Godot.Quaternion) return Godot.Quaternion is (Math.Normalized (Self));

   function Is_Normalized (Self : Godot.Quaternion) return Boolean is
     (Math.Is_Equal_Approx (Math.Dot4 (Self, Self), 1.0, Math.UNIT_EPSILON));

   function Is_Equal_Approx (Self : Godot.Quaternion; To : Godot.Quaternion) return Boolean is
     (Math.Is_Equal_Approx (Self.X, To.X) and then Math.Is_Equal_Approx (Self.Y, To.Y)
      and then Math.Is_Equal_Approx (Self.Z, To.Z) and then Math.Is_Equal_Approx (Self.W, To.W));

   function Is_Finite (Self : Godot.Quaternion) return Boolean is
     (Math.Is_Finite (Self.X) and then Math.Is_Finite (Self.Y) and then Math.Is_Finite (Self.Z)
      and then Math.Is_Finite (Self.W));

   function Inverse (Self : Godot.Quaternion) return Godot.Quaternion is ((-Self.X, -Self.Y, -Self.Z, Self.W));

   function Angle_To (Self : Godot.Quaternion; To : Godot.Quaternion) return Long_Float is
      D : constant Float := Math.Dot4 (Self, To);
   begin
      return Long_Float (Math.Acos (D * D * 2.0 - 1.0));
   end Angle_To;

   function Dot (Self : Godot.Quaternion; With_Value : Godot.Quaternion) return Long_Float is
     (Long_Float (Math.Dot4 (Self, With_Value)));

   function Slerp (Self : Godot.Quaternion; To : Godot.Quaternion; Weight : Long_Float) return Godot.Quaternion is
     (Math.Slerp (Self, To, Float (Weight)));

   function Get_Euler (Self : Godot.Quaternion; Order : Long_Long_Integer := 2) return Godot.Vector3 is
     (Math.Euler (Math.From_Quaternion (Self), Order));

   function From_Euler (Euler : Godot.Vector3) return Godot.Quaternion is
      Cos_A1 : constant Float := Math.Cos (Euler.Y * 0.5);
      Sin_A1 : constant Float := Math.Sin (Euler.Y * 0.5);
      Cos_A2 : constant Float := Math.Cos (Euler.X * 0.5);
      Sin_A2 : constant Float := Math.Sin (Euler.X * 0.5);
      Cos_A3 : constant Float := Math.Cos (Euler.Z * 0.5);
      Sin_A3 : constant Float := Math.Sin (Euler.Z * 0.5);
   begin
      return (Sin_A1 * Cos_A2 * Sin_A3 + Cos_A1 * Sin_A2 * Cos_A3,
              Sin_A1 * Cos_A2 * Cos_A3 - Cos_A1 * Sin_A2 * Sin_A3,
              -Sin_A1 * Sin_A2 * Cos_A3 + Cos_A1 * Cos_A2 * Sin_A3,
              Sin_A1 * Sin_A2 * Sin_A3 + Cos_A1 * Cos_A2 * Cos_A3);
   end From_Euler;

   function Get_Axis (Self : Godot.Quaternion) return Godot.Vector3 is
   begin
      if abs Self.W > 1.0 - Math.CMP_EPSILON then
         return (Self.X, Self.Y, Self.Z);
      end if;
      declare
         R : constant Float := 1.0 / Math.Sqrt (1.0 - Self.W * Self.W);
      begin
         return (Self.X * R, Self.Y * R, Self.Z * R);
      end;
   end Get_Axis;

   function Get_Angle (Self : Godot.Quaternion) return Long_Float is (Long_Float (2.0 * Math.Acos (Self.W)));

   function "-" (Left : Godot.Quaternion) return Godot.Quaternion is ((-Left.X, -Left.Y, -Left.Z, -Left.W));

   function "+" (Left : Godot.Quaternion) return Godot.Quaternion is (Left);

   function "*" (Left : Godot.Quaternion; Right : Long_Long_Integer) return Godot.Quaternion is
      S : constant Float := Float (Right);
   begin
      return (Left.X * S, Left.Y * S, Left.Z * S, Left.W * S);
   end "*";

   function "/" (Left : Godot.Quaternion; Right : Long_Long_Integer) return Godot.Quaternion is
      S : constant Float := 1.0 / Float (Right);
   begin
      return (Left.X * S, Left.Y * S, Left.Z * S, Left.W * S);
   end "/";

   function "*" (Left : Godot.Quaternion; Right : Long_Float) return Godot.Quaternion is
      S : constant Float := Float (Right);
   begin
      return (Left.X * S, Left.Y * S, Left.Z * S, Left.W * S);
   end "*";

   function "/" (Left : Godot.Quaternion; Right : Long_Float) return Godot.Quaternion is
      S : constant Float := 1.0 / Float (Right);
   begin
      return (Left.X * S, Left.Y * S, Left.Z * S, Left.W * S);
   end "/";

   function "*" (Left : Godot.Quaternion; Right : Godot.Vector3) return Godot.Vector3 is (Math.Xform (Left, Right));

   function "+" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion is
     ((Left.X + Right.X, Left.Y + Right.Y, Left.Z + Right.Z, Left.W + Right.W));

   function "-" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion is
     ((Left.X - Right.X, Left.Y - Right.Y, Left.Z - Right.Z, Left.W - Right.W));

   function "*" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion is
     (Math.Multiply (Left, Right));

   --  Basis

   function To_Basis (From : Godot.Quaternion) return Godot.Basis is (Math.From_Quaternion (From));

   function To_Basis (Axis : Godot.Vector3; Angle : Long_Float) return Godot.Basis is
     (Math.Axis_Angle (Axis, Float (Angle)));

   function To_Basis (X_Axis : Godot.Vector3; Y_Axis : Godot.Vector3; Z_Axis : Godot.Vector3) return Godot.Basis is
     (Math.From_Columns (X_Axis, Y_Axis, Z_Axis));

   function Inverse (Self : Godot.Basis) return Godot.Basis is (Math.Inverse (Self));

   function Transposed (Self : Godot.Basis) return Godot.Basis is (Math.Transposed (Self));

   function Orthonormalized (Self : Godot.Basis) return Godot.Basis is (Math.Orthonormalized (Self));

   function Determinant (Self : Godot.Basis) return Long_Float is (Long_Float (Math.Determinant (Self)));

   function Rotated (Self : Godot.Basis; Axis : Godot.Vector3; Angle : Long_Float) return Godot.Basis is
     (Math.Multiply (Math.Axis_Angle (Axis, Float (Angle)), Self));

   function Scaled (Self : Godot.Basis; Scale : Godot.Vector3) return Godot.Basis is
     (Math.Scale3 (Self.Row_X, Scale.X), Math.Scale3 (Self.Row_Y, Scale.Y), Math.Scale3 (Self.Row_Z, Scale.Z));

   function Scaled_Local (Self : Godot.Basis; Scale : Godot.Vector3) return Godot.Basis is
     (Self.Row_X * Scale, Self.Row_Y * Scale, Self.Row_Z * Scale);

   function Get_Scale (Self : Godot.Basis) return Godot.Vector3 is (Math.Scale_Of (Self));

   function Get_Euler (Self : Godot.Basis; Order : Long_Long_Integer := 2) return Godot.Vector3 is
     (Math.Euler (Self, Order));

   function Tdotx (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float is
     (Long_Float (Self.Row_X.X * With_Value.X + Self.Row_Y.X * With_Value.Y + Self.Row_Z.X * With_Value.Z));

   function Tdoty (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float is
     (Long_Float (Self.Row_X.Y * With_Value.X + Self.Row_Y.Y * With_Value.Y + Self.Row_Z.Y * With_Value.Z));

   function Tdotz (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float is
     (Long_Float (Self.Row_X.Z * With_Value.X + Self.Row_Y.Z * With_Value.Y + Self.Row_Z.Z * With_Value.Z));

   function Slerp (Self : Godot.Basis; To : Godot.Basis; Weight : Long_Float) return Godot.Basis is
      W : constant Float := Float (Weight);
      B : constant Godot.Basis :=
        Math.From_Quaternion (Math.Slerp (Math.To_Quaternion (Self), Math.To_Quaternion (To), W));
   begin
      return (Math.Scale3 (B.Row_X, Math.Lerp (Math.Length3 (Self.Row_X), Math.Length3 (To.Row_X), W)),
              Math.Scale3 (B.Row_Y, Math.Lerp (Math.Length3 (Self.Row_Y), Math.Length3 (To.Row_Y), W)),
              Math.Scale3 (B.Row_Z, Math.Lerp (Math.Length3 (Self.Row_Z), Math.Length3 (To.Row_Z), W)));
   end Slerp;

   function Is_Conformal (Self : Godot.Basis) return Boolean is
      X : constant Godot.Vector3 := Math.Column (Self, 0);
      Y : constant Godot.Vector3 := Math.Column (Self, 1);
      Z : constant Godot.Vector3 := Math.Column (Self, 2);
      X_Squared : constant Float := Math.Dot3 (X, X);
   begin
      return Math.Is_Equal_Approx (X_Squared, Math.Dot3 (Y, Y))
        and then Math.Is_Equal_Approx (X_Squared, Math.Dot3 (Z, Z))
        and then Math.Is_Zero_Approx (Math.Dot3 (X, Y)) and then Math.Is_Zero_Approx (Math.Dot3 (X, Z))
        and then Math.Is_Zero_Approx (Math.Dot3 (Y, Z));
   end Is_Conformal;

   function Is_Equal_Approx (Self : Godot.Basis; B : Godot.Basis) return Boolean is
     (Is_Equal_Approx (Self.Row_X, B.Row_X) and then Is_Equal_Approx (Self.Row_Y, B.Row_Y) and then Is_Equal_Approx (Self.Row_Z, B.Row_Z));

   function Is_Finite (Self : Godot.Basis) return Boolean is
     (Is_Finite (Self.Row_X) and then Is_Finite (Self.Row_Y) and then Is_Finite (Self.Row_Z));

   function Is_Orthonormal (Self : Godot.Basis) return Boolean is
      X : constant Godot.Vector3 := Math.Column (Self, 0);
      Y : constant Godot.Vector3 := Math.Column (Self, 1);
      Z : constant Godot.Vector3 := Math.Column (Self, 2);
   begin
      return Math.Is_Equal_Approx (Math.Dot3 (X, X), 1.0) and then Math.Is_Equal_Approx (Math.Dot3 (Y, Y), 1.0)
        and then Math.Is_Equal_Approx (Math.Dot3 (Z, Z), 1.0) and then Math.Is_Zero_Approx (Math.Dot3 (X, Y))
        and then Math.Is_Zero_Approx (Math.Dot3 (X, Z)) and then Math.Is_Zero_Approx (Math.Dot3 (Y, Z));
   end Is_Orthonormal;

   function Get_Rotation_Quaternion (Self : Godot.Basis) return Godot.Quaternion is (Math.Rotation_Quaternion (Self));

   function Looking_At
     (Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) return Godot.Basis is
     (Math.Looking_At (Target, Up, Use_Model_Front));

   function From_Scale (Scale : Godot.Vector3) return Godot.Basis is (Math.Diagonal (Scale));

   function From_Euler (Euler : Godot.Vector3; Order : Long_Long_Integer := 2) return Godot.Basis is
     (Math.From_Euler (Euler, Order));

   function "*" (Left : Godot.Basis; Right : Long_Long_Integer) return Godot.Basis is
      S : constant Float := Float (Right);
   begin
      return (Math.Scale3 (Left.Row_X, S), Math.Scale3 (Left.Row_Y, S), Math.Scale3 (Left.Row_Z, S));
   end "*";

   function "/" (Left : Godot.Basis; Right : Long_Long_Integer) return Godot.Basis is
      S : constant Float := Float (Right);
   begin
      return (Left.Row_X / Long_Float (S), Left.Row_Y / Long_Float (S), Left.Row_Z / Long_Float (S));
   end "/";

   function "*" (Left : Godot.Basis; Right : Long_Float) return Godot.Basis is
      S : constant Float := Float (Right);
   begin
      return (Math.Scale3 (Left.Row_X, S), Math.Scale3 (Left.Row_Y, S), Math.Scale3 (Left.Row_Z, S));
   end "*";

   function "/" (Left : Godot.Basis; Right : Long_Float) return Godot.Basis is
     (Left.Row_X / Right, Left.Row_Y / Right, Left.Row_Z / Right);

   function "*" (Left : Godot.Basis; Right : Godot.Vector3) return Godot.Vector3 is (Math.Xform (Left, Right));

   function "*" (Left : Godot.Basis; Right : Godot.Basis) return Godot.Basis is (Math.Multiply (Left, Right));

   --  Transform2D

   function To_Transform2D (Rotation : Long_Float; Position : Godot.Vector2) return Godot.Transform2D is
     (Math.Rotation_2D (Float (Rotation), Position));

   function Inverse (Self : Godot.Transform2D) return Godot.Transform2D is
      Turned : constant Godot.Transform2D := ((Self.X.X, Self.Y.X), (Self.X.Y, Self.Y.Y), (0.0, 0.0));
      Back   : constant Godot.Vector2 := (-Self.Origin.X, -Self.Origin.Y);
   begin
      return (Turned.X, Turned.Y, (Math.Tdotx (Turned, Back), Math.Tdoty (Turned, Back)));
   end Inverse;

   function Affine_Inverse (Self : Godot.Transform2D) return Godot.Transform2D is
      Inverse_Det : constant Float := 1.0 / Math.Determinant (Self);
      Turned      : constant Godot.Transform2D :=
        ((Self.Y.Y * Inverse_Det, Self.X.Y * (-Inverse_Det)), (Self.Y.X * (-Inverse_Det), Self.X.X * Inverse_Det),
         (0.0, 0.0));
      Back        : constant Godot.Vector2 := (-Self.Origin.X, -Self.Origin.Y);
   begin
      return (Turned.X, Turned.Y, (Math.Tdotx (Turned, Back), Math.Tdoty (Turned, Back)));
   end Affine_Inverse;

   function Get_Rotation (Self : Godot.Transform2D) return Long_Float is
     (Long_Float (Math.Atan2 (Self.X.Y, Self.X.X)));

   function Get_Origin (Self : Godot.Transform2D) return Godot.Vector2 is (Self.Origin);

   function Get_Scale (Self : Godot.Transform2D) return Godot.Vector2 is
     ((Math.Sqrt (Math.Dot2 (Self.X, Self.X)),
       Math.Sign (Math.Determinant (Self)) * Math.Sqrt (Math.Dot2 (Self.Y, Self.Y))));

   function Get_Skew (Self : Godot.Transform2D) return Long_Float is
      S : constant Float := Math.Sign (Math.Determinant (Self));
      Y : constant Godot.Vector2 := Math.Normalized (Self.Y);
   begin
      return Long_Float (Math.Acos (Math.Dot2 (Math.Normalized (Self.X), (S * Y.X, S * Y.Y))) - Math.PI * 0.5);
   end Get_Skew;

   function Orthonormalized (Self : Godot.Transform2D) return Godot.Transform2D is
      X : constant Godot.Vector2 := Math.Normalized (Self.X);
      D : constant Float := Math.Dot2 (X, Self.Y);
   begin
      return (X, Math.Normalized (Godot.Vector2'(Self.Y.X - X.X * D, Self.Y.Y - X.Y * D)), Self.Origin);
   end Orthonormalized;

   function Rotated (Self : Godot.Transform2D; Angle : Long_Float) return Godot.Transform2D is
     (Math.Multiply (Math.Rotation_2D (Float (Angle), (0.0, 0.0)), Self));

   function Rotated_Local (Self : Godot.Transform2D; Angle : Long_Float) return Godot.Transform2D is
     (Math.Multiply (Self, Math.Rotation_2D (Float (Angle), (0.0, 0.0))));

   function Scaled (Self : Godot.Transform2D; Scale : Godot.Vector2) return Godot.Transform2D is
     ((Self.X.X * Scale.X, Self.X.Y * Scale.Y), (Self.Y.X * Scale.X, Self.Y.Y * Scale.Y),
      (Self.Origin.X * Scale.X, Self.Origin.Y * Scale.Y));

   function Scaled_Local (Self : Godot.Transform2D; Scale : Godot.Vector2) return Godot.Transform2D is
     ((Self.X.X * Scale.X, Self.X.Y * Scale.X), (Self.Y.X * Scale.Y, Self.Y.Y * Scale.Y), Self.Origin);

   function Translated (Self : Godot.Transform2D; Offset : Godot.Vector2) return Godot.Transform2D is
     (Self.X, Self.Y, (Self.Origin.X + Offset.X, Self.Origin.Y + Offset.Y));

   function Translated_Local (Self : Godot.Transform2D; Offset : Godot.Vector2) return Godot.Transform2D is
     (Self.X, Self.Y, (Self.Origin.X + Math.Tdotx (Self, Offset), Self.Origin.Y + Math.Tdoty (Self, Offset)));

   function Determinant (Self : Godot.Transform2D) return Long_Float is (Long_Float (Math.Determinant (Self)));

   function Basis_Xform (Self : Godot.Transform2D; V : Godot.Vector2) return Godot.Vector2 is
     ((Math.Tdotx (Self, V), Math.Tdoty (Self, V)));

   function Basis_Xform_Inv (Self : Godot.Transform2D; V : Godot.Vector2) return Godot.Vector2 is
     ((Math.Dot2 (Self.X, V), Math.Dot2 (Self.Y, V)));

   function Is_Conformal (Self : Godot.Transform2D) return Boolean is
     ((Math.Is_Equal_Approx (Self.X.X, Self.Y.Y) and then Math.Is_Equal_Approx (Self.X.Y, -Self.Y.X))
      or else (Math.Is_Equal_Approx (Self.X.X, -Self.Y.Y) and then Math.Is_Equal_Approx (Self.X.Y, Self.Y.X)));

   function Is_Equal_Approx (Self : Godot.Transform2D; Xform : Godot.Transform2D) return Boolean is
     (Is_Equal_Approx (Self.X, Xform.X) and then Is_Equal_Approx (Self.Y, Xform.Y)
      and then Is_Equal_Approx (Self.Origin, Xform.Origin));

   function Is_Finite (Self : Godot.Transform2D) return Boolean is
     (Is_Finite (Self.X) and then Is_Finite (Self.Y) and then Is_Finite (Self.Origin));

   function "*" (Left : Godot.Transform2D; Right : Long_Long_Integer) return Godot.Transform2D is
      S : constant Float := Float (Right);
   begin
      return ((Left.X.X * S, Left.X.Y * S), (Left.Y.X * S, Left.Y.Y * S), (Left.Origin.X * S, Left.Origin.Y * S));
   end "*";

   function "/" (Left : Godot.Transform2D; Right : Long_Long_Integer) return Godot.Transform2D is
      S : constant Float := Float (Right);
   begin
      return ((Left.X.X / S, Left.X.Y / S), (Left.Y.X / S, Left.Y.Y / S), (Left.Origin.X / S, Left.Origin.Y / S));
   end "/";

   function "*" (Left : Godot.Transform2D; Right : Long_Float) return Godot.Transform2D is
      S : constant Float := Float (Right);
   begin
      return ((Left.X.X * S, Left.X.Y * S), (Left.Y.X * S, Left.Y.Y * S), (Left.Origin.X * S, Left.Origin.Y * S));
   end "*";

   function "/" (Left : Godot.Transform2D; Right : Long_Float) return Godot.Transform2D is
      S : constant Float := Float (Right);
   begin
      return ((Left.X.X / S, Left.X.Y / S), (Left.Y.X / S, Left.Y.Y / S), (Left.Origin.X / S, Left.Origin.Y / S));
   end "/";

   function "*" (Left : Godot.Transform2D; Right : Godot.Vector2) return Godot.Vector2 is (Math.Xform (Left, Right));

   function "*" (Left : Godot.Transform2D; Right : Godot.Transform2D) return Godot.Transform2D is
     (Math.Multiply (Left, Right));

   --  Transform3D

   function To_Transform3D
     (X_Axis : Godot.Vector3;
      Y_Axis : Godot.Vector3;
      Z_Axis : Godot.Vector3;
      Origin : Godot.Vector3) return Godot.Transform3D is
     (Math.From_Columns (X_Axis, Y_Axis, Z_Axis), Origin);

   function Inverse (Self : Godot.Transform3D) return Godot.Transform3D is
      Turned : constant Godot.Basis := Math.Transposed (Self.Basis);
   begin
      return (Turned, Math.Xform (Turned, -Self.Origin));
   end Inverse;

   function Affine_Inverse (Self : Godot.Transform3D) return Godot.Transform3D is
      Inverted : constant Godot.Basis := Math.Inverse (Self.Basis);
   begin
      return (Inverted, Math.Xform (Inverted, -Self.Origin));
   end Affine_Inverse;

   function Orthonormalized (Self : Godot.Transform3D) return Godot.Transform3D is
     (Math.Orthonormalized (Self.Basis), Self.Origin);

   function Rotated (Self : Godot.Transform3D; Axis : Godot.Vector3; Angle : Long_Float) return Godot.Transform3D is
      Turn : constant Godot.Basis := Math.Axis_Angle (Axis, Float (Angle));
   begin
      return (Math.Multiply (Turn, Self.Basis), Math.Xform (Turn, Self.Origin));
   end Rotated;

   function Rotated_Local (Self : Godot.Transform3D; Axis : Godot.Vector3; Angle : Long_Float)
     return Godot.Transform3D is
     (Math.Multiply (Self.Basis, Math.Axis_Angle (Axis, Float (Angle))), Self.Origin);

   function Scaled (Self : Godot.Transform3D; Scale : Godot.Vector3) return Godot.Transform3D is
     (Scaled (Self.Basis, Scale), Self.Origin * Scale);

   function Scaled_Local (Self : Godot.Transform3D; Scale : Godot.Vector3) return Godot.Transform3D is
     (Scaled_Local (Self.Basis, Scale), Self.Origin);

   function Translated (Self : Godot.Transform3D; Offset : Godot.Vector3) return Godot.Transform3D is
     (Self.Basis, Self.Origin + Offset);

   function Translated_Local (Self : Godot.Transform3D; Offset : Godot.Vector3) return Godot.Transform3D is
     (Self.Basis, Self.Origin + Math.Xform (Self.Basis, Offset));

   function Looking_At
     (Self            : Godot.Transform3D;
      Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) return Godot.Transform3D is
     (Math.Looking_At (Target - Self.Origin, Up, Use_Model_Front), Self.Origin);

   function Interpolate_With (Self : Godot.Transform3D; Xform : Godot.Transform3D; Weight : Long_Float)
     return Godot.Transform3D is
      W         : constant Float := Float (Weight);
      Src_Scale : constant Godot.Vector3 := Math.Scale_Of (Self.Basis);
      Dst_Scale : constant Godot.Vector3 := Math.Scale_Of (Xform.Basis);
      Rotation  : constant Godot.Quaternion :=
        Math.Normalized
          (Math.Slerp (Math.Rotation_Quaternion (Self.Basis), Math.Rotation_Quaternion (Xform.Basis), W));
      Scale     : constant Godot.Vector3 :=
        (Math.Lerp (Src_Scale.X, Dst_Scale.X, W), Math.Lerp (Src_Scale.Y, Dst_Scale.Y, W),
         Math.Lerp (Src_Scale.Z, Dst_Scale.Z, W));
   begin
      return (Math.Multiply (Math.From_Quaternion (Rotation), Math.Diagonal (Scale)),
              (Math.Lerp (Self.Origin.X, Xform.Origin.X, W), Math.Lerp (Self.Origin.Y, Xform.Origin.Y, W),
               Math.Lerp (Self.Origin.Z, Xform.Origin.Z, W)));
   end Interpolate_With;

   function Is_Equal_Approx (Self : Godot.Transform3D; Xform : Godot.Transform3D) return Boolean is
     (Is_Equal_Approx (Self.Basis, Xform.Basis) and then Is_Equal_Approx (Self.Origin, Xform.Origin));

   function Is_Finite (Self : Godot.Transform3D) return Boolean is
     (Is_Finite (Self.Basis) and then Is_Finite (Self.Origin));

   function "*" (Left : Godot.Transform3D; Right : Long_Long_Integer) return Godot.Transform3D is
     (Left.Basis * Right, Left.Origin * Right);

   function "/" (Left : Godot.Transform3D; Right : Long_Long_Integer) return Godot.Transform3D is
     (Left.Basis / Right, Left.Origin / Right);

   function "*" (Left : Godot.Transform3D; Right : Long_Float) return Godot.Transform3D is
     (Left.Basis * Right, Left.Origin * Right);

   function "/" (Left : Godot.Transform3D; Right : Long_Float) return Godot.Transform3D is
     (Left.Basis / Right, Left.Origin / Right);

   function "*" (Left : Godot.Transform3D; Right : Godot.Vector3) return Godot.Vector3 is (Math.Xform (Left, Right));

   function "*" (Left : Godot.Transform3D; Right : Godot.Transform3D) return Godot.Transform3D is
     (Math.Multiply (Left.Basis, Right.Basis), Math.Xform (Left, Right.Origin));

   --  Color

   function Clamp
     (Self : Godot.Color;
      Min  : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0);
      Max  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) return Godot.Color is
     ((Math.Clamp (Self.R, Min.R, Max.R), Math.Clamp (Self.G, Min.G, Max.G), Math.Clamp (Self.B, Min.B, Max.B),
       Math.Clamp (Self.A, Min.A, Max.A)));

   function Inverted (Self : Godot.Color) return Godot.Color is ((1.0 - Self.R, 1.0 - Self.G, 1.0 - Self.B, Self.A));

   function Lerp (Self : Godot.Color; To : Godot.Color; Weight : Long_Float) return Godot.Color is
      W : constant Float := Float (Weight);
   begin
      return (Math.Lerp (Self.R, To.R, W), Math.Lerp (Self.G, To.G, W), Math.Lerp (Self.B, To.B, W),
              Math.Lerp (Self.A, To.A, W));
   end Lerp;

   function Lightened (Self : Godot.Color; Amount : Long_Float) return Godot.Color is
      A : constant Float := Float (Amount);
   begin
      return (Self.R + (1.0 - Self.R) * A, Self.G + (1.0 - Self.G) * A, Self.B + (1.0 - Self.B) * A, Self.A);
   end Lightened;

   function Darkened (Self : Godot.Color; Amount : Long_Float) return Godot.Color is
      A : constant Float := Float (Amount);
   begin
      return (Self.R * (1.0 - A), Self.G * (1.0 - A), Self.B * (1.0 - A), Self.A);
   end Darkened;

   function Blend (Self : Godot.Color; Over : Godot.Color) return Godot.Color is
      SA    : constant Float := 1.0 - Over.A;
      Alpha : constant Float := Self.A * SA + Over.A;
   begin
      if Alpha = 0.0 then
         return (0.0, 0.0, 0.0, 0.0);
      end if;
      return ((Self.R * Self.A * SA + Over.R * Over.A) / Alpha, (Self.G * Self.A * SA + Over.G * Over.A) / Alpha,
              (Self.B * Self.A * SA + Over.B * Over.A) / Alpha, Alpha);
   end Blend;

   function Get_Luminance (Self : Godot.Color) return Long_Float is
     (Long_Float (0.2126 * Self.R + 0.7152 * Self.G + 0.0722 * Self.B));

   function Srgb_To_Linear (Self : Godot.Color) return Godot.Color is
      function Channel (C : Float) return Float is
        (if C < 0.04045 then C * (1.0 / 12.92)
         else Math.Pow (Float ((Long_Float (C) + 0.055) * (1.0 / (1.0 + 0.055))), 2.4));
   begin
      return (Channel (Self.R), Channel (Self.G), Channel (Self.B), Self.A);
   end Srgb_To_Linear;

   function Linear_To_Srgb (Self : Godot.Color) return Godot.Color is
      function Channel (C : Float) return Float is
        (if C < 0.003_130_8 then 12.92 * C else Float ((1.0 + 0.055) * Long_Float (Math.Pow (C, 1.0 / 2.4)) - 0.055));
   begin
      return (Channel (Self.R), Channel (Self.G), Channel (Self.B), Self.A);
   end Linear_To_Srgb;

   function Is_Equal_Approx (Self : Godot.Color; To : Godot.Color) return Boolean is
     (Math.Is_Equal_Approx (Self.R, To.R) and then Math.Is_Equal_Approx (Self.G, To.G)
      and then Math.Is_Equal_Approx (Self.B, To.B) and then Math.Is_Equal_Approx (Self.A, To.A));

   function "-" (Left : Godot.Color) return Godot.Color is ((1.0 - Left.R, 1.0 - Left.G, 1.0 - Left.B, 1.0 - Left.A));

   function "+" (Left : Godot.Color) return Godot.Color is (Left);

   function "*" (Left : Godot.Color; Right : Long_Long_Integer) return Godot.Color is
      S : constant Float := Float (Right);
   begin
      return (Left.R * S, Left.G * S, Left.B * S, Left.A * S);
   end "*";

   function "/" (Left : Godot.Color; Right : Long_Long_Integer) return Godot.Color is
      S : constant Float := Float (Right);
   begin
      return (Left.R / S, Left.G / S, Left.B / S, Left.A / S);
   end "/";

   function "*" (Left : Godot.Color; Right : Long_Float) return Godot.Color is
      S : constant Float := Float (Right);
   begin
      return (Left.R * S, Left.G * S, Left.B * S, Left.A * S);
   end "*";

   function "/" (Left : Godot.Color; Right : Long_Float) return Godot.Color is
      S : constant Float := Float (Right);
   begin
      return (Left.R / S, Left.G / S, Left.B / S, Left.A / S);
   end "/";

   function "+" (Left : Godot.Color; Right : Godot.Color) return Godot.Color is
     ((Left.R + Right.R, Left.G + Right.G, Left.B + Right.B, Left.A + Right.A));

   function "-" (Left : Godot.Color; Right : Godot.Color) return Godot.Color is
     ((Left.R - Right.R, Left.G - Right.G, Left.B - Right.B, Left.A - Right.A));

   function "*" (Left : Godot.Color; Right : Godot.Color) return Godot.Color is
     ((Left.R * Right.R, Left.G * Right.G, Left.B * Right.B, Left.A * Right.A));

   function "/" (Left : Godot.Color; Right : Godot.Color) return Godot.Color is
     ((Left.R / Right.R, Left.G / Right.G, Left.B / Right.B, Left.A / Right.A));

   --  Plane

   function To_Plane (Normal : Godot.Vector3) return Godot.Plane is (Normal, 0.0);

   function To_Plane (Normal : Godot.Vector3; Point : Godot.Vector3) return Godot.Plane is
     (Normal, Math.Dot3 (Normal, Point));

   function To_Plane (Point_1 : Godot.Vector3; Point_2 : Godot.Vector3; Point_3 : Godot.Vector3) return Godot.Plane is
      Normal : constant Godot.Vector3 := Math.Normalized (Math.Cross3 (Point_1 - Point_3, Point_1 - Point_2));
   begin
      return (Normal, Math.Dot3 (Normal, Point_1));
   end To_Plane;

   function To_Plane (A : Long_Float; B : Long_Float; C : Long_Float; D : Long_Float) return Godot.Plane is
     ((Float (A), Float (B), Float (C)), Float (D));

   function Normalized (Self : Godot.Plane) return Godot.Plane is
      L : constant Float := Math.Length3 (Self.Normal);
   begin
      if L = 0.0 then
         return ((0.0, 0.0, 0.0), 0.0);
      end if;
      return ((Self.Normal.X / L, Self.Normal.Y / L, Self.Normal.Z / L), Self.D / L);
   end Normalized;

   function Get_Center (Self : Godot.Plane) return Godot.Vector3 is (Math.Scale3 (Self.Normal, Self.D));

   function Is_Equal_Approx (Self : Godot.Plane; To_Plane : Godot.Plane) return Boolean is
     (Is_Equal_Approx (Self.Normal, To_Plane.Normal) and then Math.Is_Equal_Approx (Self.D, To_Plane.D));

   function Is_Finite (Self : Godot.Plane) return Boolean is
     (Is_Finite (Self.Normal) and then Math.Is_Finite (Self.D));

   function Is_Point_Over (Self : Godot.Plane; Point : Godot.Vector3) return Boolean is
     (Math.Dot3 (Self.Normal, Point) > Self.D);

   function Distance_To (Self : Godot.Plane; Point : Godot.Vector3) return Long_Float is
     (Long_Float (Math.Dot3 (Self.Normal, Point) - Self.D));

   function Has_Point (Self : Godot.Plane; Point : Godot.Vector3; Tolerance : Long_Float := 1.0E-5) return Boolean is
     (abs (Math.Dot3 (Self.Normal, Point) - Self.D) <= Float (Tolerance));

   function Project (Self : Godot.Plane; Point : Godot.Vector3) return Godot.Vector3 is
     (Point - Math.Scale3 (Self.Normal, Math.Dot3 (Self.Normal, Point) - Self.D));

   function "-" (Left : Godot.Plane) return Godot.Plane is ((-Left.Normal.X, -Left.Normal.Y, -Left.Normal.Z), -Left.D);

   function "+" (Left : Godot.Plane) return Godot.Plane is (Left);

   --  A scalar times a value: the value times the scalar, as Godot does it.

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector2) return Godot.Vector2 is (Right * Left);

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector2i) return Godot.Vector2i is (Right * Left);

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector3) return Godot.Vector3 is (Right * Left);

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector3i) return Godot.Vector3i is (Right * Left);

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector4) return Godot.Vector4 is (Right * Left);

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector4i) return Godot.Vector4i is (Right * Left);

   function "*" (Left : Long_Long_Integer; Right : Godot.Quaternion) return Godot.Quaternion is (Right * Left);

   function "*" (Left : Long_Long_Integer; Right : Godot.Color) return Godot.Color is (Right * Left);

   function "*" (Left : Long_Float; Right : Godot.Vector2) return Godot.Vector2 is (Right * Left);

   function "*" (Left : Long_Float; Right : Godot.Vector2i) return Godot.Vector2 is (Right * Left);

   function "*" (Left : Long_Float; Right : Godot.Vector3) return Godot.Vector3 is (Right * Left);

   function "*" (Left : Long_Float; Right : Godot.Vector3i) return Godot.Vector3 is (Right * Left);

   function "*" (Left : Long_Float; Right : Godot.Vector4) return Godot.Vector4 is (Right * Left);

   function "*" (Left : Long_Float; Right : Godot.Vector4i) return Godot.Vector4 is (Right * Left);

   function "*" (Left : Long_Float; Right : Godot.Quaternion) return Godot.Quaternion is (Right * Left);

   function "*" (Left : Long_Float; Right : Godot.Color) return Godot.Color is (Right * Left);

