with Ada.Command_Line;
with Ada.Numerics;
with Ada.Text_IO;
with Godot.Engine_Math;

--  Godot's vector, matrix and color math without the engine: every native subprogram runs (a call into the engine
--  would fail here, since no engine gave the library its functions), and a few give answers worked out by hand.
--  The smoke test compares each with the engine's own.
procedure Math_Check is
   use Godot;

   Failures : Natural := 0;

   procedure Check (Condition : Boolean; What : String) is
   begin
      if not Condition then
         Failures := Failures + 1;
         Ada.Text_IO.Put_Line ("MATH FAIL: " & What);
      end if;
   end Check;

   function Near (A, B : Float) return Boolean is (abs (A - B) < 1.0E-5);
   function Near (A, B : Vector3) return Boolean is (Near (A.X, B.X) and then Near (A.Y, B.Y) and then Near (A.Z, B.Z));

   HALF_PI : constant Long_Float := Ada.Numerics.Pi / 2.0;
   Calls   : Natural;
begin
   Engine_Math.Exercise (50, Calls);
   Check (Calls > 300 * 50, "Exercise made only" & Calls'Image & " calls");

   Check (Cross (Vector3'(1.0, 0.0, 0.0), Vector3'(0.0, 1.0, 0.0)) = (0.0, 0.0, 1.0), "X cross Y is Z");
   Check (Near (To_Basis (Vector3'(0.0, 1.0, 0.0), HALF_PI) * Vector3'(1.0, 0.0, 0.0), (0.0, 0.0, -1.0)),
          "a quarter turn about Y takes X to -Z");
   declare
      --  Godot's Basis constructor takes axes (columns); the record holds rows.
      B : constant Basis := To_Basis (Vector3'(1.0, 2.0, 3.0), Vector3'(4.0, 5.0, 6.0), Vector3'(7.0, 8.0, 9.0));
   begin
      Check (B.Row_X = (1.0, 4.0, 7.0) and then B * Vector3'(0.0, 1.0, 0.0) = (4.0, 5.0, 6.0)
             and then X_Axis (B) = (1.0, 2.0, 3.0) and then Y_Axis (B) = (4.0, 5.0, 6.0)
             and then Z_Axis (B) = (7.0, 8.0, 9.0),
             "To_Basis takes axes, and X_Axis .. Z_Axis give them back: " & B'Image);
   end;
   declare
      Quarter : constant Quaternion := To_Quaternion (Vector3'(0.0, 0.0, 1.0), HALF_PI);
      Eighth  : constant Quaternion := To_Quaternion (Vector3'(0.0, 0.0, 1.0), HALF_PI / 2.0);
      Half    : constant Quaternion := Slerp (QUATERNION_IDENTITY, Quarter, 0.5);
   begin
      Check (Near (Half.Z, Eighth.Z) and then Near (Half.W, Eighth.W), "slerp halfway to a quarter turn is an eighth");
   end;
   declare
      T : constant Transform3D :=
        (Basis => To_Basis (Vector3'(0.6, 0.0, 0.8), 1.0), Origin => (1.0, -2.0, 3.0));
      I : constant Transform3D := Inverse (T) * T;
   begin
      Check (Near (I.Basis.Row_X, (1.0, 0.0, 0.0)) and then Near (I.Basis.Row_Y, (0.0, 1.0, 0.0))
             and then Near (I.Basis.Row_Z, (0.0, 0.0, 1.0)) and then Near (I.Origin, (0.0, 0.0, 0.0)),
             "a rigid transform's inverse undoes it");
   end;
   Check (Vector2i'(7, -7) rem Vector2i'(3, 3) = (1, -1) and then Vector2i'(7, -7) / 2 = (3, -3),
          "integer vectors divide toward zero, as C++ does");
   Check (-Color'(0.25, 0.5, 0.75, 1.0) = (0.75, 0.5, 0.25, 0.0), "Color negation is 1 - each channel");
   Check (Vector3'(1.0, 2.0, 3.0) < Vector3'(1.0, 2.0, 4.0) and then not (Vector3'(2.0, 0.0, 0.0) < (1.0, 9.0, 9.0)),
          "vectors compare in order X, Y, Z");

   Ada.Text_IO.Put_Line (if Failures = 0 then "MATH PASS" else "MATH FAIL:" & Failures'Image & " checks failed");
   Ada.Command_Line.Set_Exit_Status (if Failures = 0 then Ada.Command_Line.Success else Ada.Command_Line.Failure);
end Math_Check;
