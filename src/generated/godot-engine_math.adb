--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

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
      --  Vector2 (Vector2i)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2 := Godot.To_Vector2 (A1);
            Engine : constant Godot.Vector2 := Engine_Math.To_Vector2 (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 (Vector2i) ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.angle
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Angle (A1);
            Engine : constant Long_Float := Engine_Math.Angle (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.angle ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.angle_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Angle_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Angle_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.angle_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.angle_to_point
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Angle_To_Point (A1, A2);
            Engine : constant Long_Float := Engine_Math.Angle_To_Point (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.angle_to_point ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.direction_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Direction_To (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Direction_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.direction_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.distance_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Distance_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.distance_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.distance_squared_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Distance_Squared_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Distance_Squared_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.distance_squared_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.length
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Length (A1);
            Engine : constant Long_Float := Engine_Math.Length (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.length ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.length_squared
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Length_Squared (A1);
            Engine : constant Long_Float := Engine_Math.Length_Squared (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.length_squared ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.limit_length
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Limit_Length (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Limit_Length (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.limit_length ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.normalized
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Normalized (A1);
            Engine : constant Godot.Vector2 := Engine_Math.Normalized (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.normalized ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.is_normalized
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot.Is_Normalized (A1);
            Engine : constant Boolean := Engine_Math.Is_Normalized (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.is_normalized ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.is_equal_approx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
            Engine : constant Boolean := Engine_Math.Is_Equal_Approx (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.is_equal_approx ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.is_zero_approx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot.Is_Zero_Approx (A1);
            Engine : constant Boolean := Engine_Math.Is_Zero_Approx (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.is_zero_approx ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.is_finite
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
            Engine : constant Boolean := Engine_Math.Is_Finite (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.is_finite ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.inverse
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Inverse (A1);
            Engine : constant Godot.Vector2 := Engine_Math.Inverse (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.inverse ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.posmod
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Posmod (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Posmod (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.posmod ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.posmodv
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Posmodv (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Posmodv (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.posmodv ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.project
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Project (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Project (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.project ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.lerp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Lerp (A1, A2, A3);
            Engine : constant Godot.Vector2 := Engine_Math.Lerp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.lerp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.slerp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Slerp (A1, A2, A3);
            Engine : constant Godot.Vector2 := Engine_Math.Slerp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.slerp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.max_axis_index
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Long_Long_Integer := Godot.Max_Axis_Index (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Max_Axis_Index (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.max_axis_index ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.min_axis_index
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Long_Long_Integer := Godot.Min_Axis_Index (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Min_Axis_Index (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.min_axis_index ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.move_toward
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Move_Toward (A1, A2, A3);
            Engine : constant Godot.Vector2 := Engine_Math.Move_Toward (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.move_toward ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.rotated
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Rotated (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Rotated (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.rotated ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.orthogonal
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Orthogonal (A1);
            Engine : constant Godot.Vector2 := Engine_Math.Orthogonal (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.orthogonal ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.floor
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Floor (A1);
            Engine : constant Godot.Vector2 := Engine_Math.Floor (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.floor ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.ceil
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Ceil (A1);
            Engine : constant Godot.Vector2 := Engine_Math.Ceil (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.ceil ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.round
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Round (A1);
            Engine : constant Godot.Vector2 := Engine_Math.Round (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.round ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.aspect
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Aspect (A1);
            Engine : constant Long_Float := Engine_Math.Aspect (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.aspect ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.dot
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Dot (A1, A2);
            Engine : constant Long_Float := Engine_Math.Dot (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.dot ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.slide
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next_Unit;
            Native : constant Godot.Vector2 := Godot.Slide (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Slide (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.slide ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.bounce
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next_Unit;
            Native : constant Godot.Vector2 := Godot.Bounce (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Bounce (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.bounce ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.reflect
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next_Unit;
            Native : constant Godot.Vector2 := Godot.Reflect (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Reflect (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.reflect ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.cross
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Cross (A1, A2);
            Engine : constant Long_Float := Engine_Math.Cross (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.cross ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.abs
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Abs_Value (A1);
            Engine : constant Godot.Vector2 := Engine_Math.Abs_Value (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.abs ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.sign
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Sign (A1);
            Engine : constant Godot.Vector2 := Engine_Math.Sign (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.sign ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.clamp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            A3 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Clamp (A1, A2, A3);
            Engine : constant Godot.Vector2 := Engine_Math.Clamp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.clamp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.clampf
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Clampf (A1, A2, A3);
            Engine : constant Godot.Vector2 := Engine_Math.Clampf (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.clampf ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.snapped
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Snapped (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Snapped (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.snapped ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.snappedf
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Snappedf (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Snappedf (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.snappedf ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.min
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Min (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Min (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.min ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.minf
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Minf (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Minf (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.minf ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.max
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Max (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Max (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.max ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.maxf
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Maxf (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Maxf (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.maxf ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2.from_angle
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.From_Angle (A1);
            Engine : constant Godot.Vector2 := Engine_Math.From_Angle (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2.from_angle ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 unary-
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."-" (A1);
            Engine : constant Godot.Vector2 := Engine_Math."-" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 unary- ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 unary+
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."+" (A1);
            Engine : constant Godot.Vector2 := Engine_Math."+" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 unary+ ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 * int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 * int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 / int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2 := Godot."/" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 / int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 * float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 * float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 / float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot."/" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 / float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 < Vector2
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot."<" (A1, A2);
            Engine : constant Boolean := Engine_Math."<" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 < Vector2 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 <= Vector2
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot."<=" (A1, A2);
            Engine : constant Boolean := Engine_Math."<=" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 <= Vector2 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 > Vector2
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot.">" (A1, A2);
            Engine : constant Boolean := Engine_Math.">" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 > Vector2 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 >= Vector2
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot.">=" (A1, A2);
            Engine : constant Boolean := Engine_Math.">=" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 >= Vector2 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 + Vector2
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."+" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."+" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 + Vector2 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 - Vector2
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."-" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."-" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 - Vector2 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 * Vector2
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 * Vector2 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 / Vector2
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."/" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 / Vector2 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2 * Transform2D
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Transform2D := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2 * Transform2D ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i (Vector2)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2i := Godot.To_Vector2i (A1);
            Engine : constant Godot.Vector2i := Engine_Math.To_Vector2i (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i (Vector2) ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.aspect
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Long_Float := Godot.Aspect (A1);
            Engine : constant Long_Float := Engine_Math.Aspect (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.aspect ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.max_axis_index
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Long_Long_Integer := Godot.Max_Axis_Index (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Max_Axis_Index (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.max_axis_index ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.min_axis_index
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Long_Long_Integer := Godot.Min_Axis_Index (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Min_Axis_Index (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.min_axis_index ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.distance_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Distance_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.distance_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.distance_squared_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Long_Long_Integer := Godot.Distance_Squared_To (A1, A2);
            Engine : constant Long_Long_Integer := Engine_Math.Distance_Squared_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.distance_squared_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.length
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Long_Float := Godot.Length (A1);
            Engine : constant Long_Float := Engine_Math.Length (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.length ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.length_squared
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Long_Long_Integer := Godot.Length_Squared (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Length_Squared (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.length_squared ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.sign
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot.Sign (A1);
            Engine : constant Godot.Vector2i := Engine_Math.Sign (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.sign ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.abs
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot.Abs_Value (A1);
            Engine : constant Godot.Vector2i := Engine_Math.Abs_Value (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.abs ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.clamp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            A3 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot.Clamp (A1, A2, A3);
            Engine : constant Godot.Vector2i := Engine_Math.Clamp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.clamp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.clampi
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            A3 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot.Clampi (A1, A2, A3);
            Engine : constant Godot.Vector2i := Engine_Math.Clampi (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.clampi ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.snapped
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot.Snapped (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math.Snapped (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.snapped ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.snappedi
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot.Snappedi (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math.Snappedi (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.snappedi ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.min
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot.Min (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math.Min (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.min ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.mini
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot.Mini (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math.Mini (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.mini ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.max
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot.Max (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math.Max (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.max ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i.maxi
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot.Maxi (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math.Maxi (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i.maxi ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i unary-
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."-" (A1);
            Engine : constant Godot.Vector2i := Engine_Math."-" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i unary- ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i unary+
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."+" (A1);
            Engine : constant Godot.Vector2i := Engine_Math."+" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i unary+ ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i * int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot."*" (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i * int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i / int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot."/" (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i / int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i % int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot."rem" (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math."rem" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i % int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i * float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i * float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i / float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot."/" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i / float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i < Vector2i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Boolean := Godot."<" (A1, A2);
            Engine : constant Boolean := Engine_Math."<" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i < Vector2i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i <= Vector2i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Boolean := Godot."<=" (A1, A2);
            Engine : constant Boolean := Engine_Math."<=" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i <= Vector2i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i > Vector2i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Boolean := Godot.">" (A1, A2);
            Engine : constant Boolean := Engine_Math.">" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i > Vector2i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i >= Vector2i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Boolean := Godot.">=" (A1, A2);
            Engine : constant Boolean := Engine_Math.">=" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i >= Vector2i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i + Vector2i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."+" (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math."+" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i + Vector2i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i - Vector2i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."-" (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math."-" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i - Vector2i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i * Vector2i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."*" (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i * Vector2i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i / Vector2i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."/" (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i / Vector2i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector2i % Vector2i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."rem" (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math."rem" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector2i % Vector2i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 (Vector3i)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3 := Godot.To_Vector3 (A1);
            Engine : constant Godot.Vector3 := Engine_Math.To_Vector3 (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 (Vector3i) ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.min_axis_index
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Long_Long_Integer := Godot.Min_Axis_Index (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Min_Axis_Index (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.min_axis_index ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.max_axis_index
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Long_Long_Integer := Godot.Max_Axis_Index (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Max_Axis_Index (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.max_axis_index ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.angle_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Angle_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Angle_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.angle_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.signed_angle_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Godot.Vector3 := Next_Unit;
            Native : constant Long_Float := Godot.Signed_Angle_To (A1, A2, A3);
            Engine : constant Long_Float := Engine_Math.Signed_Angle_To (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.signed_angle_to ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.direction_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Direction_To (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Direction_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.direction_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.distance_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Distance_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.distance_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.distance_squared_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Distance_Squared_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Distance_Squared_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.distance_squared_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.length
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Length (A1);
            Engine : constant Long_Float := Engine_Math.Length (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.length ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.length_squared
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Length_Squared (A1);
            Engine : constant Long_Float := Engine_Math.Length_Squared (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.length_squared ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.limit_length
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Limit_Length (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Limit_Length (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.limit_length ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.normalized
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Normalized (A1);
            Engine : constant Godot.Vector3 := Engine_Math.Normalized (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.normalized ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.is_normalized
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.Is_Normalized (A1);
            Engine : constant Boolean := Engine_Math.Is_Normalized (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.is_normalized ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.is_equal_approx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
            Engine : constant Boolean := Engine_Math.Is_Equal_Approx (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.is_equal_approx ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.is_zero_approx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.Is_Zero_Approx (A1);
            Engine : constant Boolean := Engine_Math.Is_Zero_Approx (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.is_zero_approx ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.is_finite
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
            Engine : constant Boolean := Engine_Math.Is_Finite (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.is_finite ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.inverse
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Inverse (A1);
            Engine : constant Godot.Vector3 := Engine_Math.Inverse (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.inverse ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.clamp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Clamp (A1, A2, A3);
            Engine : constant Godot.Vector3 := Engine_Math.Clamp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.clamp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.clampf
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Clampf (A1, A2, A3);
            Engine : constant Godot.Vector3 := Engine_Math.Clampf (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.clampf ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.snapped
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Snapped (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Snapped (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.snapped ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.snappedf
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Snappedf (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Snappedf (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.snappedf ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.rotated
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Rotated (A1, A2, A3);
            Engine : constant Godot.Vector3 := Engine_Math.Rotated (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.rotated ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.lerp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Lerp (A1, A2, A3);
            Engine : constant Godot.Vector3 := Engine_Math.Lerp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.lerp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.slerp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Slerp (A1, A2, A3);
            Engine : constant Godot.Vector3 := Engine_Math.Slerp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.slerp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.move_toward
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Move_Toward (A1, A2, A3);
            Engine : constant Godot.Vector3 := Engine_Math.Move_Toward (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.move_toward ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.dot
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Dot (A1, A2);
            Engine : constant Long_Float := Engine_Math.Dot (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.dot ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.cross
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Cross (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Cross (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.cross ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.outer
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Basis := Godot.Outer (A1, A2);
            Engine : constant Godot.Basis := Engine_Math.Outer (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.outer ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.abs
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Abs_Value (A1);
            Engine : constant Godot.Vector3 := Engine_Math.Abs_Value (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.abs ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.floor
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Floor (A1);
            Engine : constant Godot.Vector3 := Engine_Math.Floor (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.floor ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.ceil
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Ceil (A1);
            Engine : constant Godot.Vector3 := Engine_Math.Ceil (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.ceil ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.round
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Round (A1);
            Engine : constant Godot.Vector3 := Engine_Math.Round (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.round ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.posmod
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Posmod (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Posmod (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.posmod ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.posmodv
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Posmodv (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Posmodv (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.posmodv ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.project
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Project (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Project (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.project ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.slide
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            Native : constant Godot.Vector3 := Godot.Slide (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Slide (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.slide ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.bounce
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            Native : constant Godot.Vector3 := Godot.Bounce (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Bounce (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.bounce ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.reflect
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            Native : constant Godot.Vector3 := Godot.Reflect (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Reflect (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.reflect ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.sign
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Sign (A1);
            Engine : constant Godot.Vector3 := Engine_Math.Sign (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.sign ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.min
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Min (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Min (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.min ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.minf
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Minf (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Minf (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.minf ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.max
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Max (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Max (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.max ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3.maxf
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Maxf (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Maxf (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3.maxf ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 unary-
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."-" (A1);
            Engine : constant Godot.Vector3 := Engine_Math."-" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 unary- ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 unary+
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."+" (A1);
            Engine : constant Godot.Vector3 := Engine_Math."+" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 unary+ ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 * int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 * int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 / int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3 := Godot."/" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 / int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 * float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 * float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 / float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot."/" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 / float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 < Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot."<" (A1, A2);
            Engine : constant Boolean := Engine_Math."<" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 < Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 <= Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot."<=" (A1, A2);
            Engine : constant Boolean := Engine_Math."<=" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 <= Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 > Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.">" (A1, A2);
            Engine : constant Boolean := Engine_Math.">" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 > Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 >= Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.">=" (A1, A2);
            Engine : constant Boolean := Engine_Math.">=" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 >= Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 + Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."+" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."+" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 + Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 - Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."-" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."-" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 - Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 * Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 * Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 / Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."/" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 / Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 * Quaternion
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 * Quaternion ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 * Basis
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Basis := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 * Basis ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3 * Transform3D
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Transform3D := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3 * Transform3D ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i (Vector3)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3i := Godot.To_Vector3i (A1);
            Engine : constant Godot.Vector3i := Engine_Math.To_Vector3i (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i (Vector3) ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.min_axis_index
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Long_Long_Integer := Godot.Min_Axis_Index (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Min_Axis_Index (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.min_axis_index ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.max_axis_index
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Long_Long_Integer := Godot.Max_Axis_Index (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Max_Axis_Index (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.max_axis_index ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.distance_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Distance_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.distance_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.distance_squared_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Long_Long_Integer := Godot.Distance_Squared_To (A1, A2);
            Engine : constant Long_Long_Integer := Engine_Math.Distance_Squared_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.distance_squared_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.length
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Long_Float := Godot.Length (A1);
            Engine : constant Long_Float := Engine_Math.Length (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.length ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.length_squared
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Long_Long_Integer := Godot.Length_Squared (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Length_Squared (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.length_squared ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.sign
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot.Sign (A1);
            Engine : constant Godot.Vector3i := Engine_Math.Sign (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.sign ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.abs
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot.Abs_Value (A1);
            Engine : constant Godot.Vector3i := Engine_Math.Abs_Value (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.abs ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.clamp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            A3 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot.Clamp (A1, A2, A3);
            Engine : constant Godot.Vector3i := Engine_Math.Clamp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.clamp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.clampi
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            A3 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot.Clampi (A1, A2, A3);
            Engine : constant Godot.Vector3i := Engine_Math.Clampi (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.clampi ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.snapped
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot.Snapped (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math.Snapped (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.snapped ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.snappedi
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot.Snappedi (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math.Snappedi (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.snappedi ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.min
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot.Min (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math.Min (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.min ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.mini
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot.Mini (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math.Mini (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.mini ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.max
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot.Max (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math.Max (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.max ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i.maxi
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot.Maxi (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math.Maxi (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i.maxi ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i unary-
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."-" (A1);
            Engine : constant Godot.Vector3i := Engine_Math."-" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i unary- ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i unary+
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."+" (A1);
            Engine : constant Godot.Vector3i := Engine_Math."+" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i unary+ ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i * int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i * int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i / int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot."/" (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i / int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i % int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot."rem" (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math."rem" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i % int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i * float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i * float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i / float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot."/" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i / float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i < Vector3i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Boolean := Godot."<" (A1, A2);
            Engine : constant Boolean := Engine_Math."<" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i < Vector3i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i <= Vector3i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Boolean := Godot."<=" (A1, A2);
            Engine : constant Boolean := Engine_Math."<=" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i <= Vector3i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i > Vector3i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Boolean := Godot.">" (A1, A2);
            Engine : constant Boolean := Engine_Math.">" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i > Vector3i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i >= Vector3i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Boolean := Godot.">=" (A1, A2);
            Engine : constant Boolean := Engine_Math.">=" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i >= Vector3i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i + Vector3i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."+" (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math."+" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i + Vector3i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i - Vector3i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."-" (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math."-" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i - Vector3i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i * Vector3i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i * Vector3i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i / Vector3i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."/" (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i / Vector3i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector3i % Vector3i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."rem" (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math."rem" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector3i % Vector3i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D (float ; Vector2)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Transform2D := Godot.To_Transform2D (A1, A2);
            Engine : constant Godot.Transform2D := Engine_Math.To_Transform2D (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D (float ; Vector2) ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.inverse
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Godot.Transform2D := Godot.Inverse (A1);
            Engine : constant Godot.Transform2D := Engine_Math.Inverse (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.inverse ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.affine_inverse
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Godot.Transform2D := Godot.Affine_Inverse (A1);
            Engine : constant Godot.Transform2D := Engine_Math.Affine_Inverse (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.affine_inverse ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.get_rotation
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Long_Float := Godot.Get_Rotation (A1);
            Engine : constant Long_Float := Engine_Math.Get_Rotation (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.get_rotation ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.get_origin
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Godot.Vector2 := Godot.Get_Origin (A1);
            Engine : constant Godot.Vector2 := Engine_Math.Get_Origin (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.get_origin ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.get_scale
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Godot.Vector2 := Godot.Get_Scale (A1);
            Engine : constant Godot.Vector2 := Engine_Math.Get_Scale (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.get_scale ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.get_skew
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Long_Float := Godot.Get_Skew (A1);
            Engine : constant Long_Float := Engine_Math.Get_Skew (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.get_skew ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.orthonormalized
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Godot.Transform2D := Godot.Orthonormalized (A1);
            Engine : constant Godot.Transform2D := Engine_Math.Orthonormalized (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.orthonormalized ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.rotated
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Transform2D := Godot.Rotated (A1, A2);
            Engine : constant Godot.Transform2D := Engine_Math.Rotated (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.rotated ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.rotated_local
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Transform2D := Godot.Rotated_Local (A1, A2);
            Engine : constant Godot.Transform2D := Engine_Math.Rotated_Local (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.rotated_local ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.scaled
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Transform2D := Godot.Scaled (A1, A2);
            Engine : constant Godot.Transform2D := Engine_Math.Scaled (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.scaled ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.scaled_local
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Transform2D := Godot.Scaled_Local (A1, A2);
            Engine : constant Godot.Transform2D := Engine_Math.Scaled_Local (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.scaled_local ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.translated
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Transform2D := Godot.Translated (A1, A2);
            Engine : constant Godot.Transform2D := Engine_Math.Translated (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.translated ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.translated_local
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Transform2D := Godot.Translated_Local (A1, A2);
            Engine : constant Godot.Transform2D := Engine_Math.Translated_Local (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.translated_local ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.determinant
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Long_Float := Godot.Determinant (A1);
            Engine : constant Long_Float := Engine_Math.Determinant (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.determinant ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.basis_xform
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Basis_Xform (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Basis_Xform (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.basis_xform ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.basis_xform_inv
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Basis_Xform_Inv (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math.Basis_Xform_Inv (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.basis_xform_inv ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.is_conformal
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Boolean := Godot.Is_Conformal (A1);
            Engine : constant Boolean := Engine_Math.Is_Conformal (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.is_conformal ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.is_equal_approx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Transform2D := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
            Engine : constant Boolean := Engine_Math.Is_Equal_Approx (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.is_equal_approx ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D.is_finite
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
            Engine : constant Boolean := Engine_Math.Is_Finite (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D.is_finite ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D * int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Transform2D := Godot."*" (A1, A2);
            Engine : constant Godot.Transform2D := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D * int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D / int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Transform2D := Godot."/" (A1, A2);
            Engine : constant Godot.Transform2D := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D / int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D * float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Transform2D := Godot."*" (A1, A2);
            Engine : constant Godot.Transform2D := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D * float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D / float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Transform2D := Godot."/" (A1, A2);
            Engine : constant Godot.Transform2D := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D / float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D * Vector2
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D * Vector2 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform2D * Transform2D
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Transform2D := Next;
            Native : constant Godot.Transform2D := Godot."*" (A1, A2);
            Engine : constant Godot.Transform2D := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform2D * Transform2D ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 (Vector4i)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4 := Godot.To_Vector4 (A1);
            Engine : constant Godot.Vector4 := Engine_Math.To_Vector4 (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 (Vector4i) ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.min_axis_index
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Long_Long_Integer := Godot.Min_Axis_Index (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Min_Axis_Index (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.min_axis_index ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.max_axis_index
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Long_Long_Integer := Godot.Max_Axis_Index (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Max_Axis_Index (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.max_axis_index ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.length
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Long_Float := Godot.Length (A1);
            Engine : constant Long_Float := Engine_Math.Length (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.length ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.length_squared
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Long_Float := Godot.Length_Squared (A1);
            Engine : constant Long_Float := Engine_Math.Length_Squared (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.length_squared ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.abs
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Abs_Value (A1);
            Engine : constant Godot.Vector4 := Engine_Math.Abs_Value (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.abs ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.sign
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Sign (A1);
            Engine : constant Godot.Vector4 := Engine_Math.Sign (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.sign ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.floor
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Floor (A1);
            Engine : constant Godot.Vector4 := Engine_Math.Floor (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.floor ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.ceil
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Ceil (A1);
            Engine : constant Godot.Vector4 := Engine_Math.Ceil (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.ceil ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.round
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Round (A1);
            Engine : constant Godot.Vector4 := Engine_Math.Round (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.round ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.lerp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot.Lerp (A1, A2, A3);
            Engine : constant Godot.Vector4 := Engine_Math.Lerp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.lerp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.posmod
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot.Posmod (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math.Posmod (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.posmod ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.posmodv
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Posmodv (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math.Posmodv (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.posmodv ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.snapped
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Snapped (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math.Snapped (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.snapped ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.snappedf
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot.Snappedf (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math.Snappedf (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.snappedf ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.clamp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            A3 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Clamp (A1, A2, A3);
            Engine : constant Godot.Vector4 := Engine_Math.Clamp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.clamp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.clampf
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot.Clampf (A1, A2, A3);
            Engine : constant Godot.Vector4 := Engine_Math.Clampf (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.clampf ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.normalized
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Normalized (A1);
            Engine : constant Godot.Vector4 := Engine_Math.Normalized (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.normalized ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.is_normalized
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot.Is_Normalized (A1);
            Engine : constant Boolean := Engine_Math.Is_Normalized (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.is_normalized ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.direction_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Direction_To (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math.Direction_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.direction_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.distance_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Distance_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.distance_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.distance_squared_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Long_Float := Godot.Distance_Squared_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Distance_Squared_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.distance_squared_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.dot
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Long_Float := Godot.Dot (A1, A2);
            Engine : constant Long_Float := Engine_Math.Dot (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.dot ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.inverse
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Inverse (A1);
            Engine : constant Godot.Vector4 := Engine_Math.Inverse (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.inverse ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.is_equal_approx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
            Engine : constant Boolean := Engine_Math.Is_Equal_Approx (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.is_equal_approx ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.is_zero_approx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot.Is_Zero_Approx (A1);
            Engine : constant Boolean := Engine_Math.Is_Zero_Approx (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.is_zero_approx ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.is_finite
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
            Engine : constant Boolean := Engine_Math.Is_Finite (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.is_finite ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.min
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Min (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math.Min (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.min ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.minf
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot.Minf (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math.Minf (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.minf ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.max
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Max (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math.Max (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.max ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4.maxf
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot.Maxf (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math.Maxf (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4.maxf ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 unary-
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."-" (A1);
            Engine : constant Godot.Vector4 := Engine_Math."-" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 unary- ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 unary+
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."+" (A1);
            Engine : constant Godot.Vector4 := Engine_Math."+" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 unary+ ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 * int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 * int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 / int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4 := Godot."/" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 / int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 * float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 * float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 / float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot."/" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 / float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 < Vector4
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot."<" (A1, A2);
            Engine : constant Boolean := Engine_Math."<" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 < Vector4 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 <= Vector4
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot."<=" (A1, A2);
            Engine : constant Boolean := Engine_Math."<=" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 <= Vector4 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 > Vector4
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot.">" (A1, A2);
            Engine : constant Boolean := Engine_Math.">" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 > Vector4 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 >= Vector4
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot.">=" (A1, A2);
            Engine : constant Boolean := Engine_Math.">=" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 >= Vector4 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 + Vector4
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."+" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."+" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 + Vector4 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 - Vector4
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."-" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."-" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 - Vector4 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 * Vector4
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 * Vector4 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4 / Vector4
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."/" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4 / Vector4 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i (Vector4)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4i := Godot.To_Vector4i (A1);
            Engine : constant Godot.Vector4i := Engine_Math.To_Vector4i (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i (Vector4) ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.min_axis_index
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Long_Long_Integer := Godot.Min_Axis_Index (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Min_Axis_Index (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.min_axis_index ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.max_axis_index
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Long_Long_Integer := Godot.Max_Axis_Index (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Max_Axis_Index (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.max_axis_index ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.length
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Long_Float := Godot.Length (A1);
            Engine : constant Long_Float := Engine_Math.Length (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.length ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.length_squared
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Long_Long_Integer := Godot.Length_Squared (A1);
            Engine : constant Long_Long_Integer := Engine_Math.Length_Squared (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.length_squared ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.sign
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot.Sign (A1);
            Engine : constant Godot.Vector4i := Engine_Math.Sign (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.sign ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.abs
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot.Abs_Value (A1);
            Engine : constant Godot.Vector4i := Engine_Math.Abs_Value (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.abs ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.clamp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            A3 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot.Clamp (A1, A2, A3);
            Engine : constant Godot.Vector4i := Engine_Math.Clamp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.clamp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.clampi
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            A3 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot.Clampi (A1, A2, A3);
            Engine : constant Godot.Vector4i := Engine_Math.Clampi (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.clampi ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.snapped
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot.Snapped (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math.Snapped (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.snapped ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.snappedi
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot.Snappedi (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math.Snappedi (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.snappedi ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.min
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot.Min (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math.Min (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.min ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.mini
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot.Mini (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math.Mini (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.mini ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.max
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot.Max (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math.Max (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.max ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.maxi
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot.Maxi (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math.Maxi (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.maxi ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.distance_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Distance_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.distance_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i.distance_squared_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Long_Long_Integer := Godot.Distance_Squared_To (A1, A2);
            Engine : constant Long_Long_Integer := Engine_Math.Distance_Squared_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i.distance_squared_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i unary-
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."-" (A1);
            Engine : constant Godot.Vector4i := Engine_Math."-" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i unary- ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i unary+
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."+" (A1);
            Engine : constant Godot.Vector4i := Engine_Math."+" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i unary+ ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i * int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot."*" (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i * int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i / int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot."/" (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i / int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i % int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot."rem" (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math."rem" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i % int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i * float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i * float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i / float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot."/" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i / float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i < Vector4i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Boolean := Godot."<" (A1, A2);
            Engine : constant Boolean := Engine_Math."<" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i < Vector4i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i <= Vector4i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Boolean := Godot."<=" (A1, A2);
            Engine : constant Boolean := Engine_Math."<=" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i <= Vector4i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i > Vector4i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Boolean := Godot.">" (A1, A2);
            Engine : constant Boolean := Engine_Math.">" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i > Vector4i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i >= Vector4i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Boolean := Godot.">=" (A1, A2);
            Engine : constant Boolean := Engine_Math.">=" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i >= Vector4i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i + Vector4i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."+" (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math."+" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i + Vector4i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i - Vector4i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."-" (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math."-" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i - Vector4i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i * Vector4i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."*" (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i * Vector4i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i / Vector4i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."/" (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i / Vector4i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Vector4i % Vector4i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."rem" (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math."rem" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Vector4i % Vector4i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane (Vector3)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next_Unit;
            Native : constant Godot.Plane := Godot.To_Plane (A1);
            Engine : constant Godot.Plane := Engine_Math.To_Plane (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Plane (Vector3) ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane (Vector3 ; Vector3)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next_Unit;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Plane := Godot.To_Plane (A1, A2);
            Engine : constant Godot.Plane := Engine_Math.To_Plane (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Plane (Vector3 ; Vector3) ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane (Vector3 ; Vector3 ; Vector3)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Godot.Vector3 := Next;
            Native : constant Godot.Plane := Godot.To_Plane (A1, A2, A3);
            Engine : constant Godot.Plane := Engine_Math.To_Plane (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Plane (Vector3 ; Vector3 ; Vector3) ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane (float ; float ; float ; float)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Long_Float := Next;
            A3 : constant Long_Float := Next;
            A4 : constant Long_Float := Next;
            Native : constant Godot.Plane := Godot.To_Plane (A1, A2, A3, A4);
            Engine : constant Godot.Plane := Engine_Math.To_Plane (A1, A2, A3, A4);
         begin
            if not Close (Native, Engine) then
               Report ("Plane (float ; float ; float ; float) ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image & " ; "
                       & A4'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane.normalized
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            Native : constant Godot.Plane := Godot.Normalized (A1);
            Engine : constant Godot.Plane := Engine_Math.Normalized (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Plane.normalized ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane.get_center
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            Native : constant Godot.Vector3 := Godot.Get_Center (A1);
            Engine : constant Godot.Vector3 := Engine_Math.Get_Center (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Plane.get_center ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane.is_equal_approx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            A2 : constant Godot.Plane := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
            Engine : constant Boolean := Engine_Math.Is_Equal_Approx (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Plane.is_equal_approx ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane.is_finite
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
            Engine : constant Boolean := Engine_Math.Is_Finite (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Plane.is_finite ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane.is_point_over
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.Is_Point_Over (A1, A2);
            Engine : constant Boolean := Engine_Math.Is_Point_Over (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Plane.is_point_over ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane.distance_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Distance_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Plane.distance_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane.has_point
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Boolean := Godot.Has_Point (A1, A2, A3);
            Engine : constant Boolean := Engine_Math.Has_Point (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Plane.has_point ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane.project
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Project (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Project (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Plane.project ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane unary-
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            Native : constant Godot.Plane := Godot."-" (A1);
            Engine : constant Godot.Plane := Engine_Math."-" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Plane unary- ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Plane unary+
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            Native : constant Godot.Plane := Godot."+" (A1);
            Engine : constant Godot.Plane := Engine_Math."+" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Plane unary+ ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion (Basis)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next_Rotation;
            Native : constant Godot.Quaternion := Godot.To_Quaternion (A1);
            Engine : constant Godot.Quaternion := Engine_Math.To_Quaternion (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion (Basis) ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion (Vector3 ; float)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next_Unit;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Quaternion := Godot.To_Quaternion (A1, A2);
            Engine : constant Godot.Quaternion := Engine_Math.To_Quaternion (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion (Vector3 ; float) ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.length
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Long_Float := Godot.Length (A1);
            Engine : constant Long_Float := Engine_Math.Length (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.length ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.length_squared
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Long_Float := Godot.Length_Squared (A1);
            Engine : constant Long_Float := Engine_Math.Length_Squared (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.length_squared ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.normalized
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot.Normalized (A1);
            Engine : constant Godot.Quaternion := Engine_Math.Normalized (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.normalized ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.is_normalized
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Boolean := Godot.Is_Normalized (A1);
            Engine : constant Boolean := Engine_Math.Is_Normalized (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.is_normalized ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.is_equal_approx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
            Engine : constant Boolean := Engine_Math.Is_Equal_Approx (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.is_equal_approx ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.is_finite
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
            Engine : constant Boolean := Engine_Math.Is_Finite (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.is_finite ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.inverse
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot.Inverse (A1);
            Engine : constant Godot.Quaternion := Engine_Math.Inverse (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.inverse ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.angle_to
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Long_Float := Godot.Angle_To (A1, A2);
            Engine : constant Long_Float := Engine_Math.Angle_To (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.angle_to ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.dot
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Long_Float := Godot.Dot (A1, A2);
            Engine : constant Long_Float := Engine_Math.Dot (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.dot ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.slerp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Quaternion := Godot.Slerp (A1, A2, A3);
            Engine : constant Godot.Quaternion := Engine_Math.Slerp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.slerp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.get_euler
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Long_Long_Integer := Next_Order;
            Native : constant Godot.Vector3 := Godot.Get_Euler (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Get_Euler (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.get_euler ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.from_euler
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Quaternion := Godot.From_Euler (A1);
            Engine : constant Godot.Quaternion := Engine_Math.From_Euler (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.from_euler ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.get_axis
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Godot.Vector3 := Godot.Get_Axis (A1);
            Engine : constant Godot.Vector3 := Engine_Math.Get_Axis (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.get_axis ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion.get_angle
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Long_Float := Godot.Get_Angle (A1);
            Engine : constant Long_Float := Engine_Math.Get_Angle (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion.get_angle ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion unary-
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."-" (A1);
            Engine : constant Godot.Quaternion := Engine_Math."-" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion unary- ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion unary+
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."+" (A1);
            Engine : constant Godot.Quaternion := Engine_Math."+" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion unary+ ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion * int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Quaternion := Godot."*" (A1, A2);
            Engine : constant Godot.Quaternion := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion * int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion / int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Quaternion := Godot."/" (A1, A2);
            Engine : constant Godot.Quaternion := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion / int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion * float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Quaternion := Godot."*" (A1, A2);
            Engine : constant Godot.Quaternion := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion * float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion / float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Quaternion := Godot."/" (A1, A2);
            Engine : constant Godot.Quaternion := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion / float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion * Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion * Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion + Quaternion
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."+" (A1, A2);
            Engine : constant Godot.Quaternion := Engine_Math."+" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion + Quaternion ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion - Quaternion
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."-" (A1, A2);
            Engine : constant Godot.Quaternion := Engine_Math."-" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion - Quaternion ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Quaternion * Quaternion
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."*" (A1, A2);
            Engine : constant Godot.Quaternion := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Quaternion * Quaternion ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis (Quaternion)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Godot.Basis := Godot.To_Basis (A1);
            Engine : constant Godot.Basis := Engine_Math.To_Basis (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Basis (Quaternion) ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis (Vector3 ; float)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next_Unit;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Basis := Godot.To_Basis (A1, A2);
            Engine : constant Godot.Basis := Engine_Math.To_Basis (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis (Vector3 ; float) ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis (Vector3 ; Vector3 ; Vector3)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Godot.Vector3 := Next;
            Native : constant Godot.Basis := Godot.To_Basis (A1, A2, A3);
            Engine : constant Godot.Basis := Engine_Math.To_Basis (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Basis (Vector3 ; Vector3 ; Vector3) ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.inverse
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Godot.Basis := Godot.Inverse (A1);
            Engine : constant Godot.Basis := Engine_Math.Inverse (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.inverse ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.transposed
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Godot.Basis := Godot.Transposed (A1);
            Engine : constant Godot.Basis := Engine_Math.Transposed (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.transposed ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.orthonormalized
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Godot.Basis := Godot.Orthonormalized (A1);
            Engine : constant Godot.Basis := Engine_Math.Orthonormalized (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.orthonormalized ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.determinant
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Long_Float := Godot.Determinant (A1);
            Engine : constant Long_Float := Engine_Math.Determinant (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.determinant ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.rotated
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Basis := Godot.Rotated (A1, A2, A3);
            Engine : constant Godot.Basis := Engine_Math.Rotated (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.rotated ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.scaled
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Basis := Godot.Scaled (A1, A2);
            Engine : constant Godot.Basis := Engine_Math.Scaled (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.scaled ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.scaled_local
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Basis := Godot.Scaled_Local (A1, A2);
            Engine : constant Godot.Basis := Engine_Math.Scaled_Local (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.scaled_local ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.get_scale
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Godot.Vector3 := Godot.Get_Scale (A1);
            Engine : constant Godot.Vector3 := Engine_Math.Get_Scale (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.get_scale ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.get_euler
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Long_Long_Integer := Next_Order;
            Native : constant Godot.Vector3 := Godot.Get_Euler (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math.Get_Euler (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.get_euler ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.tdotx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Tdotx (A1, A2);
            Engine : constant Long_Float := Engine_Math.Tdotx (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.tdotx ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.tdoty
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Tdoty (A1, A2);
            Engine : constant Long_Float := Engine_Math.Tdoty (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.tdoty ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.tdotz
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Tdotz (A1, A2);
            Engine : constant Long_Float := Engine_Math.Tdotz (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.tdotz ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.slerp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next_Rotation;
            A2 : constant Godot.Basis := Next_Rotation;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Basis := Godot.Slerp (A1, A2, A3);
            Engine : constant Godot.Basis := Engine_Math.Slerp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.slerp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.is_conformal
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Boolean := Godot.Is_Conformal (A1);
            Engine : constant Boolean := Engine_Math.Is_Conformal (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.is_conformal ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.is_equal_approx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Basis := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
            Engine : constant Boolean := Engine_Math.Is_Equal_Approx (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.is_equal_approx ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.is_finite
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
            Engine : constant Boolean := Engine_Math.Is_Finite (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.is_finite ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.is_orthonormal
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Boolean := Godot.Is_Orthonormal (A1);
            Engine : constant Boolean := Engine_Math.Is_Orthonormal (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.is_orthonormal ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.get_rotation_quaternion
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next_Scaled;
            Native : constant Godot.Quaternion := Godot.Get_Rotation_Quaternion (A1);
            Engine : constant Godot.Quaternion := Engine_Math.Get_Rotation_Quaternion (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.get_rotation_quaternion ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.looking_at
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Boolean := Next;
            Native : constant Godot.Basis := Godot.Looking_At (A1, A2, A3);
            Engine : constant Godot.Basis := Engine_Math.Looking_At (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.looking_at ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.from_scale
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Basis := Godot.From_Scale (A1);
            Engine : constant Godot.Basis := Engine_Math.From_Scale (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.from_scale ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis.from_euler
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Long_Integer := Next_Order;
            Native : constant Godot.Basis := Godot.From_Euler (A1, A2);
            Engine : constant Godot.Basis := Engine_Math.From_Euler (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis.from_euler ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis * int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Basis := Godot."*" (A1, A2);
            Engine : constant Godot.Basis := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis * int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis / int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Basis := Godot."/" (A1, A2);
            Engine : constant Godot.Basis := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis / int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis * float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Basis := Godot."*" (A1, A2);
            Engine : constant Godot.Basis := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis * float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis / float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Basis := Godot."/" (A1, A2);
            Engine : constant Godot.Basis := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis / float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis * Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis * Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Basis * Basis
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Basis := Next;
            Native : constant Godot.Basis := Godot."*" (A1, A2);
            Engine : constant Godot.Basis := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Basis * Basis ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D (Vector3 ; Vector3 ; Vector3 ; Vector3)
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Godot.Vector3 := Next;
            A4 : constant Godot.Vector3 := Next;
            Native : constant Godot.Transform3D := Godot.To_Transform3D (A1, A2, A3, A4);
            Engine : constant Godot.Transform3D := Engine_Math.To_Transform3D (A1, A2, A3, A4);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D (Vector3 ; Vector3 ; Vector3 ; Vector3) ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image & " ; "
                       & A4'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.inverse
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            Native : constant Godot.Transform3D := Godot.Inverse (A1);
            Engine : constant Godot.Transform3D := Engine_Math.Inverse (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.inverse ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.affine_inverse
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            Native : constant Godot.Transform3D := Godot.Affine_Inverse (A1);
            Engine : constant Godot.Transform3D := Engine_Math.Affine_Inverse (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.affine_inverse ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.orthonormalized
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            Native : constant Godot.Transform3D := Godot.Orthonormalized (A1);
            Engine : constant Godot.Transform3D := Engine_Math.Orthonormalized (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.orthonormalized ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.rotated
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Transform3D := Godot.Rotated (A1, A2, A3);
            Engine : constant Godot.Transform3D := Engine_Math.Rotated (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.rotated ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.rotated_local
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Transform3D := Godot.Rotated_Local (A1, A2, A3);
            Engine : constant Godot.Transform3D := Engine_Math.Rotated_Local (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.rotated_local ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.scaled
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Transform3D := Godot.Scaled (A1, A2);
            Engine : constant Godot.Transform3D := Engine_Math.Scaled (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.scaled ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.scaled_local
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Transform3D := Godot.Scaled_Local (A1, A2);
            Engine : constant Godot.Transform3D := Engine_Math.Scaled_Local (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.scaled_local ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.translated
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Transform3D := Godot.Translated (A1, A2);
            Engine : constant Godot.Transform3D := Engine_Math.Translated (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.translated ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.translated_local
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Transform3D := Godot.Translated_Local (A1, A2);
            Engine : constant Godot.Transform3D := Engine_Math.Translated_Local (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.translated_local ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.looking_at
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Godot.Vector3 := Next;
            A4 : constant Boolean := Next;
            Native : constant Godot.Transform3D := Godot.Looking_At (A1, A2, A3, A4);
            Engine : constant Godot.Transform3D := Engine_Math.Looking_At (A1, A2, A3, A4);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.looking_at ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image & " ; "
                       & A4'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.interpolate_with
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next_Scaled;
            A2 : constant Godot.Transform3D := Next_Scaled;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Transform3D := Godot.Interpolate_With (A1, A2, A3);
            Engine : constant Godot.Transform3D := Engine_Math.Interpolate_With (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.interpolate_with ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.is_equal_approx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Transform3D := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
            Engine : constant Boolean := Engine_Math.Is_Equal_Approx (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.is_equal_approx ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D.is_finite
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
            Engine : constant Boolean := Engine_Math.Is_Finite (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D.is_finite ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D * int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Transform3D := Godot."*" (A1, A2);
            Engine : constant Godot.Transform3D := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D * int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D / int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Transform3D := Godot."/" (A1, A2);
            Engine : constant Godot.Transform3D := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D / int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D * float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Transform3D := Godot."*" (A1, A2);
            Engine : constant Godot.Transform3D := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D * float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D / float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Transform3D := Godot."/" (A1, A2);
            Engine : constant Godot.Transform3D := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D / float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D * Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D * Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Transform3D * Transform3D
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Transform3D := Next;
            Native : constant Godot.Transform3D := Godot."*" (A1, A2);
            Engine : constant Godot.Transform3D := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Transform3D * Transform3D ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color.clamp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            A3 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot.Clamp (A1, A2, A3);
            Engine : constant Godot.Color := Engine_Math.Clamp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Color.clamp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color.inverted
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot.Inverted (A1);
            Engine : constant Godot.Color := Engine_Math.Inverted (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Color.inverted ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color.lerp
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Color := Godot.Lerp (A1, A2, A3);
            Engine : constant Godot.Color := Engine_Math.Lerp (A1, A2, A3);
         begin
            if not Close (Native, Engine) then
               Report ("Color.lerp ("
                       & A1'Image & " ; "
                       & A2'Image & " ; "
                       & A3'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color.lightened
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Color := Godot.Lightened (A1, A2);
            Engine : constant Godot.Color := Engine_Math.Lightened (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Color.lightened ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color.darkened
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Color := Godot.Darkened (A1, A2);
            Engine : constant Godot.Color := Engine_Math.Darkened (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Color.darkened ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color.blend
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot.Blend (A1, A2);
            Engine : constant Godot.Color := Engine_Math.Blend (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Color.blend ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color.get_luminance
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            Native : constant Long_Float := Godot.Get_Luminance (A1);
            Engine : constant Long_Float := Engine_Math.Get_Luminance (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Color.get_luminance ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color.srgb_to_linear
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot.Srgb_To_Linear (A1);
            Engine : constant Godot.Color := Engine_Math.Srgb_To_Linear (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Color.srgb_to_linear ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color.linear_to_srgb
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot.Linear_To_Srgb (A1);
            Engine : constant Godot.Color := Engine_Math.Linear_To_Srgb (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Color.linear_to_srgb ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color.is_equal_approx
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
            Engine : constant Boolean := Engine_Math.Is_Equal_Approx (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Color.is_equal_approx ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color unary-
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."-" (A1);
            Engine : constant Godot.Color := Engine_Math."-" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Color unary- ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color unary+
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."+" (A1);
            Engine : constant Godot.Color := Engine_Math."+" (A1);
         begin
            if not Close (Native, Engine) then
               Report ("Color unary+ ("
                       & A1'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color * int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Color := Godot."*" (A1, A2);
            Engine : constant Godot.Color := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Color * int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color / int
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Color := Godot."/" (A1, A2);
            Engine : constant Godot.Color := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Color / int ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color * float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Color := Godot."*" (A1, A2);
            Engine : constant Godot.Color := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Color * float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color / float
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Color := Godot."/" (A1, A2);
            Engine : constant Godot.Color := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Color / float ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color + Color
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."+" (A1, A2);
            Engine : constant Godot.Color := Engine_Math."+" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Color + Color ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color - Color
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."-" (A1, A2);
            Engine : constant Godot.Color := Engine_Math."-" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Color - Color ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color * Color
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."*" (A1, A2);
            Engine : constant Godot.Color := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Color * Color ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  Color / Color
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."/" (A1, A2);
            Engine : constant Godot.Color := Engine_Math."/" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("Color / Color ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  int * Vector2
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("int * Vector2 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  int * Vector2i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."*" (A1, A2);
            Engine : constant Godot.Vector2i := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("int * Vector2i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  int * Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("int * Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  int * Vector3i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3i := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("int * Vector3i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  int * Vector4
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("int * Vector4 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  int * Vector4i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."*" (A1, A2);
            Engine : constant Godot.Vector4i := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("int * Vector4i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  int * Quaternion
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."*" (A1, A2);
            Engine : constant Godot.Quaternion := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("int * Quaternion ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  int * Color
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."*" (A1, A2);
            Engine : constant Godot.Color := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("int * Color ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  float * Vector2
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("float * Vector2 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  float * Vector2i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector2 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("float * Vector2i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  float * Vector3
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("float * Vector3 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  float * Vector3i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector3 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("float * Vector3i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  float * Vector4
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("float * Vector4 ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  float * Vector4i
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
            Engine : constant Godot.Vector4 := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("float * Vector4i ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  float * Quaternion
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."*" (A1, A2);
            Engine : constant Godot.Quaternion := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("float * Quaternion ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

      --  float * Color
      Checked := Checked + 1;
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."*" (A1, A2);
            Engine : constant Godot.Color := Engine_Math."*" (A1, A2);
         begin
            if not Close (Native, Engine) then
               Report ("float * Color ("
                       & A1'Image & " ; "
                       & A2'Image
                       & ") is " & Native'Image
                       & " but the engine says " & Engine'Image);
               Failed := Failed + 1;
               exit;
            end if;
         end;
      end loop;

   end Check;

   --------------
   -- Exercise --
   --------------

   procedure Exercise (Trials : Positive; Calls : out Natural) is
   begin
      Ada.Numerics.Float_Random.Reset (Dice, 2026);
      Calls := 0;
      --  Vector2 (Vector2i)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2 := Godot.To_Vector2 (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.angle
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Angle (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.angle_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Angle_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.angle_to_point
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Angle_To_Point (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.direction_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Direction_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.distance_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.distance_squared_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Distance_Squared_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.length
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Length (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.length_squared
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Length_Squared (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.limit_length
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Limit_Length (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.normalized
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Normalized (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.is_normalized
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot.Is_Normalized (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.is_equal_approx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.is_zero_approx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot.Is_Zero_Approx (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.is_finite
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.inverse
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Inverse (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.posmod
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Posmod (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.posmodv
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Posmodv (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.project
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Project (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.lerp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Lerp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.slerp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Slerp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.max_axis_index
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Long_Long_Integer := Godot.Max_Axis_Index (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.min_axis_index
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Long_Long_Integer := Godot.Min_Axis_Index (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.move_toward
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Move_Toward (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.rotated
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Rotated (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.orthogonal
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Orthogonal (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.floor
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Floor (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.ceil
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Ceil (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.round
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Round (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.aspect
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Aspect (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.dot
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Dot (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.slide
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next_Unit;
            Native : constant Godot.Vector2 := Godot.Slide (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.bounce
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next_Unit;
            Native : constant Godot.Vector2 := Godot.Bounce (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.reflect
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next_Unit;
            Native : constant Godot.Vector2 := Godot.Reflect (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.cross
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Long_Float := Godot.Cross (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.abs
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Abs_Value (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.sign
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Sign (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.clamp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            A3 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Clamp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.clampf
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Clampf (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.snapped
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Snapped (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.snappedf
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Snappedf (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.min
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Min (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.minf
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Minf (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.max
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Max (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.maxf
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.Maxf (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2.from_angle
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot.From_Angle (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 unary-
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."-" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 unary+
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."+" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 * int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 / int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2 := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 * float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 / float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 < Vector2
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot."<" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 <= Vector2
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot."<=" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 > Vector2
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot.">" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 >= Vector2
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Boolean := Godot.">=" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 + Vector2
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."+" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 - Vector2
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."-" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 * Vector2
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 / Vector2
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2 * Transform2D
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            A2 : constant Godot.Transform2D := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i (Vector2)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2i := Godot.To_Vector2i (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.aspect
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Long_Float := Godot.Aspect (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.max_axis_index
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Long_Long_Integer := Godot.Max_Axis_Index (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.min_axis_index
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Long_Long_Integer := Godot.Min_Axis_Index (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.distance_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.distance_squared_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Long_Long_Integer := Godot.Distance_Squared_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.length
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Long_Float := Godot.Length (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.length_squared
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Long_Long_Integer := Godot.Length_Squared (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.sign
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot.Sign (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.abs
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot.Abs_Value (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.clamp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            A3 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot.Clamp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.clampi
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            A3 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot.Clampi (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.snapped
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot.Snapped (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.snappedi
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot.Snappedi (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.min
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot.Min (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.mini
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot.Mini (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.max
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot.Max (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i.maxi
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot.Maxi (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i unary-
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."-" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i unary+
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."+" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i * int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i / int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i % int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector2i := Godot."rem" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i * float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i / float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector2 := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i < Vector2i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Boolean := Godot."<" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i <= Vector2i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Boolean := Godot."<=" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i > Vector2i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Boolean := Godot.">" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i >= Vector2i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Boolean := Godot.">=" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i + Vector2i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."+" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i - Vector2i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."-" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i * Vector2i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i / Vector2i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector2i % Vector2i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector2i := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."rem" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 (Vector3i)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3 := Godot.To_Vector3 (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.min_axis_index
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Long_Long_Integer := Godot.Min_Axis_Index (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.max_axis_index
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Long_Long_Integer := Godot.Max_Axis_Index (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.angle_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Angle_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.signed_angle_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Godot.Vector3 := Next_Unit;
            Native : constant Long_Float := Godot.Signed_Angle_To (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.direction_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Direction_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.distance_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.distance_squared_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Distance_Squared_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.length
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Length (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.length_squared
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Length_Squared (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.limit_length
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Limit_Length (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.normalized
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Normalized (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.is_normalized
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.Is_Normalized (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.is_equal_approx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.is_zero_approx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.Is_Zero_Approx (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.is_finite
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.inverse
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Inverse (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.clamp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Clamp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.clampf
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Clampf (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.snapped
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Snapped (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.snappedf
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Snappedf (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.rotated
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Rotated (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.lerp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Lerp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.slerp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Slerp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.move_toward
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Move_Toward (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.dot
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Dot (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.cross
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Cross (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.outer
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Basis := Godot.Outer (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.abs
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Abs_Value (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.floor
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Floor (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.ceil
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Ceil (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.round
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Round (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.posmod
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Posmod (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.posmodv
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Posmodv (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.project
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Project (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.slide
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            Native : constant Godot.Vector3 := Godot.Slide (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.bounce
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            Native : constant Godot.Vector3 := Godot.Bounce (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.reflect
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            Native : constant Godot.Vector3 := Godot.Reflect (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.sign
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Sign (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.min
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Min (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.minf
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Minf (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.max
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Max (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3.maxf
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot.Maxf (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 unary-
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."-" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 unary+
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."+" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 * int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 / int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3 := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 * float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 / float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 < Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot."<" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 <= Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot."<=" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 > Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.">" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 >= Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.">=" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 + Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."+" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 - Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."-" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 * Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 / Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 * Quaternion
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 * Basis
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Basis := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3 * Transform3D
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Transform3D := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i (Vector3)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3i := Godot.To_Vector3i (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.min_axis_index
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Long_Long_Integer := Godot.Min_Axis_Index (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.max_axis_index
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Long_Long_Integer := Godot.Max_Axis_Index (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.distance_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.distance_squared_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Long_Long_Integer := Godot.Distance_Squared_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.length
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Long_Float := Godot.Length (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.length_squared
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Long_Long_Integer := Godot.Length_Squared (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.sign
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot.Sign (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.abs
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot.Abs_Value (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.clamp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            A3 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot.Clamp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.clampi
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            A3 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot.Clampi (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.snapped
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot.Snapped (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.snappedi
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot.Snappedi (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.min
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot.Min (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.mini
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot.Mini (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.max
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot.Max (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i.maxi
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot.Maxi (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i unary-
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."-" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i unary+
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."+" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i * int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i / int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i % int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector3i := Godot."rem" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i * float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i / float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector3 := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i < Vector3i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Boolean := Godot."<" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i <= Vector3i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Boolean := Godot."<=" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i > Vector3i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Boolean := Godot.">" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i >= Vector3i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Boolean := Godot.">=" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i + Vector3i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."+" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i - Vector3i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."-" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i * Vector3i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i / Vector3i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector3i % Vector3i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3i := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."rem" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D (float ; Vector2)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Transform2D := Godot.To_Transform2D (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.inverse
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Godot.Transform2D := Godot.Inverse (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.affine_inverse
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Godot.Transform2D := Godot.Affine_Inverse (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.get_rotation
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Long_Float := Godot.Get_Rotation (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.get_origin
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Godot.Vector2 := Godot.Get_Origin (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.get_scale
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Godot.Vector2 := Godot.Get_Scale (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.get_skew
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Long_Float := Godot.Get_Skew (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.orthonormalized
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Godot.Transform2D := Godot.Orthonormalized (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.rotated
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Transform2D := Godot.Rotated (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.rotated_local
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Transform2D := Godot.Rotated_Local (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.scaled
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Transform2D := Godot.Scaled (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.scaled_local
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Transform2D := Godot.Scaled_Local (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.translated
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Transform2D := Godot.Translated (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.translated_local
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Transform2D := Godot.Translated_Local (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.determinant
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Long_Float := Godot.Determinant (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.basis_xform
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Basis_Xform (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.basis_xform_inv
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot.Basis_Xform_Inv (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.is_conformal
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Boolean := Godot.Is_Conformal (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.is_equal_approx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Transform2D := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D.is_finite
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D * int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Transform2D := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D / int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Transform2D := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D * float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Transform2D := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D / float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Transform2D := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D * Vector2
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform2D * Transform2D
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform2D := Next;
            A2 : constant Godot.Transform2D := Next;
            Native : constant Godot.Transform2D := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 (Vector4i)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4 := Godot.To_Vector4 (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.min_axis_index
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Long_Long_Integer := Godot.Min_Axis_Index (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.max_axis_index
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Long_Long_Integer := Godot.Max_Axis_Index (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.length
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Long_Float := Godot.Length (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.length_squared
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Long_Float := Godot.Length_Squared (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.abs
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Abs_Value (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.sign
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Sign (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.floor
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Floor (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.ceil
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Ceil (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.round
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Round (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.lerp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot.Lerp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.posmod
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot.Posmod (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.posmodv
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Posmodv (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.snapped
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Snapped (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.snappedf
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot.Snappedf (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.clamp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            A3 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Clamp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.clampf
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot.Clampf (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.normalized
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Normalized (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.is_normalized
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot.Is_Normalized (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.direction_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Direction_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.distance_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.distance_squared_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Long_Float := Godot.Distance_Squared_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.dot
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Long_Float := Godot.Dot (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.inverse
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Inverse (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.is_equal_approx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.is_zero_approx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot.Is_Zero_Approx (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.is_finite
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.min
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Min (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.minf
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot.Minf (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.max
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot.Max (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4.maxf
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot.Maxf (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 unary-
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."-" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 unary+
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."+" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 * int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 / int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4 := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 * float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 / float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 < Vector4
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot."<" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 <= Vector4
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot."<=" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 > Vector4
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot.">" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 >= Vector4
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Boolean := Godot.">=" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 + Vector4
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."+" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 - Vector4
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."-" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 * Vector4
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4 / Vector4
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i (Vector4)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4i := Godot.To_Vector4i (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.min_axis_index
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Long_Long_Integer := Godot.Min_Axis_Index (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.max_axis_index
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Long_Long_Integer := Godot.Max_Axis_Index (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.length
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Long_Float := Godot.Length (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.length_squared
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Long_Long_Integer := Godot.Length_Squared (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.sign
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot.Sign (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.abs
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot.Abs_Value (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.clamp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            A3 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot.Clamp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.clampi
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            A3 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot.Clampi (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.snapped
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot.Snapped (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.snappedi
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot.Snappedi (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.min
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot.Min (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.mini
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot.Mini (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.max
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot.Max (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.maxi
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot.Maxi (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.distance_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i.distance_squared_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Long_Long_Integer := Godot.Distance_Squared_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i unary-
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."-" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i unary+
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."+" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i * int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i / int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i % int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Vector4i := Godot."rem" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i * float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i / float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Vector4 := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i < Vector4i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Boolean := Godot."<" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i <= Vector4i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Boolean := Godot."<=" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i > Vector4i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Boolean := Godot.">" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i >= Vector4i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Boolean := Godot.">=" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i + Vector4i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."+" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i - Vector4i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."-" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i * Vector4i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i / Vector4i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Vector4i % Vector4i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector4i := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."rem" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane (Vector3)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next_Unit;
            Native : constant Godot.Plane := Godot.To_Plane (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane (Vector3 ; Vector3)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next_Unit;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Plane := Godot.To_Plane (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane (Vector3 ; Vector3 ; Vector3)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Godot.Vector3 := Next;
            Native : constant Godot.Plane := Godot.To_Plane (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane (float ; float ; float ; float)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Long_Float := Next;
            A3 : constant Long_Float := Next;
            A4 : constant Long_Float := Next;
            Native : constant Godot.Plane := Godot.To_Plane (A1, A2, A3, A4);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane.normalized
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            Native : constant Godot.Plane := Godot.Normalized (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane.get_center
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            Native : constant Godot.Vector3 := Godot.Get_Center (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane.is_equal_approx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            A2 : constant Godot.Plane := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane.is_finite
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane.is_point_over
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Boolean := Godot.Is_Point_Over (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane.distance_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Distance_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane.has_point
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Long_Float := Next;
            Native : constant Boolean := Godot.Has_Point (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane.project
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot.Project (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane unary-
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            Native : constant Godot.Plane := Godot."-" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Plane unary+
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Plane := Next;
            Native : constant Godot.Plane := Godot."+" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion (Basis)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next_Rotation;
            Native : constant Godot.Quaternion := Godot.To_Quaternion (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion (Vector3 ; float)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next_Unit;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Quaternion := Godot.To_Quaternion (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.length
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Long_Float := Godot.Length (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.length_squared
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Long_Float := Godot.Length_Squared (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.normalized
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot.Normalized (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.is_normalized
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Boolean := Godot.Is_Normalized (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.is_equal_approx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.is_finite
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.inverse
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot.Inverse (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.angle_to
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Long_Float := Godot.Angle_To (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.dot
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Long_Float := Godot.Dot (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.slerp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Quaternion := Godot.Slerp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.get_euler
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Long_Long_Integer := Next_Order;
            Native : constant Godot.Vector3 := Godot.Get_Euler (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.from_euler
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Quaternion := Godot.From_Euler (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.get_axis
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Godot.Vector3 := Godot.Get_Axis (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion.get_angle
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Long_Float := Godot.Get_Angle (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion unary-
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."-" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion unary+
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."+" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion * int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Quaternion := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion / int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Quaternion := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion * float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Quaternion := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion / float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Quaternion := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion * Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion + Quaternion
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."+" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion - Quaternion
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."-" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Quaternion * Quaternion
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis (Quaternion)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Quaternion := Next;
            Native : constant Godot.Basis := Godot.To_Basis (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis (Vector3 ; float)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next_Unit;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Basis := Godot.To_Basis (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis (Vector3 ; Vector3 ; Vector3)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Godot.Vector3 := Next;
            Native : constant Godot.Basis := Godot.To_Basis (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.inverse
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Godot.Basis := Godot.Inverse (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.transposed
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Godot.Basis := Godot.Transposed (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.orthonormalized
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Godot.Basis := Godot.Orthonormalized (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.determinant
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Long_Float := Godot.Determinant (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.rotated
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Basis := Godot.Rotated (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.scaled
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Basis := Godot.Scaled (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.scaled_local
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Basis := Godot.Scaled_Local (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.get_scale
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Godot.Vector3 := Godot.Get_Scale (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.get_euler
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Long_Long_Integer := Next_Order;
            Native : constant Godot.Vector3 := Godot.Get_Euler (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.tdotx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Tdotx (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.tdoty
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Tdoty (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.tdotz
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Long_Float := Godot.Tdotz (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.slerp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next_Rotation;
            A2 : constant Godot.Basis := Next_Rotation;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Basis := Godot.Slerp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.is_conformal
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Boolean := Godot.Is_Conformal (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.is_equal_approx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Basis := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.is_finite
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.is_orthonormal
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            Native : constant Boolean := Godot.Is_Orthonormal (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.get_rotation_quaternion
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next_Scaled;
            Native : constant Godot.Quaternion := Godot.Get_Rotation_Quaternion (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.looking_at
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Boolean := Next;
            Native : constant Godot.Basis := Godot.Looking_At (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.from_scale
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            Native : constant Godot.Basis := Godot.From_Scale (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis.from_euler
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Long_Long_Integer := Next_Order;
            Native : constant Godot.Basis := Godot.From_Euler (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis * int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Basis := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis / int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Basis := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis * float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Basis := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis / float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Basis := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis * Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Basis * Basis
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Basis := Next;
            A2 : constant Godot.Basis := Next;
            Native : constant Godot.Basis := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D (Vector3 ; Vector3 ; Vector3 ; Vector3)
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Vector3 := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Godot.Vector3 := Next;
            A4 : constant Godot.Vector3 := Next;
            Native : constant Godot.Transform3D := Godot.To_Transform3D (A1, A2, A3, A4);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.inverse
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            Native : constant Godot.Transform3D := Godot.Inverse (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.affine_inverse
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            Native : constant Godot.Transform3D := Godot.Affine_Inverse (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.orthonormalized
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            Native : constant Godot.Transform3D := Godot.Orthonormalized (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.rotated
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Transform3D := Godot.Rotated (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.rotated_local
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next_Unit;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Transform3D := Godot.Rotated_Local (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.scaled
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Transform3D := Godot.Scaled (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.scaled_local
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Transform3D := Godot.Scaled_Local (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.translated
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Transform3D := Godot.Translated (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.translated_local
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Transform3D := Godot.Translated_Local (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.looking_at
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next;
            A3 : constant Godot.Vector3 := Next;
            A4 : constant Boolean := Next;
            Native : constant Godot.Transform3D := Godot.Looking_At (A1, A2, A3, A4);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.interpolate_with
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next_Scaled;
            A2 : constant Godot.Transform3D := Next_Scaled;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Transform3D := Godot.Interpolate_With (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.is_equal_approx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Transform3D := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D.is_finite
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            Native : constant Boolean := Godot.Is_Finite (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D * int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Transform3D := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D / int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Transform3D := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D * float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Transform3D := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D / float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Transform3D := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D * Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Transform3D * Transform3D
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Transform3D := Next;
            A2 : constant Godot.Transform3D := Next;
            Native : constant Godot.Transform3D := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color.clamp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            A3 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot.Clamp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color.inverted
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot.Inverted (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color.lerp
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            A3 : constant Long_Float := Next;
            Native : constant Godot.Color := Godot.Lerp (A1, A2, A3);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color.lightened
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Color := Godot.Lightened (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color.darkened
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Color := Godot.Darkened (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color.blend
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot.Blend (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color.get_luminance
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            Native : constant Long_Float := Godot.Get_Luminance (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color.srgb_to_linear
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot.Srgb_To_Linear (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color.linear_to_srgb
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot.Linear_To_Srgb (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color.is_equal_approx
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Boolean := Godot.Is_Equal_Approx (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color unary-
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."-" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color unary+
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."+" (A1);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color * int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Color := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color / int
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Long_Long_Integer := Next;
            Native : constant Godot.Color := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color * float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Color := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color / float
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Long_Float := Next;
            Native : constant Godot.Color := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color + Color
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."+" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color - Color
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."-" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color * Color
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  Color / Color
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Godot.Color := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."/" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  int * Vector2
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  int * Vector2i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2i := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  int * Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  int * Vector3i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3i := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  int * Vector4
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  int * Vector4i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4i := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  int * Quaternion
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  int * Color
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Long_Integer := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  float * Vector2
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector2 := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  float * Vector2i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector2i := Next;
            Native : constant Godot.Vector2 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  float * Vector3
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector3 := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  float * Vector3i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector3i := Next;
            Native : constant Godot.Vector3 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  float * Vector4
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector4 := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  float * Vector4i
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Vector4i := Next;
            Native : constant Godot.Vector4 := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  float * Quaternion
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Quaternion := Next;
            Native : constant Godot.Quaternion := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

      --  float * Color
      for Trial in 1 .. Trials loop
         declare
            A1 : constant Long_Float := Next;
            A2 : constant Godot.Color := Next;
            Native : constant Godot.Color := Godot."*" (A1, A2);
         begin
            Sink (Native'Image);
         end;
      end loop;
      Calls := Calls + Trials;

   end Exercise;

   ----------------------------
   -- The engine's versions --
   ----------------------------

   Vector2_Constructor_2 : Runtime.Constructor_Cache;

   function To_Vector2 (From : Godot.Vector2i) return Godot.Vector2 is
      From_Argument : aliased constant Godot.Vector2i := From;
   begin
      return Result : Godot.Vector2 do
         Runtime.Construct (Vector2_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Vector2;

   Vector2_Angle_Method : Runtime.Builtin_Method_Cache;

   function Angle (Self : Godot.Vector2) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Angle_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "angle", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Angle;

   Vector2_Angle_To_Method : Runtime.Builtin_Method_Cache;

   function Angle_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Angle_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "angle_to", 3819070308,
         Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Angle_To;

   Vector2_Angle_To_Point_Method : Runtime.Builtin_Method_Cache;

   function Angle_To_Point (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Angle_To_Point_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "angle_to_point",
         3819070308, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Angle_To_Point;

   Vector2_Direction_To_Method : Runtime.Builtin_Method_Cache;

   function Direction_To (Self : Godot.Vector2; To : Godot.Vector2) return Godot.Vector2 is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Direction_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "direction_to",
         2026743667, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Direction_To;

   Vector2_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "distance_to",
         3819070308, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Vector2_Distance_Squared_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_Squared_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Distance_Squared_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2,
         "distance_squared_to", 3819070308, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_Squared_To;

   Vector2_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Vector2) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Vector2_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Vector2) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "length_squared",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length_Squared;

   Vector2_Limit_Length_Method : Runtime.Builtin_Method_Cache;

   function Limit_Length (Self : Godot.Vector2; Length : Long_Float := 1.0) return Godot.Vector2 is
      Length_Argument : aliased constant Long_Float := Length;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Limit_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "limit_length",
         2544004089, Self'Address, [Length_Argument'Address], Result'Address);
      return Result;
   end Limit_Length;

   Vector2_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Normalized (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "normalized",
         2428350749, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Normalized;

   Vector2_Is_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Is_Normalized (Self : Godot.Vector2) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector2_Is_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "is_normalized",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Normalized;

   Vector2_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Vector2; To : Godot.Vector2) return Boolean is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector2_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "is_equal_approx",
         3190634762, Self'Address, [To_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Vector2_Is_Zero_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Zero_Approx (Self : Godot.Vector2) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector2_Is_Zero_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "is_zero_approx",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Zero_Approx;

   Vector2_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Vector2) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector2_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "is_finite", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Vector2_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "inverse", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Vector2_Posmod_Method : Runtime.Builtin_Method_Cache;

   function Posmod (Self : Godot.Vector2; Mod_Value : Long_Float) return Godot.Vector2 is
      Mod_Value_Argument : aliased constant Long_Float := Mod_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Posmod_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "posmod", 2544004089,
         Self'Address, [Mod_Value_Argument'Address], Result'Address);
      return Result;
   end Posmod;

   Vector2_Posmodv_Method : Runtime.Builtin_Method_Cache;

   function Posmodv (Self : Godot.Vector2; Modv : Godot.Vector2) return Godot.Vector2 is
      Modv_Argument : aliased constant Godot.Vector2 := Modv;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Posmodv_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "posmodv", 2026743667,
         Self'Address, [Modv_Argument'Address], Result'Address);
      return Result;
   end Posmodv;

   Vector2_Project_Method : Runtime.Builtin_Method_Cache;

   function Project (Self : Godot.Vector2; B : Godot.Vector2) return Godot.Vector2 is
      B_Argument : aliased constant Godot.Vector2 := B;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Project_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "project", 2026743667,
         Self'Address, [B_Argument'Address], Result'Address);
      return Result;
   end Project;

   Vector2_Lerp_Method : Runtime.Builtin_Method_Cache;

   function Lerp
     (Self   : Godot.Vector2;
      To     : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2 is
      To_Argument : aliased constant Godot.Vector2 := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Lerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "lerp", 4250033116,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Lerp;

   Vector2_Slerp_Method : Runtime.Builtin_Method_Cache;

   function Slerp
     (Self   : Godot.Vector2;
      To     : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2 is
      To_Argument : aliased constant Godot.Vector2 := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Slerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "slerp", 4250033116,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Slerp;

   Vector2_Max_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Max_Axis_Index (Self : Godot.Vector2) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector2_Max_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "max_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Max_Axis_Index;

   Vector2_Min_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Min_Axis_Index (Self : Godot.Vector2) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector2_Min_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "min_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Min_Axis_Index;

   Vector2_Move_Toward_Method : Runtime.Builtin_Method_Cache;

   function Move_Toward
     (Self        : Godot.Vector2;
      To          : Godot.Vector2;
      Delta_Value : Long_Float) return Godot.Vector2 is
      To_Argument : aliased constant Godot.Vector2 := To;
      Delta_Value_Argument : aliased constant Long_Float := Delta_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Move_Toward_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "move_toward",
         4250033116, Self'Address, [To_Argument'Address, Delta_Value_Argument'Address], Result'Address);
      return Result;
   end Move_Toward;

   Vector2_Rotated_Method : Runtime.Builtin_Method_Cache;

   function Rotated (Self : Godot.Vector2; Angle : Long_Float) return Godot.Vector2 is
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Rotated_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "rotated", 2544004089,
         Self'Address, [Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated;

   Vector2_Orthogonal_Method : Runtime.Builtin_Method_Cache;

   function Orthogonal (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Orthogonal_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "orthogonal",
         2428350749, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Orthogonal;

   Vector2_Floor_Method : Runtime.Builtin_Method_Cache;

   function Floor (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Floor_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "floor", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Floor;

   Vector2_Ceil_Method : Runtime.Builtin_Method_Cache;

   function Ceil (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Ceil_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "ceil", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Ceil;

   Vector2_Round_Method : Runtime.Builtin_Method_Cache;

   function Round (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Round_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "round", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Round;

   Vector2_Aspect_Method : Runtime.Builtin_Method_Cache;

   function Aspect (Self : Godot.Vector2) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Aspect_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "aspect", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Aspect;

   Vector2_Dot_Method : Runtime.Builtin_Method_Cache;

   function Dot (Self : Godot.Vector2; With_Value : Godot.Vector2) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector2 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Dot_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "dot", 3819070308,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Dot;

   Vector2_Slide_Method : Runtime.Builtin_Method_Cache;

   function Slide (Self : Godot.Vector2; N : Godot.Vector2) return Godot.Vector2 is
      N_Argument : aliased constant Godot.Vector2 := N;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Slide_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "slide", 2026743667,
         Self'Address, [N_Argument'Address], Result'Address);
      return Result;
   end Slide;

   Vector2_Bounce_Method : Runtime.Builtin_Method_Cache;

   function Bounce (Self : Godot.Vector2; N : Godot.Vector2) return Godot.Vector2 is
      N_Argument : aliased constant Godot.Vector2 := N;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Bounce_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "bounce", 2026743667,
         Self'Address, [N_Argument'Address], Result'Address);
      return Result;
   end Bounce;

   Vector2_Reflect_Method : Runtime.Builtin_Method_Cache;

   function Reflect (Self : Godot.Vector2; Line : Godot.Vector2) return Godot.Vector2 is
      Line_Argument : aliased constant Godot.Vector2 := Line;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Reflect_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "reflect", 2026743667,
         Self'Address, [Line_Argument'Address], Result'Address);
      return Result;
   end Reflect;

   Vector2_Cross_Method : Runtime.Builtin_Method_Cache;

   function Cross (Self : Godot.Vector2; With_Value : Godot.Vector2) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector2 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Cross_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "cross", 3819070308,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Cross;

   Vector2_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "abs", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector2_Sign_Method : Runtime.Builtin_Method_Cache;

   function Sign (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Sign_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "sign", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sign;

   Vector2_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Vector2;
      Min  : Godot.Vector2;
      Max  : Godot.Vector2) return Godot.Vector2 is
      Min_Argument : aliased constant Godot.Vector2 := Min;
      Max_Argument : aliased constant Godot.Vector2 := Max;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "clamp", 318031021,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Vector2_Clampf_Method : Runtime.Builtin_Method_Cache;

   function Clampf
     (Self : Godot.Vector2;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector2 is
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Clampf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "clampf", 3464402636,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clampf;

   Vector2_Snapped_Method : Runtime.Builtin_Method_Cache;

   function Snapped (Self : Godot.Vector2; Step : Godot.Vector2) return Godot.Vector2 is
      Step_Argument : aliased constant Godot.Vector2 := Step;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Snapped_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "snapped", 2026743667,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snapped;

   Vector2_Snappedf_Method : Runtime.Builtin_Method_Cache;

   function Snappedf (Self : Godot.Vector2; Step : Long_Float) return Godot.Vector2 is
      Step_Argument : aliased constant Long_Float := Step;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Snappedf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "snappedf", 2544004089,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snappedf;

   Vector2_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.Vector2; With_Value : Godot.Vector2) return Godot.Vector2 is
      With_Value_Argument : aliased constant Godot.Vector2 := With_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "min", 2026743667,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Min;

   Vector2_Minf_Method : Runtime.Builtin_Method_Cache;

   function Minf (Self : Godot.Vector2; With_Value : Long_Float) return Godot.Vector2 is
      With_Value_Argument : aliased constant Long_Float := With_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Minf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "minf", 2544004089,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Minf;

   Vector2_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.Vector2; With_Value : Godot.Vector2) return Godot.Vector2 is
      With_Value_Argument : aliased constant Godot.Vector2 := With_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "max", 2026743667,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Max;

   Vector2_Maxf_Method : Runtime.Builtin_Method_Cache;

   function Maxf (Self : Godot.Vector2; With_Value : Long_Float) return Godot.Vector2 is
      With_Value_Argument : aliased constant Long_Float := With_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Maxf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "maxf", 2544004089,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Maxf;

   Vector2_From_Angle_Method : Runtime.Builtin_Method_Cache;

   function From_Angle (Angle : Long_Float) return Godot.Vector2 is
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_From_Angle_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "from_angle", 889263119,
         System.Null_Address, [Angle_Argument'Address], Result'Address);
      return Result;
   end From_Angle;

   Vector2_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Vector2_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Vector2_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2; Right : Long_Long_Integer) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector2; Right : Long_Long_Integer) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector2_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2; Right : Long_Float) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector2; Right : Long_Float) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector2_LESS_Vector2 : Runtime.Operator_Cache;

   function "<" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2_LESS_Vector2, Thin.GDEXTENSION_VARIANT_OP_LESS, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   Vector2_LESS_EQUAL_Vector2 : Runtime.Operator_Cache;

   function "<=" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2_LESS_EQUAL_Vector2, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   Vector2_GREATER_Vector2 : Runtime.Operator_Cache;

   function ">" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2_GREATER_Vector2, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   Vector2_GREATER_EQUAL_Vector2 : Runtime.Operator_Cache;

   function ">=" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2_GREATER_EQUAL_Vector2, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Vector2_ADD_Vector2 : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_ADD_Vector2, Thin.GDEXTENSION_VARIANT_OP_ADD, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Vector2_SUBTRACT_Vector2 : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_SUBTRACT_Vector2, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Vector2_MULTIPLY_Vector2 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_MULTIPLY_Vector2, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2_DIVIDE_Vector2 : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_DIVIDE_Vector2, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector2_MULTIPLY_Transform2D : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2; Right : Godot.Transform2D) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Transform2D := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_MULTIPLY_Transform2D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2i_Constructor_2 : Runtime.Constructor_Cache;

   function To_Vector2i (From : Godot.Vector2) return Godot.Vector2i is
      From_Argument : aliased constant Godot.Vector2 := From;
   begin
      return Result : Godot.Vector2i do
         Runtime.Construct (Vector2i_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Vector2i;

   Vector2i_Aspect_Method : Runtime.Builtin_Method_Cache;

   function Aspect (Self : Godot.Vector2i) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2i_Aspect_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "aspect", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Aspect;

   Vector2i_Max_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Max_Axis_Index (Self : Godot.Vector2i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector2i_Max_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "max_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Max_Axis_Index;

   Vector2i_Min_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Min_Axis_Index (Self : Godot.Vector2i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector2i_Min_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "min_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Min_Axis_Index;

   Vector2i_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Vector2i; To : Godot.Vector2i) return Long_Float is
      To_Argument : aliased constant Godot.Vector2i := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2i_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "distance_to",
         707501214, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Vector2i_Distance_Squared_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_Squared_To (Self : Godot.Vector2i; To : Godot.Vector2i) return Long_Long_Integer is
      To_Argument : aliased constant Godot.Vector2i := To;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector2i_Distance_Squared_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I,
         "distance_squared_to", 1130029528, Self'Address, [To_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Distance_Squared_To;

   Vector2i_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Vector2i) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2i_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Vector2i_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Vector2i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector2i_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "length_squared",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Length_Squared;

   Vector2i_Sign_Method : Runtime.Builtin_Method_Cache;

   function Sign (Self : Godot.Vector2i) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Sign_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "sign", 3444277866,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sign;

   Vector2i_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Vector2i) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "abs", 3444277866,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector2i_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Vector2i;
      Min  : Godot.Vector2i;
      Max  : Godot.Vector2i) return Godot.Vector2i is
      Min_Argument : aliased constant Godot.Vector2i := Min;
      Max_Argument : aliased constant Godot.Vector2i := Max;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "clamp", 186568249,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Vector2i_Clampi_Method : Runtime.Builtin_Method_Cache;

   function Clampi
     (Self : Godot.Vector2i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector2i is
      Min_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min);
      Max_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Clampi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "clampi", 3686769569,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clampi;

   Vector2i_Snapped_Method : Runtime.Builtin_Method_Cache;

   function Snapped (Self : Godot.Vector2i; Step : Godot.Vector2i) return Godot.Vector2i is
      Step_Argument : aliased constant Godot.Vector2i := Step;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Snapped_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "snapped", 1735278196,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snapped;

   Vector2i_Snappedi_Method : Runtime.Builtin_Method_Cache;

   function Snappedi (Self : Godot.Vector2i; Step : Long_Long_Integer) return Godot.Vector2i is
      Step_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Step);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Snappedi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "snappedi", 2161988953,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snappedi;

   Vector2i_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.Vector2i; With_Value : Godot.Vector2i) return Godot.Vector2i is
      With_Value_Argument : aliased constant Godot.Vector2i := With_Value;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "min", 1735278196,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Min;

   Vector2i_Mini_Method : Runtime.Builtin_Method_Cache;

   function Mini (Self : Godot.Vector2i; With_Value : Long_Long_Integer) return Godot.Vector2i is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Mini_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "mini", 2161988953,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Mini;

   Vector2i_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.Vector2i; With_Value : Godot.Vector2i) return Godot.Vector2i is
      With_Value_Argument : aliased constant Godot.Vector2i := With_Value;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "max", 1735278196,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Max;

   Vector2i_Maxi_Method : Runtime.Builtin_Method_Cache;

   function Maxi (Self : Godot.Vector2i; With_Value : Long_Long_Integer) return Godot.Vector2i is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Maxi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "maxi", 2161988953,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Maxi;

   Vector2i_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Vector2i_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Vector2i_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2i_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector2i_MODULE_int : Runtime.Operator_Cache;

   function "rem" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_MODULE_int, Thin.GDEXTENSION_VARIANT_OP_MODULE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "rem";

   Vector2i_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2i; Right : Long_Float) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2i_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2i_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector2i; Right : Long_Float) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2i_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector2i_LESS_Vector2i : Runtime.Operator_Cache;

   function "<" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2i_LESS_Vector2i, Thin.GDEXTENSION_VARIANT_OP_LESS,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   Vector2i_LESS_EQUAL_Vector2i : Runtime.Operator_Cache;

   function "<=" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2i_LESS_EQUAL_Vector2i, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   Vector2i_GREATER_Vector2i : Runtime.Operator_Cache;

   function ">" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2i_GREATER_Vector2i, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   Vector2i_GREATER_EQUAL_Vector2i : Runtime.Operator_Cache;

   function ">=" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2i_GREATER_EQUAL_Vector2i, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Vector2i_ADD_Vector2i : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_ADD_Vector2i, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Vector2i_SUBTRACT_Vector2i : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_SUBTRACT_Vector2i, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Vector2i_MULTIPLY_Vector2i : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_MULTIPLY_Vector2i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2i_DIVIDE_Vector2i : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_DIVIDE_Vector2i, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector2i_MODULE_Vector2i : Runtime.Operator_Cache;

   function "rem" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_MODULE_Vector2i, Thin.GDEXTENSION_VARIANT_OP_MODULE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "rem";

   Vector3_Constructor_2 : Runtime.Constructor_Cache;

   function To_Vector3 (From : Godot.Vector3i) return Godot.Vector3 is
      From_Argument : aliased constant Godot.Vector3i := From;
   begin
      return Result : Godot.Vector3 do
         Runtime.Construct (Vector3_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Vector3;

   Vector3_Min_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Min_Axis_Index (Self : Godot.Vector3) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector3_Min_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "min_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Min_Axis_Index;

   Vector3_Max_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Max_Axis_Index (Self : Godot.Vector3) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector3_Max_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "max_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Max_Axis_Index;

   Vector3_Angle_To_Method : Runtime.Builtin_Method_Cache;

   function Angle_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float is
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Angle_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "angle_to", 1047977935,
         Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Angle_To;

   Vector3_Signed_Angle_To_Method : Runtime.Builtin_Method_Cache;

   function Signed_Angle_To
     (Self : Godot.Vector3;
      To   : Godot.Vector3;
      Axis : Godot.Vector3) return Long_Float is
      To_Argument : aliased constant Godot.Vector3 := To;
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Signed_Angle_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "signed_angle_to",
         2781412522, Self'Address, [To_Argument'Address, Axis_Argument'Address], Result'Address);
      return Result;
   end Signed_Angle_To;

   Vector3_Direction_To_Method : Runtime.Builtin_Method_Cache;

   function Direction_To (Self : Godot.Vector3; To : Godot.Vector3) return Godot.Vector3 is
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Direction_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "direction_to",
         2923479887, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Direction_To;

   Vector3_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float is
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "distance_to",
         1047977935, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Vector3_Distance_Squared_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_Squared_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float is
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Distance_Squared_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         "distance_squared_to", 1047977935, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_Squared_To;

   Vector3_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Vector3) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Vector3_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Vector3) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "length_squared",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length_Squared;

   Vector3_Limit_Length_Method : Runtime.Builtin_Method_Cache;

   function Limit_Length (Self : Godot.Vector3; Length : Long_Float := 1.0) return Godot.Vector3 is
      Length_Argument : aliased constant Long_Float := Length;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Limit_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "limit_length",
         514930144, Self'Address, [Length_Argument'Address], Result'Address);
      return Result;
   end Limit_Length;

   Vector3_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Normalized (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "normalized",
         1776574132, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Normalized;

   Vector3_Is_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Is_Normalized (Self : Godot.Vector3) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector3_Is_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "is_normalized",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Normalized;

   Vector3_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Vector3; To : Godot.Vector3) return Boolean is
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector3_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "is_equal_approx",
         1749054343, Self'Address, [To_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Vector3_Is_Zero_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Zero_Approx (Self : Godot.Vector3) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector3_Is_Zero_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "is_zero_approx",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Zero_Approx;

   Vector3_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Vector3) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector3_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "is_finite", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Vector3_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "inverse", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Vector3_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Vector3;
      Min  : Godot.Vector3;
      Max  : Godot.Vector3) return Godot.Vector3 is
      Min_Argument : aliased constant Godot.Vector3 := Min;
      Max_Argument : aliased constant Godot.Vector3 := Max;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "clamp", 4145107892,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Vector3_Clampf_Method : Runtime.Builtin_Method_Cache;

   function Clampf
     (Self : Godot.Vector3;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector3 is
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Clampf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "clampf", 2329594628,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clampf;

   Vector3_Snapped_Method : Runtime.Builtin_Method_Cache;

   function Snapped (Self : Godot.Vector3; Step : Godot.Vector3) return Godot.Vector3 is
      Step_Argument : aliased constant Godot.Vector3 := Step;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Snapped_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "snapped", 2923479887,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snapped;

   Vector3_Snappedf_Method : Runtime.Builtin_Method_Cache;

   function Snappedf (Self : Godot.Vector3; Step : Long_Float) return Godot.Vector3 is
      Step_Argument : aliased constant Long_Float := Step;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Snappedf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "snappedf", 514930144,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snappedf;

   Vector3_Rotated_Method : Runtime.Builtin_Method_Cache;

   function Rotated
     (Self  : Godot.Vector3;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Vector3 is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Rotated_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "rotated", 1682608829,
         Self'Address, [Axis_Argument'Address, Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated;

   Vector3_Lerp_Method : Runtime.Builtin_Method_Cache;

   function Lerp
     (Self   : Godot.Vector3;
      To     : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3 is
      To_Argument : aliased constant Godot.Vector3 := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Lerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "lerp", 1682608829,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Lerp;

   Vector3_Slerp_Method : Runtime.Builtin_Method_Cache;

   function Slerp
     (Self   : Godot.Vector3;
      To     : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3 is
      To_Argument : aliased constant Godot.Vector3 := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Slerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "slerp", 1682608829,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Slerp;

   Vector3_Move_Toward_Method : Runtime.Builtin_Method_Cache;

   function Move_Toward
     (Self        : Godot.Vector3;
      To          : Godot.Vector3;
      Delta_Value : Long_Float) return Godot.Vector3 is
      To_Argument : aliased constant Godot.Vector3 := To;
      Delta_Value_Argument : aliased constant Long_Float := Delta_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Move_Toward_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "move_toward",
         1682608829, Self'Address, [To_Argument'Address, Delta_Value_Argument'Address], Result'Address);
      return Result;
   end Move_Toward;

   Vector3_Dot_Method : Runtime.Builtin_Method_Cache;

   function Dot (Self : Godot.Vector3; With_Value : Godot.Vector3) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Dot_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "dot", 1047977935,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Dot;

   Vector3_Cross_Method : Runtime.Builtin_Method_Cache;

   function Cross (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3 is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Cross_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "cross", 2923479887,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Cross;

   Vector3_Outer_Method : Runtime.Builtin_Method_Cache;

   function Outer (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Basis is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Vector3_Outer_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "outer", 3934786792,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Outer;

   Vector3_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "abs", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector3_Floor_Method : Runtime.Builtin_Method_Cache;

   function Floor (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Floor_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "floor", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Floor;

   Vector3_Ceil_Method : Runtime.Builtin_Method_Cache;

   function Ceil (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Ceil_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "ceil", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Ceil;

   Vector3_Round_Method : Runtime.Builtin_Method_Cache;

   function Round (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Round_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "round", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Round;

   Vector3_Posmod_Method : Runtime.Builtin_Method_Cache;

   function Posmod (Self : Godot.Vector3; Mod_Value : Long_Float) return Godot.Vector3 is
      Mod_Value_Argument : aliased constant Long_Float := Mod_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Posmod_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "posmod", 514930144,
         Self'Address, [Mod_Value_Argument'Address], Result'Address);
      return Result;
   end Posmod;

   Vector3_Posmodv_Method : Runtime.Builtin_Method_Cache;

   function Posmodv (Self : Godot.Vector3; Modv : Godot.Vector3) return Godot.Vector3 is
      Modv_Argument : aliased constant Godot.Vector3 := Modv;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Posmodv_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "posmodv", 2923479887,
         Self'Address, [Modv_Argument'Address], Result'Address);
      return Result;
   end Posmodv;

   Vector3_Project_Method : Runtime.Builtin_Method_Cache;

   function Project (Self : Godot.Vector3; B : Godot.Vector3) return Godot.Vector3 is
      B_Argument : aliased constant Godot.Vector3 := B;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Project_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "project", 2923479887,
         Self'Address, [B_Argument'Address], Result'Address);
      return Result;
   end Project;

   Vector3_Slide_Method : Runtime.Builtin_Method_Cache;

   function Slide (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3 is
      N_Argument : aliased constant Godot.Vector3 := N;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Slide_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "slide", 2923479887,
         Self'Address, [N_Argument'Address], Result'Address);
      return Result;
   end Slide;

   Vector3_Bounce_Method : Runtime.Builtin_Method_Cache;

   function Bounce (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3 is
      N_Argument : aliased constant Godot.Vector3 := N;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Bounce_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "bounce", 2923479887,
         Self'Address, [N_Argument'Address], Result'Address);
      return Result;
   end Bounce;

   Vector3_Reflect_Method : Runtime.Builtin_Method_Cache;

   function Reflect (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3 is
      N_Argument : aliased constant Godot.Vector3 := N;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Reflect_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "reflect", 2923479887,
         Self'Address, [N_Argument'Address], Result'Address);
      return Result;
   end Reflect;

   Vector3_Sign_Method : Runtime.Builtin_Method_Cache;

   function Sign (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Sign_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "sign", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sign;

   Vector3_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3 is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "min", 2923479887,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Min;

   Vector3_Minf_Method : Runtime.Builtin_Method_Cache;

   function Minf (Self : Godot.Vector3; With_Value : Long_Float) return Godot.Vector3 is
      With_Value_Argument : aliased constant Long_Float := With_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Minf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "minf", 514930144,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Minf;

   Vector3_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3 is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "max", 2923479887,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Max;

   Vector3_Maxf_Method : Runtime.Builtin_Method_Cache;

   function Maxf (Self : Godot.Vector3; With_Value : Long_Float) return Godot.Vector3 is
      With_Value_Argument : aliased constant Long_Float := With_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Maxf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "maxf", 514930144,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Maxf;

   Vector3_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Vector3_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Vector3_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3; Right : Long_Long_Integer) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector3; Right : Long_Long_Integer) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector3_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3; Right : Long_Float) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector3; Right : Long_Float) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector3_LESS_Vector3 : Runtime.Operator_Cache;

   function "<" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3_LESS_Vector3, Thin.GDEXTENSION_VARIANT_OP_LESS, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   Vector3_LESS_EQUAL_Vector3 : Runtime.Operator_Cache;

   function "<=" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3_LESS_EQUAL_Vector3, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   Vector3_GREATER_Vector3 : Runtime.Operator_Cache;

   function ">" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3_GREATER_Vector3, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   Vector3_GREATER_EQUAL_Vector3 : Runtime.Operator_Cache;

   function ">=" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3_GREATER_EQUAL_Vector3, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Vector3_ADD_Vector3 : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_ADD_Vector3, Thin.GDEXTENSION_VARIANT_OP_ADD, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Vector3_SUBTRACT_Vector3 : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_SUBTRACT_Vector3, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Vector3_MULTIPLY_Vector3 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_MULTIPLY_Vector3, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3_DIVIDE_Vector3 : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_DIVIDE_Vector3, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector3_MULTIPLY_Quaternion : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3; Right : Godot.Quaternion) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Quaternion := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_MULTIPLY_Quaternion, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3_MULTIPLY_Basis : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3; Right : Godot.Basis) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Basis := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_MULTIPLY_Basis, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3_MULTIPLY_Transform3D : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3; Right : Godot.Transform3D) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Transform3D := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_MULTIPLY_Transform3D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3i_Constructor_2 : Runtime.Constructor_Cache;

   function To_Vector3i (From : Godot.Vector3) return Godot.Vector3i is
      From_Argument : aliased constant Godot.Vector3 := From;
   begin
      return Result : Godot.Vector3i do
         Runtime.Construct (Vector3i_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Vector3i;

   Vector3i_Min_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Min_Axis_Index (Self : Godot.Vector3i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector3i_Min_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "min_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Min_Axis_Index;

   Vector3i_Max_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Max_Axis_Index (Self : Godot.Vector3i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector3i_Max_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "max_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Max_Axis_Index;

   Vector3i_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Vector3i; To : Godot.Vector3i) return Long_Float is
      To_Argument : aliased constant Godot.Vector3i := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3i_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "distance_to",
         1975170430, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Vector3i_Distance_Squared_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_Squared_To (Self : Godot.Vector3i; To : Godot.Vector3i) return Long_Long_Integer is
      To_Argument : aliased constant Godot.Vector3i := To;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector3i_Distance_Squared_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I,
         "distance_squared_to", 2947717320, Self'Address, [To_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Distance_Squared_To;

   Vector3i_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Vector3i) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3i_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Vector3i_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Vector3i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector3i_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "length_squared",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Length_Squared;

   Vector3i_Sign_Method : Runtime.Builtin_Method_Cache;

   function Sign (Self : Godot.Vector3i) return Godot.Vector3i is
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Sign_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "sign", 3729604559,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sign;

   Vector3i_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Vector3i) return Godot.Vector3i is
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "abs", 3729604559,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector3i_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Vector3i;
      Min  : Godot.Vector3i;
      Max  : Godot.Vector3i) return Godot.Vector3i is
      Min_Argument : aliased constant Godot.Vector3i := Min;
      Max_Argument : aliased constant Godot.Vector3i := Max;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "clamp", 1086892323,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Vector3i_Clampi_Method : Runtime.Builtin_Method_Cache;

   function Clampi
     (Self : Godot.Vector3i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector3i is
      Min_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min);
      Max_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Clampi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "clampi", 1077216921,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clampi;

   Vector3i_Snapped_Method : Runtime.Builtin_Method_Cache;

   function Snapped (Self : Godot.Vector3i; Step : Godot.Vector3i) return Godot.Vector3i is
      Step_Argument : aliased constant Godot.Vector3i := Step;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Snapped_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "snapped", 1989319750,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snapped;

   Vector3i_Snappedi_Method : Runtime.Builtin_Method_Cache;

   function Snappedi (Self : Godot.Vector3i; Step : Long_Long_Integer) return Godot.Vector3i is
      Step_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Step);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Snappedi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "snappedi", 2377625641,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snappedi;

   Vector3i_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.Vector3i; With_Value : Godot.Vector3i) return Godot.Vector3i is
      With_Value_Argument : aliased constant Godot.Vector3i := With_Value;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "min", 1989319750,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Min;

   Vector3i_Mini_Method : Runtime.Builtin_Method_Cache;

   function Mini (Self : Godot.Vector3i; With_Value : Long_Long_Integer) return Godot.Vector3i is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Mini_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "mini", 2377625641,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Mini;

   Vector3i_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.Vector3i; With_Value : Godot.Vector3i) return Godot.Vector3i is
      With_Value_Argument : aliased constant Godot.Vector3i := With_Value;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "max", 1989319750,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Max;

   Vector3i_Maxi_Method : Runtime.Builtin_Method_Cache;

   function Maxi (Self : Godot.Vector3i; With_Value : Long_Long_Integer) return Godot.Vector3i is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Maxi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "maxi", 2377625641,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Maxi;

   Vector3i_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Vector3i_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Vector3i_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3i_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector3i_MODULE_int : Runtime.Operator_Cache;

   function "rem" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_MODULE_int, Thin.GDEXTENSION_VARIANT_OP_MODULE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "rem";

   Vector3i_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3i; Right : Long_Float) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3i_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3i_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector3i; Right : Long_Float) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3i_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector3i_LESS_Vector3i : Runtime.Operator_Cache;

   function "<" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3i_LESS_Vector3i, Thin.GDEXTENSION_VARIANT_OP_LESS,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   Vector3i_LESS_EQUAL_Vector3i : Runtime.Operator_Cache;

   function "<=" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3i_LESS_EQUAL_Vector3i, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   Vector3i_GREATER_Vector3i : Runtime.Operator_Cache;

   function ">" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3i_GREATER_Vector3i, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   Vector3i_GREATER_EQUAL_Vector3i : Runtime.Operator_Cache;

   function ">=" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3i_GREATER_EQUAL_Vector3i, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Vector3i_ADD_Vector3i : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_ADD_Vector3i, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Vector3i_SUBTRACT_Vector3i : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_SUBTRACT_Vector3i, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Vector3i_MULTIPLY_Vector3i : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_MULTIPLY_Vector3i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3i_DIVIDE_Vector3i : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_DIVIDE_Vector3i, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector3i_MODULE_Vector3i : Runtime.Operator_Cache;

   function "rem" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_MODULE_Vector3i, Thin.GDEXTENSION_VARIANT_OP_MODULE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "rem";

   Transform2D_Constructor_2 : Runtime.Constructor_Cache;

   function To_Transform2D (Rotation : Long_Float; Position : Godot.Vector2) return Godot.Transform2D is
      Rotation_Argument : aliased constant Long_Float := Rotation;
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      return Result : Godot.Transform2D do
         Runtime.Construct (Transform2D_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, 2, Result'Address,
            [Rotation_Argument'Address, Position_Argument'Address]);
      end return;
   end To_Transform2D;

   Transform2D_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Transform2D) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "inverse",
         1420440541, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Transform2D_Affine_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Affine_Inverse (Self : Godot.Transform2D) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Affine_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "affine_inverse", 1420440541, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Affine_Inverse;

   Transform2D_Get_Rotation_Method : Runtime.Builtin_Method_Cache;

   function Get_Rotation (Self : Godot.Transform2D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Transform2D_Get_Rotation_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "get_rotation", 466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rotation;

   Transform2D_Get_Origin_Method : Runtime.Builtin_Method_Cache;

   function Get_Origin (Self : Godot.Transform2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Transform2D_Get_Origin_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "get_origin",
         2428350749, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Origin;

   Transform2D_Get_Scale_Method : Runtime.Builtin_Method_Cache;

   function Get_Scale (Self : Godot.Transform2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Transform2D_Get_Scale_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "get_scale",
         2428350749, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scale;

   Transform2D_Get_Skew_Method : Runtime.Builtin_Method_Cache;

   function Get_Skew (Self : Godot.Transform2D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Transform2D_Get_Skew_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "get_skew",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Skew;

   Transform2D_Orthonormalized_Method : Runtime.Builtin_Method_Cache;

   function Orthonormalized (Self : Godot.Transform2D) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Orthonormalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "orthonormalized", 1420440541, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Orthonormalized;

   Transform2D_Rotated_Method : Runtime.Builtin_Method_Cache;

   function Rotated (Self : Godot.Transform2D; Angle : Long_Float) return Godot.Transform2D is
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Rotated_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "rotated",
         729597514, Self'Address, [Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated;

   Transform2D_Rotated_Local_Method : Runtime.Builtin_Method_Cache;

   function Rotated_Local (Self : Godot.Transform2D; Angle : Long_Float) return Godot.Transform2D is
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Rotated_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "rotated_local", 729597514, Self'Address, [Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated_Local;

   Transform2D_Scaled_Method : Runtime.Builtin_Method_Cache;

   function Scaled (Self : Godot.Transform2D; Scale : Godot.Vector2) return Godot.Transform2D is
      Scale_Argument : aliased constant Godot.Vector2 := Scale;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Scaled_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "scaled",
         1446323263, Self'Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end Scaled;

   Transform2D_Scaled_Local_Method : Runtime.Builtin_Method_Cache;

   function Scaled_Local (Self : Godot.Transform2D; Scale : Godot.Vector2) return Godot.Transform2D is
      Scale_Argument : aliased constant Godot.Vector2 := Scale;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Scaled_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "scaled_local", 1446323263, Self'Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end Scaled_Local;

   Transform2D_Translated_Method : Runtime.Builtin_Method_Cache;

   function Translated (Self : Godot.Transform2D; Offset : Godot.Vector2) return Godot.Transform2D is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Translated_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "translated",
         1446323263, Self'Address, [Offset_Argument'Address], Result'Address);
      return Result;
   end Translated;

   Transform2D_Translated_Local_Method : Runtime.Builtin_Method_Cache;

   function Translated_Local (Self : Godot.Transform2D; Offset : Godot.Vector2) return Godot.Transform2D is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Translated_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "translated_local", 1446323263, Self'Address, [Offset_Argument'Address], Result'Address);
      return Result;
   end Translated_Local;

   Transform2D_Determinant_Method : Runtime.Builtin_Method_Cache;

   function Determinant (Self : Godot.Transform2D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Transform2D_Determinant_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "determinant",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Determinant;

   Transform2D_Basis_Xform_Method : Runtime.Builtin_Method_Cache;

   function Basis_Xform (Self : Godot.Transform2D; V : Godot.Vector2) return Godot.Vector2 is
      V_Argument : aliased constant Godot.Vector2 := V;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Transform2D_Basis_Xform_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "basis_xform",
         2026743667, Self'Address, [V_Argument'Address], Result'Address);
      return Result;
   end Basis_Xform;

   Transform2D_Basis_Xform_Inv_Method : Runtime.Builtin_Method_Cache;

   function Basis_Xform_Inv (Self : Godot.Transform2D; V : Godot.Vector2) return Godot.Vector2 is
      V_Argument : aliased constant Godot.Vector2 := V;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Transform2D_Basis_Xform_Inv_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "basis_xform_inv", 2026743667, Self'Address, [V_Argument'Address], Result'Address);
      return Result;
   end Basis_Xform_Inv;

   Transform2D_Is_Conformal_Method : Runtime.Builtin_Method_Cache;

   function Is_Conformal (Self : Godot.Transform2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Transform2D_Is_Conformal_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "is_conformal", 3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Conformal;

   Transform2D_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Transform2D; Xform : Godot.Transform2D) return Boolean is
      Xform_Argument : aliased constant Godot.Transform2D := Xform;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Transform2D_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "is_equal_approx", 3837431929, Self'Address, [Xform_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Transform2D_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Transform2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Transform2D_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "is_finite",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Transform2D_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform2D; Right : Long_Long_Integer) return Godot.Transform2D is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Evaluate (Transform2D_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform2D_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Transform2D; Right : Long_Long_Integer) return Godot.Transform2D is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Evaluate (Transform2D_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Transform2D_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform2D; Right : Long_Float) return Godot.Transform2D is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Evaluate (Transform2D_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform2D_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Transform2D; Right : Long_Float) return Godot.Transform2D is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Evaluate (Transform2D_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Transform2D_MULTIPLY_Vector2 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform2D; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Transform2D_MULTIPLY_Vector2, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform2D_MULTIPLY_Transform2D : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform2D; Right : Godot.Transform2D) return Godot.Transform2D is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Godot.Transform2D := Right;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Evaluate (Transform2D_MULTIPLY_Transform2D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4_Constructor_2 : Runtime.Constructor_Cache;

   function To_Vector4 (From : Godot.Vector4i) return Godot.Vector4 is
      From_Argument : aliased constant Godot.Vector4i := From;
   begin
      return Result : Godot.Vector4 do
         Runtime.Construct (Vector4_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Vector4;

   Vector4_Min_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Min_Axis_Index (Self : Godot.Vector4) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector4_Min_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "min_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Min_Axis_Index;

   Vector4_Max_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Max_Axis_Index (Self : Godot.Vector4) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector4_Max_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "max_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Max_Axis_Index;

   Vector4_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Vector4) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Vector4_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Vector4) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "length_squared",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length_Squared;

   Vector4_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "abs", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector4_Sign_Method : Runtime.Builtin_Method_Cache;

   function Sign (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Sign_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "sign", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sign;

   Vector4_Floor_Method : Runtime.Builtin_Method_Cache;

   function Floor (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Floor_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "floor", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Floor;

   Vector4_Ceil_Method : Runtime.Builtin_Method_Cache;

   function Ceil (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Ceil_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "ceil", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Ceil;

   Vector4_Round_Method : Runtime.Builtin_Method_Cache;

   function Round (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Round_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "round", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Round;

   Vector4_Lerp_Method : Runtime.Builtin_Method_Cache;

   function Lerp
     (Self   : Godot.Vector4;
      To     : Godot.Vector4;
      Weight : Long_Float) return Godot.Vector4 is
      To_Argument : aliased constant Godot.Vector4 := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Lerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "lerp", 2329757942,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Lerp;

   Vector4_Posmod_Method : Runtime.Builtin_Method_Cache;

   function Posmod (Self : Godot.Vector4; Mod_Value : Long_Float) return Godot.Vector4 is
      Mod_Value_Argument : aliased constant Long_Float := Mod_Value;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Posmod_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "posmod", 3129671720,
         Self'Address, [Mod_Value_Argument'Address], Result'Address);
      return Result;
   end Posmod;

   Vector4_Posmodv_Method : Runtime.Builtin_Method_Cache;

   function Posmodv (Self : Godot.Vector4; Modv : Godot.Vector4) return Godot.Vector4 is
      Modv_Argument : aliased constant Godot.Vector4 := Modv;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Posmodv_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "posmodv", 2031281584,
         Self'Address, [Modv_Argument'Address], Result'Address);
      return Result;
   end Posmodv;

   Vector4_Snapped_Method : Runtime.Builtin_Method_Cache;

   function Snapped (Self : Godot.Vector4; Step : Godot.Vector4) return Godot.Vector4 is
      Step_Argument : aliased constant Godot.Vector4 := Step;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Snapped_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "snapped", 2031281584,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snapped;

   Vector4_Snappedf_Method : Runtime.Builtin_Method_Cache;

   function Snappedf (Self : Godot.Vector4; Step : Long_Float) return Godot.Vector4 is
      Step_Argument : aliased constant Long_Float := Step;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Snappedf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "snappedf", 3129671720,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snappedf;

   Vector4_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Vector4;
      Min  : Godot.Vector4;
      Max  : Godot.Vector4) return Godot.Vector4 is
      Min_Argument : aliased constant Godot.Vector4 := Min;
      Max_Argument : aliased constant Godot.Vector4 := Max;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "clamp", 823915692,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Vector4_Clampf_Method : Runtime.Builtin_Method_Cache;

   function Clampf
     (Self : Godot.Vector4;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector4 is
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Clampf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "clampf", 4072091586,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clampf;

   Vector4_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Normalized (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "normalized", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Normalized;

   Vector4_Is_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Is_Normalized (Self : Godot.Vector4) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector4_Is_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "is_normalized",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Normalized;

   Vector4_Direction_To_Method : Runtime.Builtin_Method_Cache;

   function Direction_To (Self : Godot.Vector4; To : Godot.Vector4) return Godot.Vector4 is
      To_Argument : aliased constant Godot.Vector4 := To;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Direction_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "direction_to",
         2031281584, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Direction_To;

   Vector4_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Vector4; To : Godot.Vector4) return Long_Float is
      To_Argument : aliased constant Godot.Vector4 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "distance_to",
         3770801042, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Vector4_Distance_Squared_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_Squared_To (Self : Godot.Vector4; To : Godot.Vector4) return Long_Float is
      To_Argument : aliased constant Godot.Vector4 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4_Distance_Squared_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4,
         "distance_squared_to", 3770801042, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_Squared_To;

   Vector4_Dot_Method : Runtime.Builtin_Method_Cache;

   function Dot (Self : Godot.Vector4; With_Value : Godot.Vector4) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector4 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4_Dot_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "dot", 3770801042,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Dot;

   Vector4_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "inverse", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Vector4_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Vector4; To : Godot.Vector4) return Boolean is
      To_Argument : aliased constant Godot.Vector4 := To;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector4_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "is_equal_approx",
         88913544, Self'Address, [To_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Vector4_Is_Zero_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Zero_Approx (Self : Godot.Vector4) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector4_Is_Zero_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "is_zero_approx",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Zero_Approx;

   Vector4_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Vector4) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector4_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "is_finite", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Vector4_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.Vector4; With_Value : Godot.Vector4) return Godot.Vector4 is
      With_Value_Argument : aliased constant Godot.Vector4 := With_Value;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "min", 2031281584,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Min;

   Vector4_Minf_Method : Runtime.Builtin_Method_Cache;

   function Minf (Self : Godot.Vector4; With_Value : Long_Float) return Godot.Vector4 is
      With_Value_Argument : aliased constant Long_Float := With_Value;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Minf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "minf", 3129671720,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Minf;

   Vector4_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.Vector4; With_Value : Godot.Vector4) return Godot.Vector4 is
      With_Value_Argument : aliased constant Godot.Vector4 := With_Value;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "max", 2031281584,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Max;

   Vector4_Maxf_Method : Runtime.Builtin_Method_Cache;

   function Maxf (Self : Godot.Vector4; With_Value : Long_Float) return Godot.Vector4 is
      With_Value_Argument : aliased constant Long_Float := With_Value;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Maxf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "maxf", 3129671720,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Maxf;

   Vector4_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Vector4_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Vector4_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4; Right : Long_Long_Integer) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector4; Right : Long_Long_Integer) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector4_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4; Right : Long_Float) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector4; Right : Long_Float) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector4_LESS_Vector4 : Runtime.Operator_Cache;

   function "<" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4_LESS_Vector4, Thin.GDEXTENSION_VARIANT_OP_LESS, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   Vector4_LESS_EQUAL_Vector4 : Runtime.Operator_Cache;

   function "<=" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4_LESS_EQUAL_Vector4, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   Vector4_GREATER_Vector4 : Runtime.Operator_Cache;

   function ">" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4_GREATER_Vector4, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   Vector4_GREATER_EQUAL_Vector4 : Runtime.Operator_Cache;

   function ">=" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4_GREATER_EQUAL_Vector4, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Vector4_ADD_Vector4 : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_ADD_Vector4, Thin.GDEXTENSION_VARIANT_OP_ADD, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Vector4_SUBTRACT_Vector4 : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_SUBTRACT_Vector4, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Vector4_MULTIPLY_Vector4 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_MULTIPLY_Vector4, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4_DIVIDE_Vector4 : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_DIVIDE_Vector4, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector4i_Constructor_2 : Runtime.Constructor_Cache;

   function To_Vector4i (From : Godot.Vector4) return Godot.Vector4i is
      From_Argument : aliased constant Godot.Vector4 := From;
   begin
      return Result : Godot.Vector4i do
         Runtime.Construct (Vector4i_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Vector4i;

   Vector4i_Min_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Min_Axis_Index (Self : Godot.Vector4i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector4i_Min_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "min_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Min_Axis_Index;

   Vector4i_Max_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Max_Axis_Index (Self : Godot.Vector4i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector4i_Max_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "max_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Max_Axis_Index;

   Vector4i_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Vector4i) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4i_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Vector4i_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Vector4i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector4i_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "length_squared",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Length_Squared;

   Vector4i_Sign_Method : Runtime.Builtin_Method_Cache;

   function Sign (Self : Godot.Vector4i) return Godot.Vector4i is
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Sign_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "sign", 4134919947,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sign;

   Vector4i_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Vector4i) return Godot.Vector4i is
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "abs", 4134919947,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector4i_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Vector4i;
      Min  : Godot.Vector4i;
      Max  : Godot.Vector4i) return Godot.Vector4i is
      Min_Argument : aliased constant Godot.Vector4i := Min;
      Max_Argument : aliased constant Godot.Vector4i := Max;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "clamp", 3046490913,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Vector4i_Clampi_Method : Runtime.Builtin_Method_Cache;

   function Clampi
     (Self : Godot.Vector4i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector4i is
      Min_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min);
      Max_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Clampi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "clampi", 2994578256,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clampi;

   Vector4i_Snapped_Method : Runtime.Builtin_Method_Cache;

   function Snapped (Self : Godot.Vector4i; Step : Godot.Vector4i) return Godot.Vector4i is
      Step_Argument : aliased constant Godot.Vector4i := Step;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Snapped_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "snapped", 1181693102,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snapped;

   Vector4i_Snappedi_Method : Runtime.Builtin_Method_Cache;

   function Snappedi (Self : Godot.Vector4i; Step : Long_Long_Integer) return Godot.Vector4i is
      Step_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Step);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Snappedi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "snappedi", 1476494415,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snappedi;

   Vector4i_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.Vector4i; With_Value : Godot.Vector4i) return Godot.Vector4i is
      With_Value_Argument : aliased constant Godot.Vector4i := With_Value;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "min", 1181693102,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Min;

   Vector4i_Mini_Method : Runtime.Builtin_Method_Cache;

   function Mini (Self : Godot.Vector4i; With_Value : Long_Long_Integer) return Godot.Vector4i is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Mini_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "mini", 1476494415,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Mini;

   Vector4i_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.Vector4i; With_Value : Godot.Vector4i) return Godot.Vector4i is
      With_Value_Argument : aliased constant Godot.Vector4i := With_Value;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "max", 1181693102,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Max;

   Vector4i_Maxi_Method : Runtime.Builtin_Method_Cache;

   function Maxi (Self : Godot.Vector4i; With_Value : Long_Long_Integer) return Godot.Vector4i is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Maxi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "maxi", 1476494415,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Maxi;

   Vector4i_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Vector4i; To : Godot.Vector4i) return Long_Float is
      To_Argument : aliased constant Godot.Vector4i := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4i_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "distance_to",
         3446086573, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Vector4i_Distance_Squared_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_Squared_To (Self : Godot.Vector4i; To : Godot.Vector4i) return Long_Long_Integer is
      To_Argument : aliased constant Godot.Vector4i := To;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector4i_Distance_Squared_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I,
         "distance_squared_to", 346708794, Self'Address, [To_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Distance_Squared_To;

   Vector4i_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Vector4i_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Vector4i_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4i_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector4i_MODULE_int : Runtime.Operator_Cache;

   function "rem" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_MODULE_int, Thin.GDEXTENSION_VARIANT_OP_MODULE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "rem";

   Vector4i_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4i; Right : Long_Float) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4i_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4i_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector4i; Right : Long_Float) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4i_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector4i_LESS_Vector4i : Runtime.Operator_Cache;

   function "<" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4i_LESS_Vector4i, Thin.GDEXTENSION_VARIANT_OP_LESS,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   Vector4i_LESS_EQUAL_Vector4i : Runtime.Operator_Cache;

   function "<=" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4i_LESS_EQUAL_Vector4i, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   Vector4i_GREATER_Vector4i : Runtime.Operator_Cache;

   function ">" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4i_GREATER_Vector4i, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   Vector4i_GREATER_EQUAL_Vector4i : Runtime.Operator_Cache;

   function ">=" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4i_GREATER_EQUAL_Vector4i, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Vector4i_ADD_Vector4i : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_ADD_Vector4i, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Vector4i_SUBTRACT_Vector4i : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_SUBTRACT_Vector4i, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Vector4i_MULTIPLY_Vector4i : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_MULTIPLY_Vector4i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4i_DIVIDE_Vector4i : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_DIVIDE_Vector4i, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector4i_MODULE_Vector4i : Runtime.Operator_Cache;

   function "rem" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_MODULE_Vector4i, Thin.GDEXTENSION_VARIANT_OP_MODULE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "rem";

   Plane_Constructor_2 : Runtime.Constructor_Cache;

   function To_Plane (Normal : Godot.Vector3) return Godot.Plane is
      Normal_Argument : aliased constant Godot.Vector3 := Normal;
   begin
      return Result : Godot.Plane do
         Runtime.Construct (Plane_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, 2, Result'Address,
            [Normal_Argument'Address]);
      end return;
   end To_Plane;

   Plane_Constructor_4 : Runtime.Constructor_Cache;

   function To_Plane (Normal : Godot.Vector3; Point : Godot.Vector3) return Godot.Plane is
      Normal_Argument : aliased constant Godot.Vector3 := Normal;
      Point_Argument : aliased constant Godot.Vector3 := Point;
   begin
      return Result : Godot.Plane do
         Runtime.Construct (Plane_Constructor_4, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, 4, Result'Address,
            [Normal_Argument'Address, Point_Argument'Address]);
      end return;
   end To_Plane;

   Plane_Constructor_5 : Runtime.Constructor_Cache;

   function To_Plane
     (Point_1 : Godot.Vector3;
      Point_2 : Godot.Vector3;
      Point_3 : Godot.Vector3) return Godot.Plane is
      Point_1_Argument : aliased constant Godot.Vector3 := Point_1;
      Point_2_Argument : aliased constant Godot.Vector3 := Point_2;
      Point_3_Argument : aliased constant Godot.Vector3 := Point_3;
   begin
      return Result : Godot.Plane do
         Runtime.Construct (Plane_Constructor_5, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, 5, Result'Address,
            [Point_1_Argument'Address, Point_2_Argument'Address, Point_3_Argument'Address]);
      end return;
   end To_Plane;

   Plane_Constructor_6 : Runtime.Constructor_Cache;

   function To_Plane
     (A : Long_Float;
      B : Long_Float;
      C : Long_Float;
      D : Long_Float) return Godot.Plane is
      A_Argument : aliased constant Long_Float := A;
      B_Argument : aliased constant Long_Float := B;
      C_Argument : aliased constant Long_Float := C;
      D_Argument : aliased constant Long_Float := D;
   begin
      return Result : Godot.Plane do
         Runtime.Construct (Plane_Constructor_6, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, 6, Result'Address,
            [A_Argument'Address, B_Argument'Address, C_Argument'Address, D_Argument'Address]);
      end return;
   end To_Plane;

   Plane_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Normalized (Self : Godot.Plane) return Godot.Plane is
      Result : aliased Godot.Plane;
   begin
      Runtime.Call_Builtin (Plane_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "normalized", 1051796340,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Normalized;

   Plane_Get_Center_Method : Runtime.Builtin_Method_Cache;

   function Get_Center (Self : Godot.Plane) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Plane_Get_Center_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "get_center", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Center;

   Plane_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Plane; To_Plane : Godot.Plane) return Boolean is
      To_Plane_Argument : aliased constant Godot.Plane := To_Plane;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Plane_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "is_equal_approx",
         1150170233, Self'Address, [To_Plane_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Plane_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Plane) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Plane_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "is_finite", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Plane_Is_Point_Over_Method : Runtime.Builtin_Method_Cache;

   function Is_Point_Over (Self : Godot.Plane; Point : Godot.Vector3) return Boolean is
      Point_Argument : aliased constant Godot.Vector3 := Point;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Plane_Is_Point_Over_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "is_point_over",
         1749054343, Self'Address, [Point_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Point_Over;

   Plane_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Plane; Point : Godot.Vector3) return Long_Float is
      Point_Argument : aliased constant Godot.Vector3 := Point;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Plane_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "distance_to", 1047977935,
         Self'Address, [Point_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Plane_Has_Point_Method : Runtime.Builtin_Method_Cache;

   function Has_Point
     (Self      : Godot.Plane;
      Point     : Godot.Vector3;
      Tolerance : Long_Float := 1.0E-5) return Boolean is
      Point_Argument : aliased constant Godot.Vector3 := Point;
      Tolerance_Argument : aliased constant Long_Float := Tolerance;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Plane_Has_Point_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "has_point", 1258189072,
         Self'Address, [Point_Argument'Address, Tolerance_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Point;

   Plane_Project_Method : Runtime.Builtin_Method_Cache;

   function Project (Self : Godot.Plane; Point : Godot.Vector3) return Godot.Vector3 is
      Point_Argument : aliased constant Godot.Vector3 := Point;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Plane_Project_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "project", 2923479887,
         Self'Address, [Point_Argument'Address], Result'Address);
      return Result;
   end Project;

   Plane_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Plane) return Godot.Plane is
      Left_Argument : aliased constant Godot.Plane := Left;
      Result : aliased Godot.Plane;
   begin
      Runtime.Evaluate (Plane_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE, Thin.GDEXTENSION_VARIANT_TYPE_PLANE,
         Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address, System.Null_Address, Result'Address);
      return Result;
   end "-";

   Plane_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Plane) return Godot.Plane is
      Left_Argument : aliased constant Godot.Plane := Left;
      Result : aliased Godot.Plane;
   begin
      Runtime.Evaluate (Plane_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_PLANE, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Quaternion_Constructor_2 : Runtime.Constructor_Cache;

   function To_Quaternion (From : Godot.Basis) return Godot.Quaternion is
      From_Argument : aliased constant Godot.Basis := From;
   begin
      return Result : Godot.Quaternion do
         Runtime.Construct (Quaternion_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Quaternion;

   Quaternion_Constructor_3 : Runtime.Constructor_Cache;

   function To_Quaternion (Axis : Godot.Vector3; Angle : Long_Float) return Godot.Quaternion is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Angle;
   begin
      return Result : Godot.Quaternion do
         Runtime.Construct (Quaternion_Constructor_3, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, 3, Result'Address,
            [Axis_Argument'Address, Angle_Argument'Address]);
      end return;
   end To_Quaternion;

   Quaternion_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Quaternion) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Quaternion_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Quaternion_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Quaternion) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Quaternion_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION,
         "length_squared", 466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length_Squared;

   Quaternion_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Normalized (Self : Godot.Quaternion) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "normalized",
         4274879941, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Normalized;

   Quaternion_Is_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Is_Normalized (Self : Godot.Quaternion) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Quaternion_Is_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION,
         "is_normalized", 3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Normalized;

   Quaternion_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Quaternion; To : Godot.Quaternion) return Boolean is
      To_Argument : aliased constant Godot.Quaternion := To;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Quaternion_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION,
         "is_equal_approx", 1682156903, Self'Address, [To_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Quaternion_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Quaternion) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Quaternion_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "is_finite",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Quaternion_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Quaternion) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "inverse",
         4274879941, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Quaternion_Angle_To_Method : Runtime.Builtin_Method_Cache;

   function Angle_To (Self : Godot.Quaternion; To : Godot.Quaternion) return Long_Float is
      To_Argument : aliased constant Godot.Quaternion := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Quaternion_Angle_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "angle_to",
         3244682419, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Angle_To;

   Quaternion_Dot_Method : Runtime.Builtin_Method_Cache;

   function Dot (Self : Godot.Quaternion; With_Value : Godot.Quaternion) return Long_Float is
      With_Value_Argument : aliased constant Godot.Quaternion := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Quaternion_Dot_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "dot", 3244682419,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Dot;

   Quaternion_Slerp_Method : Runtime.Builtin_Method_Cache;

   function Slerp
     (Self   : Godot.Quaternion;
      To     : Godot.Quaternion;
      Weight : Long_Float) return Godot.Quaternion is
      To_Argument : aliased constant Godot.Quaternion := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_Slerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "slerp", 1773590316,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Slerp;

   Quaternion_Get_Euler_Method : Runtime.Builtin_Method_Cache;

   function Get_Euler (Self : Godot.Quaternion; Order : Long_Long_Integer := 2) return Godot.Vector3 is
      Order_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Order);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Quaternion_Get_Euler_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "get_euler",
         1394941017, Self'Address, [Order_Argument'Address], Result'Address);
      return Result;
   end Get_Euler;

   Quaternion_From_Euler_Method : Runtime.Builtin_Method_Cache;

   function From_Euler (Euler : Godot.Vector3) return Godot.Quaternion is
      Euler_Argument : aliased constant Godot.Vector3 := Euler;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_From_Euler_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "from_euler",
         4053467903, System.Null_Address, [Euler_Argument'Address], Result'Address);
      return Result;
   end From_Euler;

   Quaternion_Get_Axis_Method : Runtime.Builtin_Method_Cache;

   function Get_Axis (Self : Godot.Quaternion) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Quaternion_Get_Axis_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "get_axis",
         1776574132, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Axis;

   Quaternion_Get_Angle_Method : Runtime.Builtin_Method_Cache;

   function Get_Angle (Self : Godot.Quaternion) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Quaternion_Get_Angle_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "get_angle",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Angle;

   Quaternion_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Quaternion_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Quaternion_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Quaternion; Right : Long_Long_Integer) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Quaternion_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Quaternion; Right : Long_Long_Integer) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Quaternion_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Quaternion; Right : Long_Float) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Quaternion_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Quaternion; Right : Long_Float) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Quaternion_MULTIPLY_Vector3 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Quaternion; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Quaternion_MULTIPLY_Vector3, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Quaternion_ADD_Quaternion : Runtime.Operator_Cache;

   function "+" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Godot.Quaternion := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_ADD_Quaternion, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Quaternion_SUBTRACT_Quaternion : Runtime.Operator_Cache;

   function "-" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Godot.Quaternion := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_SUBTRACT_Quaternion, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Quaternion_MULTIPLY_Quaternion : Runtime.Operator_Cache;

   function "*" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Godot.Quaternion := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_MULTIPLY_Quaternion, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Basis_Constructor_2 : Runtime.Constructor_Cache;

   function To_Basis (From : Godot.Quaternion) return Godot.Basis is
      From_Argument : aliased constant Godot.Quaternion := From;
   begin
      return Result : Godot.Basis do
         Runtime.Construct (Basis_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Basis;

   Basis_Constructor_3 : Runtime.Constructor_Cache;

   function To_Basis (Axis : Godot.Vector3; Angle : Long_Float) return Godot.Basis is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Angle;
   begin
      return Result : Godot.Basis do
         Runtime.Construct (Basis_Constructor_3, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, 3, Result'Address,
            [Axis_Argument'Address, Angle_Argument'Address]);
      end return;
   end To_Basis;

   Basis_Constructor_4 : Runtime.Constructor_Cache;

   function To_Basis
     (X_Axis : Godot.Vector3;
      Y_Axis : Godot.Vector3;
      Z_Axis : Godot.Vector3) return Godot.Basis is
      X_Axis_Argument : aliased constant Godot.Vector3 := X_Axis;
      Y_Axis_Argument : aliased constant Godot.Vector3 := Y_Axis;
      Z_Axis_Argument : aliased constant Godot.Vector3 := Z_Axis;
   begin
      return Result : Godot.Basis do
         Runtime.Construct (Basis_Constructor_4, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, 4, Result'Address,
            [X_Axis_Argument'Address, Y_Axis_Argument'Address, Z_Axis_Argument'Address]);
      end return;
   end To_Basis;

   Basis_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Basis) return Godot.Basis is
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "inverse", 594669093,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Basis_Transposed_Method : Runtime.Builtin_Method_Cache;

   function Transposed (Self : Godot.Basis) return Godot.Basis is
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Transposed_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "transposed", 594669093,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Transposed;

   Basis_Orthonormalized_Method : Runtime.Builtin_Method_Cache;

   function Orthonormalized (Self : Godot.Basis) return Godot.Basis is
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Orthonormalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "orthonormalized",
         594669093, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Orthonormalized;

   Basis_Determinant_Method : Runtime.Builtin_Method_Cache;

   function Determinant (Self : Godot.Basis) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Basis_Determinant_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "determinant", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Determinant;

   Basis_Rotated_Method : Runtime.Builtin_Method_Cache;

   function Rotated
     (Self  : Godot.Basis;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Basis is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Rotated_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "rotated", 1998708965,
         Self'Address, [Axis_Argument'Address, Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated;

   Basis_Scaled_Method : Runtime.Builtin_Method_Cache;

   function Scaled (Self : Godot.Basis; Scale : Godot.Vector3) return Godot.Basis is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Scaled_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "scaled", 3934786792,
         Self'Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end Scaled;

   Basis_Scaled_Local_Method : Runtime.Builtin_Method_Cache;

   function Scaled_Local (Self : Godot.Basis; Scale : Godot.Vector3) return Godot.Basis is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Scaled_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "scaled_local",
         3934786792, Self'Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end Scaled_Local;

   Basis_Get_Scale_Method : Runtime.Builtin_Method_Cache;

   function Get_Scale (Self : Godot.Basis) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Basis_Get_Scale_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "get_scale", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scale;

   Basis_Get_Euler_Method : Runtime.Builtin_Method_Cache;

   function Get_Euler (Self : Godot.Basis; Order : Long_Long_Integer := 2) return Godot.Vector3 is
      Order_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Order);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Basis_Get_Euler_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "get_euler", 1394941017,
         Self'Address, [Order_Argument'Address], Result'Address);
      return Result;
   end Get_Euler;

   Basis_Tdotx_Method : Runtime.Builtin_Method_Cache;

   function Tdotx (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Basis_Tdotx_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "tdotx", 1047977935,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Tdotx;

   Basis_Tdoty_Method : Runtime.Builtin_Method_Cache;

   function Tdoty (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Basis_Tdoty_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "tdoty", 1047977935,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Tdoty;

   Basis_Tdotz_Method : Runtime.Builtin_Method_Cache;

   function Tdotz (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Basis_Tdotz_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "tdotz", 1047977935,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Tdotz;

   Basis_Slerp_Method : Runtime.Builtin_Method_Cache;

   function Slerp
     (Self   : Godot.Basis;
      To     : Godot.Basis;
      Weight : Long_Float) return Godot.Basis is
      To_Argument : aliased constant Godot.Basis := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Slerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "slerp", 3118673011,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Slerp;

   Basis_Is_Conformal_Method : Runtime.Builtin_Method_Cache;

   function Is_Conformal (Self : Godot.Basis) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Basis_Is_Conformal_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "is_conformal",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Conformal;

   Basis_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Basis; B : Godot.Basis) return Boolean is
      B_Argument : aliased constant Godot.Basis := B;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Basis_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "is_equal_approx",
         3165333982, Self'Address, [B_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Basis_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Basis) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Basis_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "is_finite", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Basis_Is_Orthonormal_Method : Runtime.Builtin_Method_Cache;

   function Is_Orthonormal (Self : Godot.Basis) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Basis_Is_Orthonormal_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "is_orthonormal",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Orthonormal;

   Basis_Get_Rotation_Quaternion_Method : Runtime.Builtin_Method_Cache;

   function Get_Rotation_Quaternion (Self : Godot.Basis) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Basis_Get_Rotation_Quaternion_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS,
         "get_rotation_quaternion", 4274879941, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rotation_Quaternion;

   Basis_Looking_At_Method : Runtime.Builtin_Method_Cache;

   function Looking_At
     (Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) return Godot.Basis is
      Target_Argument : aliased constant Godot.Vector3 := Target;
      Up_Argument : aliased constant Godot.Vector3 := Up;
      Use_Model_Front_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Model_Front);
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Looking_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "looking_at", 3728732505,
         System.Null_Address, [Target_Argument'Address, Up_Argument'Address, Use_Model_Front_Argument'Address],
         Result'Address);
      return Result;
   end Looking_At;

   Basis_From_Scale_Method : Runtime.Builtin_Method_Cache;

   function From_Scale (Scale : Godot.Vector3) return Godot.Basis is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_From_Scale_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "from_scale", 3703240166,
         System.Null_Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end From_Scale;

   Basis_From_Euler_Method : Runtime.Builtin_Method_Cache;

   function From_Euler (Euler : Godot.Vector3; Order : Long_Long_Integer := 2) return Godot.Basis is
      Euler_Argument : aliased constant Godot.Vector3 := Euler;
      Order_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Order);
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_From_Euler_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "from_euler", 2802321791,
         System.Null_Address, [Euler_Argument'Address, Order_Argument'Address], Result'Address);
      return Result;
   end From_Euler;

   Basis_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Basis; Right : Long_Long_Integer) return Godot.Basis is
      Left_Argument : aliased constant Godot.Basis := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Basis;
   begin
      Runtime.Evaluate (Basis_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY, Thin.GDEXTENSION_VARIANT_TYPE_BASIS,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Basis_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Basis; Right : Long_Long_Integer) return Godot.Basis is
      Left_Argument : aliased constant Godot.Basis := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Basis;
   begin
      Runtime.Evaluate (Basis_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_BASIS,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Basis_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Basis; Right : Long_Float) return Godot.Basis is
      Left_Argument : aliased constant Godot.Basis := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Basis;
   begin
      Runtime.Evaluate (Basis_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_BASIS, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Basis_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Basis; Right : Long_Float) return Godot.Basis is
      Left_Argument : aliased constant Godot.Basis := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Basis;
   begin
      Runtime.Evaluate (Basis_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_BASIS,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Basis_MULTIPLY_Vector3 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Basis; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Basis := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Basis_MULTIPLY_Vector3, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_BASIS, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Basis_MULTIPLY_Basis : Runtime.Operator_Cache;

   function "*" (Left : Godot.Basis; Right : Godot.Basis) return Godot.Basis is
      Left_Argument : aliased constant Godot.Basis := Left;
      Right_Argument : aliased constant Godot.Basis := Right;
      Result : aliased Godot.Basis;
   begin
      Runtime.Evaluate (Basis_MULTIPLY_Basis, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_BASIS, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform3D_Constructor_3 : Runtime.Constructor_Cache;

   function To_Transform3D
     (X_Axis : Godot.Vector3;
      Y_Axis : Godot.Vector3;
      Z_Axis : Godot.Vector3;
      Origin : Godot.Vector3) return Godot.Transform3D is
      X_Axis_Argument : aliased constant Godot.Vector3 := X_Axis;
      Y_Axis_Argument : aliased constant Godot.Vector3 := Y_Axis;
      Z_Axis_Argument : aliased constant Godot.Vector3 := Z_Axis;
      Origin_Argument : aliased constant Godot.Vector3 := Origin;
   begin
      return Result : Godot.Transform3D do
         Runtime.Construct (Transform3D_Constructor_3, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, 3, Result'Address,
            [X_Axis_Argument'Address, Y_Axis_Argument'Address, Z_Axis_Argument'Address, Origin_Argument'Address]);
      end return;
   end To_Transform3D;

   Transform3D_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Transform3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, "inverse",
         3816817146, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Transform3D_Affine_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Affine_Inverse (Self : Godot.Transform3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Affine_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "affine_inverse", 3816817146, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Affine_Inverse;

   Transform3D_Orthonormalized_Method : Runtime.Builtin_Method_Cache;

   function Orthonormalized (Self : Godot.Transform3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Orthonormalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "orthonormalized", 3816817146, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Orthonormalized;

   Transform3D_Rotated_Method : Runtime.Builtin_Method_Cache;

   function Rotated
     (Self  : Godot.Transform3D;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Transform3D is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Rotated_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, "rotated",
         1563203923, Self'Address, [Axis_Argument'Address, Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated;

   Transform3D_Rotated_Local_Method : Runtime.Builtin_Method_Cache;

   function Rotated_Local
     (Self  : Godot.Transform3D;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Transform3D is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Rotated_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "rotated_local", 1563203923, Self'Address, [Axis_Argument'Address, Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated_Local;

   Transform3D_Scaled_Method : Runtime.Builtin_Method_Cache;

   function Scaled (Self : Godot.Transform3D; Scale : Godot.Vector3) return Godot.Transform3D is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Scaled_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, "scaled",
         1405596198, Self'Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end Scaled;

   Transform3D_Scaled_Local_Method : Runtime.Builtin_Method_Cache;

   function Scaled_Local (Self : Godot.Transform3D; Scale : Godot.Vector3) return Godot.Transform3D is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Scaled_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "scaled_local", 1405596198, Self'Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end Scaled_Local;

   Transform3D_Translated_Method : Runtime.Builtin_Method_Cache;

   function Translated (Self : Godot.Transform3D; Offset : Godot.Vector3) return Godot.Transform3D is
      Offset_Argument : aliased constant Godot.Vector3 := Offset;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Translated_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, "translated",
         1405596198, Self'Address, [Offset_Argument'Address], Result'Address);
      return Result;
   end Translated;

   Transform3D_Translated_Local_Method : Runtime.Builtin_Method_Cache;

   function Translated_Local (Self : Godot.Transform3D; Offset : Godot.Vector3) return Godot.Transform3D is
      Offset_Argument : aliased constant Godot.Vector3 := Offset;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Translated_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "translated_local", 1405596198, Self'Address, [Offset_Argument'Address], Result'Address);
      return Result;
   end Translated_Local;

   Transform3D_Looking_At_Method : Runtime.Builtin_Method_Cache;

   function Looking_At
     (Self            : Godot.Transform3D;
      Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) return Godot.Transform3D is
      Target_Argument : aliased constant Godot.Vector3 := Target;
      Up_Argument : aliased constant Godot.Vector3 := Up;
      Use_Model_Front_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Model_Front);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Looking_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, "looking_at",
         90889270, Self'Address, [Target_Argument'Address, Up_Argument'Address, Use_Model_Front_Argument'Address],
         Result'Address);
      return Result;
   end Looking_At;

   Transform3D_Interpolate_With_Method : Runtime.Builtin_Method_Cache;

   function Interpolate_With
     (Self   : Godot.Transform3D;
      Xform  : Godot.Transform3D;
      Weight : Long_Float) return Godot.Transform3D is
      Xform_Argument : aliased constant Godot.Transform3D := Xform;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Interpolate_With_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "interpolate_with", 1786453358, Self'Address, [Xform_Argument'Address, Weight_Argument'Address],
         Result'Address);
      return Result;
   end Interpolate_With;

   Transform3D_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Transform3D; Xform : Godot.Transform3D) return Boolean is
      Xform_Argument : aliased constant Godot.Transform3D := Xform;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Transform3D_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "is_equal_approx", 696001652, Self'Address, [Xform_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Transform3D_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Transform3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Transform3D_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, "is_finite",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Transform3D_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform3D; Right : Long_Long_Integer) return Godot.Transform3D is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Evaluate (Transform3D_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform3D_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Transform3D; Right : Long_Long_Integer) return Godot.Transform3D is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Evaluate (Transform3D_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Transform3D_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform3D; Right : Long_Float) return Godot.Transform3D is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Evaluate (Transform3D_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform3D_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Transform3D; Right : Long_Float) return Godot.Transform3D is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Evaluate (Transform3D_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Transform3D_MULTIPLY_Vector3 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform3D; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Transform3D_MULTIPLY_Vector3, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform3D_MULTIPLY_Transform3D : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform3D; Right : Godot.Transform3D) return Godot.Transform3D is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Godot.Transform3D := Right;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Evaluate (Transform3D_MULTIPLY_Transform3D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Color_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Color;
      Min  : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0);
      Max  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) return Godot.Color is
      Min_Argument : aliased constant Godot.Color := Min;
      Max_Argument : aliased constant Godot.Color := Max;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "clamp", 105651410, Self'Address,
         [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Color_Inverted_Method : Runtime.Builtin_Method_Cache;

   function Inverted (Self : Godot.Color) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Inverted_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "inverted", 3334027602,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverted;

   Color_Lerp_Method : Runtime.Builtin_Method_Cache;

   function Lerp
     (Self   : Godot.Color;
      To     : Godot.Color;
      Weight : Long_Float) return Godot.Color is
      To_Argument : aliased constant Godot.Color := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Lerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "lerp", 402949615, Self'Address,
         [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Lerp;

   Color_Lightened_Method : Runtime.Builtin_Method_Cache;

   function Lightened (Self : Godot.Color; Amount : Long_Float) return Godot.Color is
      Amount_Argument : aliased constant Long_Float := Amount;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Lightened_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "lightened", 1466039168,
         Self'Address, [Amount_Argument'Address], Result'Address);
      return Result;
   end Lightened;

   Color_Darkened_Method : Runtime.Builtin_Method_Cache;

   function Darkened (Self : Godot.Color; Amount : Long_Float) return Godot.Color is
      Amount_Argument : aliased constant Long_Float := Amount;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Darkened_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "darkened", 1466039168,
         Self'Address, [Amount_Argument'Address], Result'Address);
      return Result;
   end Darkened;

   Color_Blend_Method : Runtime.Builtin_Method_Cache;

   function Blend (Self : Godot.Color; Over : Godot.Color) return Godot.Color is
      Over_Argument : aliased constant Godot.Color := Over;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Blend_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "blend", 3803690977,
         Self'Address, [Over_Argument'Address], Result'Address);
      return Result;
   end Blend;

   Color_Get_Luminance_Method : Runtime.Builtin_Method_Cache;

   function Get_Luminance (Self : Godot.Color) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Color_Get_Luminance_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "get_luminance",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Luminance;

   Color_Srgb_To_Linear_Method : Runtime.Builtin_Method_Cache;

   function Srgb_To_Linear (Self : Godot.Color) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Srgb_To_Linear_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "srgb_to_linear",
         3334027602, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Srgb_To_Linear;

   Color_Linear_To_Srgb_Method : Runtime.Builtin_Method_Cache;

   function Linear_To_Srgb (Self : Godot.Color) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Linear_To_Srgb_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "linear_to_srgb",
         3334027602, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Linear_To_Srgb;

   Color_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Color; To : Godot.Color) return Boolean is
      To_Argument : aliased constant Godot.Color := To;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Color_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "is_equal_approx",
         3167426256, Self'Address, [To_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Color_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE, Thin.GDEXTENSION_VARIANT_TYPE_COLOR,
         Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address, System.Null_Address, Result'Address);
      return Result;
   end "-";

   Color_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Color_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Color; Right : Long_Long_Integer) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY, Thin.GDEXTENSION_VARIANT_TYPE_COLOR,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Color_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Color; Right : Long_Long_Integer) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_COLOR,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Color_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Color; Right : Long_Float) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Color_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Color; Right : Long_Float) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_COLOR,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Color_ADD_Color : Runtime.Operator_Cache;

   function "+" (Left : Godot.Color; Right : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Godot.Color := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_ADD_Color, Thin.GDEXTENSION_VARIANT_OP_ADD, Thin.GDEXTENSION_VARIANT_TYPE_COLOR,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Color_SUBTRACT_Color : Runtime.Operator_Cache;

   function "-" (Left : Godot.Color; Right : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Godot.Color := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_SUBTRACT_Color, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Color_MULTIPLY_Color : Runtime.Operator_Cache;

   function "*" (Left : Godot.Color; Right : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Godot.Color := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_MULTIPLY_Color, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Color_DIVIDE_Color : Runtime.Operator_Cache;

   function "/" (Left : Godot.Color; Right : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Godot.Color := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_DIVIDE_Color, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_COLOR,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   int_MULTIPLY_Vector2 : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (int_MULTIPLY_Vector2, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY, Thin.GDEXTENSION_VARIANT_TYPE_INT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Vector2i : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (int_MULTIPLY_Vector2i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Vector3 : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (int_MULTIPLY_Vector3, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY, Thin.GDEXTENSION_VARIANT_TYPE_INT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Vector3i : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (int_MULTIPLY_Vector3i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Vector4 : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (int_MULTIPLY_Vector4, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY, Thin.GDEXTENSION_VARIANT_TYPE_INT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Vector4i : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (int_MULTIPLY_Vector4i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Quaternion : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Quaternion := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (int_MULTIPLY_Quaternion, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Color : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Color := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (int_MULTIPLY_Color, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY, Thin.GDEXTENSION_VARIANT_TYPE_INT,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Vector2 : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (float_MULTIPLY_Vector2, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Vector2i : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Vector2i) return Godot.Vector2 is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (float_MULTIPLY_Vector2i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Vector3 : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (float_MULTIPLY_Vector3, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Vector3i : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Vector3i) return Godot.Vector3 is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (float_MULTIPLY_Vector3i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Vector4 : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (float_MULTIPLY_Vector4, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Vector4i : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Vector4i) return Godot.Vector4 is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (float_MULTIPLY_Vector4i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Quaternion : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Quaternion := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (float_MULTIPLY_Quaternion, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Color : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Color := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (float_MULTIPLY_Color, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";


end Godot.Engine_Math;
