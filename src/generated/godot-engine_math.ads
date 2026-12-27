--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

--  The engine's own versions of the subprograms that package Godot computes in Ada (tools/templates/native.adb),
--  with the same profiles, and a check that the two agree. For testing the bindings; Godot's are the ones to call.
package Godot.Engine_Math is

   --  Compares each native subprogram with the engine's version on Trials random arguments. Report gets the first
   --  disagreement of each; Checked is the number of subprograms compared and Failed the number that disagreed.
   procedure Check
     (Trials  : Positive;
      Report  : not null access procedure (Text : String);
      Checked : out Natural;
      Failed  : out Natural);

   --  Calls each native subprogram on Trials random arguments, never the engine: it runs without Godot loaded.
   --  Calls is how many calls it made.
   procedure Exercise (Trials : Positive; Calls : out Natural);

   ----------------------------
   -- The engine's versions --
   ----------------------------

   function To_Vector2 (From : Godot.Vector2i) return Godot.Vector2;

   function Angle (Self : Godot.Vector2) return Long_Float;

   function Angle_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float;

   function Angle_To_Point (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float;

   function Direction_To (Self : Godot.Vector2; To : Godot.Vector2) return Godot.Vector2;

   function Distance_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float;

   function Distance_Squared_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float;

   function Length (Self : Godot.Vector2) return Long_Float;

   function Length_Squared (Self : Godot.Vector2) return Long_Float;

   function Limit_Length (Self : Godot.Vector2; Length : Long_Float := 1.0) return Godot.Vector2;

   function Normalized (Self : Godot.Vector2) return Godot.Vector2;

   function Is_Normalized (Self : Godot.Vector2) return Boolean;

   function Is_Equal_Approx (Self : Godot.Vector2; To : Godot.Vector2) return Boolean;

   function Is_Zero_Approx (Self : Godot.Vector2) return Boolean;

   function Is_Finite (Self : Godot.Vector2) return Boolean;

   function Inverse (Self : Godot.Vector2) return Godot.Vector2;

   function Posmod (Self : Godot.Vector2; Mod_Value : Long_Float) return Godot.Vector2;

   function Posmodv (Self : Godot.Vector2; Modv : Godot.Vector2) return Godot.Vector2;

   function Project (Self : Godot.Vector2; B : Godot.Vector2) return Godot.Vector2;

   function Lerp
     (Self   : Godot.Vector2;
      To     : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2;

   function Slerp
     (Self   : Godot.Vector2;
      To     : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2;

   function Max_Axis_Index (Self : Godot.Vector2) return Long_Long_Integer;

   function Min_Axis_Index (Self : Godot.Vector2) return Long_Long_Integer;

   function Move_Toward
     (Self        : Godot.Vector2;
      To          : Godot.Vector2;
      Delta_Value : Long_Float) return Godot.Vector2;

   function Rotated (Self : Godot.Vector2; Angle : Long_Float) return Godot.Vector2;

   function Orthogonal (Self : Godot.Vector2) return Godot.Vector2;

   function Floor (Self : Godot.Vector2) return Godot.Vector2;

   function Ceil (Self : Godot.Vector2) return Godot.Vector2;

   function Round (Self : Godot.Vector2) return Godot.Vector2;

   function Aspect (Self : Godot.Vector2) return Long_Float;

   function Dot (Self : Godot.Vector2; With_Value : Godot.Vector2) return Long_Float;

   function Slide (Self : Godot.Vector2; N : Godot.Vector2) return Godot.Vector2;

   function Bounce (Self : Godot.Vector2; N : Godot.Vector2) return Godot.Vector2;

   function Reflect (Self : Godot.Vector2; Line : Godot.Vector2) return Godot.Vector2;

   function Cross (Self : Godot.Vector2; With_Value : Godot.Vector2) return Long_Float;

   function Abs_Value (Self : Godot.Vector2) return Godot.Vector2;

   function Sign (Self : Godot.Vector2) return Godot.Vector2;

   function Clamp
     (Self : Godot.Vector2;
      Min  : Godot.Vector2;
      Max  : Godot.Vector2) return Godot.Vector2;

   function Clampf
     (Self : Godot.Vector2;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector2;

   function Snapped (Self : Godot.Vector2; Step : Godot.Vector2) return Godot.Vector2;

   function Snappedf (Self : Godot.Vector2; Step : Long_Float) return Godot.Vector2;

   function Min (Self : Godot.Vector2; With_Value : Godot.Vector2) return Godot.Vector2;

   function Minf (Self : Godot.Vector2; With_Value : Long_Float) return Godot.Vector2;

   function Max (Self : Godot.Vector2; With_Value : Godot.Vector2) return Godot.Vector2;

   function Maxf (Self : Godot.Vector2; With_Value : Long_Float) return Godot.Vector2;

   function From_Angle (Angle : Long_Float) return Godot.Vector2;

   function "-" (Left : Godot.Vector2) return Godot.Vector2;

   function "+" (Left : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Godot.Vector2; Right : Long_Long_Integer) return Godot.Vector2;

   function "/" (Left : Godot.Vector2; Right : Long_Long_Integer) return Godot.Vector2;

   function "*" (Left : Godot.Vector2; Right : Long_Float) return Godot.Vector2;

   function "/" (Left : Godot.Vector2; Right : Long_Float) return Godot.Vector2;

   function "<" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean;

   function "<=" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean;

   function ">" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean;

   function ">=" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean;

   function "+" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2;

   function "-" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2;

   function "/" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Godot.Vector2; Right : Godot.Transform2D) return Godot.Vector2;

   function To_Vector2i (From : Godot.Vector2) return Godot.Vector2i;

   function Aspect (Self : Godot.Vector2i) return Long_Float;

   function Max_Axis_Index (Self : Godot.Vector2i) return Long_Long_Integer;

   function Min_Axis_Index (Self : Godot.Vector2i) return Long_Long_Integer;

   function Distance_To (Self : Godot.Vector2i; To : Godot.Vector2i) return Long_Float;

   function Distance_Squared_To (Self : Godot.Vector2i; To : Godot.Vector2i) return Long_Long_Integer;

   function Length (Self : Godot.Vector2i) return Long_Float;

   function Length_Squared (Self : Godot.Vector2i) return Long_Long_Integer;

   function Sign (Self : Godot.Vector2i) return Godot.Vector2i;

   function Abs_Value (Self : Godot.Vector2i) return Godot.Vector2i;

   function Clamp
     (Self : Godot.Vector2i;
      Min  : Godot.Vector2i;
      Max  : Godot.Vector2i) return Godot.Vector2i;

   function Clampi
     (Self : Godot.Vector2i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector2i;

   function Snapped (Self : Godot.Vector2i; Step : Godot.Vector2i) return Godot.Vector2i;

   function Snappedi (Self : Godot.Vector2i; Step : Long_Long_Integer) return Godot.Vector2i;

   function Min (Self : Godot.Vector2i; With_Value : Godot.Vector2i) return Godot.Vector2i;

   function Mini (Self : Godot.Vector2i; With_Value : Long_Long_Integer) return Godot.Vector2i;

   function Max (Self : Godot.Vector2i; With_Value : Godot.Vector2i) return Godot.Vector2i;

   function Maxi (Self : Godot.Vector2i; With_Value : Long_Long_Integer) return Godot.Vector2i;

   function "-" (Left : Godot.Vector2i) return Godot.Vector2i;

   function "+" (Left : Godot.Vector2i) return Godot.Vector2i;

   function "*" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i;

   function "/" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i;

   function "rem" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i;

   function "*" (Left : Godot.Vector2i; Right : Long_Float) return Godot.Vector2;

   function "/" (Left : Godot.Vector2i; Right : Long_Float) return Godot.Vector2;

   function "<" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean;

   function "<=" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean;

   function ">" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean;

   function ">=" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean;

   function "+" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   function "-" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   function "*" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   function "/" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   function "rem" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   function To_Vector3 (From : Godot.Vector3i) return Godot.Vector3;

   function Min_Axis_Index (Self : Godot.Vector3) return Long_Long_Integer;

   function Max_Axis_Index (Self : Godot.Vector3) return Long_Long_Integer;

   function Angle_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float;

   function Signed_Angle_To
     (Self : Godot.Vector3;
      To   : Godot.Vector3;
      Axis : Godot.Vector3) return Long_Float;

   function Direction_To (Self : Godot.Vector3; To : Godot.Vector3) return Godot.Vector3;

   function Distance_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float;

   function Distance_Squared_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float;

   function Length (Self : Godot.Vector3) return Long_Float;

   function Length_Squared (Self : Godot.Vector3) return Long_Float;

   function Limit_Length (Self : Godot.Vector3; Length : Long_Float := 1.0) return Godot.Vector3;

   function Normalized (Self : Godot.Vector3) return Godot.Vector3;

   function Is_Normalized (Self : Godot.Vector3) return Boolean;

   function Is_Equal_Approx (Self : Godot.Vector3; To : Godot.Vector3) return Boolean;

   function Is_Zero_Approx (Self : Godot.Vector3) return Boolean;

   function Is_Finite (Self : Godot.Vector3) return Boolean;

   function Inverse (Self : Godot.Vector3) return Godot.Vector3;

   function Clamp
     (Self : Godot.Vector3;
      Min  : Godot.Vector3;
      Max  : Godot.Vector3) return Godot.Vector3;

   function Clampf
     (Self : Godot.Vector3;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector3;

   function Snapped (Self : Godot.Vector3; Step : Godot.Vector3) return Godot.Vector3;

   function Snappedf (Self : Godot.Vector3; Step : Long_Float) return Godot.Vector3;

   function Rotated
     (Self  : Godot.Vector3;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Vector3;

   function Lerp
     (Self   : Godot.Vector3;
      To     : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3;

   function Slerp
     (Self   : Godot.Vector3;
      To     : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3;

   function Move_Toward
     (Self        : Godot.Vector3;
      To          : Godot.Vector3;
      Delta_Value : Long_Float) return Godot.Vector3;

   function Dot (Self : Godot.Vector3; With_Value : Godot.Vector3) return Long_Float;

   function Cross (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3;

   function Outer (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Basis;

   function Abs_Value (Self : Godot.Vector3) return Godot.Vector3;

   function Floor (Self : Godot.Vector3) return Godot.Vector3;

   function Ceil (Self : Godot.Vector3) return Godot.Vector3;

   function Round (Self : Godot.Vector3) return Godot.Vector3;

   function Posmod (Self : Godot.Vector3; Mod_Value : Long_Float) return Godot.Vector3;

   function Posmodv (Self : Godot.Vector3; Modv : Godot.Vector3) return Godot.Vector3;

   function Project (Self : Godot.Vector3; B : Godot.Vector3) return Godot.Vector3;

   function Slide (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3;

   function Bounce (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3;

   function Reflect (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3;

   function Sign (Self : Godot.Vector3) return Godot.Vector3;

   function Min (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3;

   function Minf (Self : Godot.Vector3; With_Value : Long_Float) return Godot.Vector3;

   function Max (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3;

   function Maxf (Self : Godot.Vector3; With_Value : Long_Float) return Godot.Vector3;

   function "-" (Left : Godot.Vector3) return Godot.Vector3;

   function "+" (Left : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Godot.Vector3; Right : Long_Long_Integer) return Godot.Vector3;

   function "/" (Left : Godot.Vector3; Right : Long_Long_Integer) return Godot.Vector3;

   function "*" (Left : Godot.Vector3; Right : Long_Float) return Godot.Vector3;

   function "/" (Left : Godot.Vector3; Right : Long_Float) return Godot.Vector3;

   function "<" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean;

   function "<=" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean;

   function ">" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean;

   function ">=" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean;

   function "+" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3;

   function "-" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3;

   function "/" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Godot.Vector3; Right : Godot.Quaternion) return Godot.Vector3;

   function "*" (Left : Godot.Vector3; Right : Godot.Basis) return Godot.Vector3;

   function "*" (Left : Godot.Vector3; Right : Godot.Transform3D) return Godot.Vector3;

   function To_Vector3i (From : Godot.Vector3) return Godot.Vector3i;

   function Min_Axis_Index (Self : Godot.Vector3i) return Long_Long_Integer;

   function Max_Axis_Index (Self : Godot.Vector3i) return Long_Long_Integer;

   function Distance_To (Self : Godot.Vector3i; To : Godot.Vector3i) return Long_Float;

   function Distance_Squared_To (Self : Godot.Vector3i; To : Godot.Vector3i) return Long_Long_Integer;

   function Length (Self : Godot.Vector3i) return Long_Float;

   function Length_Squared (Self : Godot.Vector3i) return Long_Long_Integer;

   function Sign (Self : Godot.Vector3i) return Godot.Vector3i;

   function Abs_Value (Self : Godot.Vector3i) return Godot.Vector3i;

   function Clamp
     (Self : Godot.Vector3i;
      Min  : Godot.Vector3i;
      Max  : Godot.Vector3i) return Godot.Vector3i;

   function Clampi
     (Self : Godot.Vector3i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector3i;

   function Snapped (Self : Godot.Vector3i; Step : Godot.Vector3i) return Godot.Vector3i;

   function Snappedi (Self : Godot.Vector3i; Step : Long_Long_Integer) return Godot.Vector3i;

   function Min (Self : Godot.Vector3i; With_Value : Godot.Vector3i) return Godot.Vector3i;

   function Mini (Self : Godot.Vector3i; With_Value : Long_Long_Integer) return Godot.Vector3i;

   function Max (Self : Godot.Vector3i; With_Value : Godot.Vector3i) return Godot.Vector3i;

   function Maxi (Self : Godot.Vector3i; With_Value : Long_Long_Integer) return Godot.Vector3i;

   function "-" (Left : Godot.Vector3i) return Godot.Vector3i;

   function "+" (Left : Godot.Vector3i) return Godot.Vector3i;

   function "*" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i;

   function "/" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i;

   function "rem" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i;

   function "*" (Left : Godot.Vector3i; Right : Long_Float) return Godot.Vector3;

   function "/" (Left : Godot.Vector3i; Right : Long_Float) return Godot.Vector3;

   function "<" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean;

   function "<=" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean;

   function ">" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean;

   function ">=" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean;

   function "+" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   function "-" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   function "*" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   function "/" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   function "rem" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   function To_Transform2D (Rotation : Long_Float; Position : Godot.Vector2) return Godot.Transform2D;

   function Inverse (Self : Godot.Transform2D) return Godot.Transform2D;

   function Affine_Inverse (Self : Godot.Transform2D) return Godot.Transform2D;

   function Get_Rotation (Self : Godot.Transform2D) return Long_Float;

   function Get_Origin (Self : Godot.Transform2D) return Godot.Vector2;

   function Get_Scale (Self : Godot.Transform2D) return Godot.Vector2;

   function Get_Skew (Self : Godot.Transform2D) return Long_Float;

   function Orthonormalized (Self : Godot.Transform2D) return Godot.Transform2D;

   function Rotated (Self : Godot.Transform2D; Angle : Long_Float) return Godot.Transform2D;

   function Rotated_Local (Self : Godot.Transform2D; Angle : Long_Float) return Godot.Transform2D;

   function Scaled (Self : Godot.Transform2D; Scale : Godot.Vector2) return Godot.Transform2D;

   function Scaled_Local (Self : Godot.Transform2D; Scale : Godot.Vector2) return Godot.Transform2D;

   function Translated (Self : Godot.Transform2D; Offset : Godot.Vector2) return Godot.Transform2D;

   function Translated_Local (Self : Godot.Transform2D; Offset : Godot.Vector2) return Godot.Transform2D;

   function Determinant (Self : Godot.Transform2D) return Long_Float;

   function Basis_Xform (Self : Godot.Transform2D; V : Godot.Vector2) return Godot.Vector2;

   function Basis_Xform_Inv (Self : Godot.Transform2D; V : Godot.Vector2) return Godot.Vector2;

   function Is_Conformal (Self : Godot.Transform2D) return Boolean;

   function Is_Equal_Approx (Self : Godot.Transform2D; Xform : Godot.Transform2D) return Boolean;

   function Is_Finite (Self : Godot.Transform2D) return Boolean;

   function "*" (Left : Godot.Transform2D; Right : Long_Long_Integer) return Godot.Transform2D;

   function "/" (Left : Godot.Transform2D; Right : Long_Long_Integer) return Godot.Transform2D;

   function "*" (Left : Godot.Transform2D; Right : Long_Float) return Godot.Transform2D;

   function "/" (Left : Godot.Transform2D; Right : Long_Float) return Godot.Transform2D;

   function "*" (Left : Godot.Transform2D; Right : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Godot.Transform2D; Right : Godot.Transform2D) return Godot.Transform2D;

   function To_Vector4 (From : Godot.Vector4i) return Godot.Vector4;

   function Min_Axis_Index (Self : Godot.Vector4) return Long_Long_Integer;

   function Max_Axis_Index (Self : Godot.Vector4) return Long_Long_Integer;

   function Length (Self : Godot.Vector4) return Long_Float;

   function Length_Squared (Self : Godot.Vector4) return Long_Float;

   function Abs_Value (Self : Godot.Vector4) return Godot.Vector4;

   function Sign (Self : Godot.Vector4) return Godot.Vector4;

   function Floor (Self : Godot.Vector4) return Godot.Vector4;

   function Ceil (Self : Godot.Vector4) return Godot.Vector4;

   function Round (Self : Godot.Vector4) return Godot.Vector4;

   function Lerp
     (Self   : Godot.Vector4;
      To     : Godot.Vector4;
      Weight : Long_Float) return Godot.Vector4;

   function Posmod (Self : Godot.Vector4; Mod_Value : Long_Float) return Godot.Vector4;

   function Posmodv (Self : Godot.Vector4; Modv : Godot.Vector4) return Godot.Vector4;

   function Snapped (Self : Godot.Vector4; Step : Godot.Vector4) return Godot.Vector4;

   function Snappedf (Self : Godot.Vector4; Step : Long_Float) return Godot.Vector4;

   function Clamp
     (Self : Godot.Vector4;
      Min  : Godot.Vector4;
      Max  : Godot.Vector4) return Godot.Vector4;

   function Clampf
     (Self : Godot.Vector4;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector4;

   function Normalized (Self : Godot.Vector4) return Godot.Vector4;

   function Is_Normalized (Self : Godot.Vector4) return Boolean;

   function Direction_To (Self : Godot.Vector4; To : Godot.Vector4) return Godot.Vector4;

   function Distance_To (Self : Godot.Vector4; To : Godot.Vector4) return Long_Float;

   function Distance_Squared_To (Self : Godot.Vector4; To : Godot.Vector4) return Long_Float;

   function Dot (Self : Godot.Vector4; With_Value : Godot.Vector4) return Long_Float;

   function Inverse (Self : Godot.Vector4) return Godot.Vector4;

   function Is_Equal_Approx (Self : Godot.Vector4; To : Godot.Vector4) return Boolean;

   function Is_Zero_Approx (Self : Godot.Vector4) return Boolean;

   function Is_Finite (Self : Godot.Vector4) return Boolean;

   function Min (Self : Godot.Vector4; With_Value : Godot.Vector4) return Godot.Vector4;

   function Minf (Self : Godot.Vector4; With_Value : Long_Float) return Godot.Vector4;

   function Max (Self : Godot.Vector4; With_Value : Godot.Vector4) return Godot.Vector4;

   function Maxf (Self : Godot.Vector4; With_Value : Long_Float) return Godot.Vector4;

   function "-" (Left : Godot.Vector4) return Godot.Vector4;

   function "+" (Left : Godot.Vector4) return Godot.Vector4;

   function "*" (Left : Godot.Vector4; Right : Long_Long_Integer) return Godot.Vector4;

   function "/" (Left : Godot.Vector4; Right : Long_Long_Integer) return Godot.Vector4;

   function "*" (Left : Godot.Vector4; Right : Long_Float) return Godot.Vector4;

   function "/" (Left : Godot.Vector4; Right : Long_Float) return Godot.Vector4;

   function "<" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean;

   function "<=" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean;

   function ">" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean;

   function ">=" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean;

   function "+" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4;

   function "-" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4;

   function "*" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4;

   function "/" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4;

   function To_Vector4i (From : Godot.Vector4) return Godot.Vector4i;

   function Min_Axis_Index (Self : Godot.Vector4i) return Long_Long_Integer;

   function Max_Axis_Index (Self : Godot.Vector4i) return Long_Long_Integer;

   function Length (Self : Godot.Vector4i) return Long_Float;

   function Length_Squared (Self : Godot.Vector4i) return Long_Long_Integer;

   function Sign (Self : Godot.Vector4i) return Godot.Vector4i;

   function Abs_Value (Self : Godot.Vector4i) return Godot.Vector4i;

   function Clamp
     (Self : Godot.Vector4i;
      Min  : Godot.Vector4i;
      Max  : Godot.Vector4i) return Godot.Vector4i;

   function Clampi
     (Self : Godot.Vector4i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector4i;

   function Snapped (Self : Godot.Vector4i; Step : Godot.Vector4i) return Godot.Vector4i;

   function Snappedi (Self : Godot.Vector4i; Step : Long_Long_Integer) return Godot.Vector4i;

   function Min (Self : Godot.Vector4i; With_Value : Godot.Vector4i) return Godot.Vector4i;

   function Mini (Self : Godot.Vector4i; With_Value : Long_Long_Integer) return Godot.Vector4i;

   function Max (Self : Godot.Vector4i; With_Value : Godot.Vector4i) return Godot.Vector4i;

   function Maxi (Self : Godot.Vector4i; With_Value : Long_Long_Integer) return Godot.Vector4i;

   function Distance_To (Self : Godot.Vector4i; To : Godot.Vector4i) return Long_Float;

   function Distance_Squared_To (Self : Godot.Vector4i; To : Godot.Vector4i) return Long_Long_Integer;

   function "-" (Left : Godot.Vector4i) return Godot.Vector4i;

   function "+" (Left : Godot.Vector4i) return Godot.Vector4i;

   function "*" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i;

   function "/" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i;

   function "rem" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i;

   function "*" (Left : Godot.Vector4i; Right : Long_Float) return Godot.Vector4;

   function "/" (Left : Godot.Vector4i; Right : Long_Float) return Godot.Vector4;

   function "<" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean;

   function "<=" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean;

   function ">" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean;

   function ">=" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean;

   function "+" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   function "-" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   function "*" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   function "/" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   function "rem" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   function To_Plane (Normal : Godot.Vector3) return Godot.Plane;

   function To_Plane (Normal : Godot.Vector3; Point : Godot.Vector3) return Godot.Plane;

   function To_Plane
     (Point_1 : Godot.Vector3;
      Point_2 : Godot.Vector3;
      Point_3 : Godot.Vector3) return Godot.Plane;

   function To_Plane
     (A : Long_Float;
      B : Long_Float;
      C : Long_Float;
      D : Long_Float) return Godot.Plane;

   function Normalized (Self : Godot.Plane) return Godot.Plane;

   function Get_Center (Self : Godot.Plane) return Godot.Vector3;

   function Is_Equal_Approx (Self : Godot.Plane; To_Plane : Godot.Plane) return Boolean;

   function Is_Finite (Self : Godot.Plane) return Boolean;

   function Is_Point_Over (Self : Godot.Plane; Point : Godot.Vector3) return Boolean;

   function Distance_To (Self : Godot.Plane; Point : Godot.Vector3) return Long_Float;

   function Has_Point
     (Self      : Godot.Plane;
      Point     : Godot.Vector3;
      Tolerance : Long_Float := 1.0E-5) return Boolean;

   function Project (Self : Godot.Plane; Point : Godot.Vector3) return Godot.Vector3;

   function "-" (Left : Godot.Plane) return Godot.Plane;

   function "+" (Left : Godot.Plane) return Godot.Plane;

   function To_Quaternion (From : Godot.Basis) return Godot.Quaternion;

   function To_Quaternion (Axis : Godot.Vector3; Angle : Long_Float) return Godot.Quaternion;

   function Length (Self : Godot.Quaternion) return Long_Float;

   function Length_Squared (Self : Godot.Quaternion) return Long_Float;

   function Normalized (Self : Godot.Quaternion) return Godot.Quaternion;

   function Is_Normalized (Self : Godot.Quaternion) return Boolean;

   function Is_Equal_Approx (Self : Godot.Quaternion; To : Godot.Quaternion) return Boolean;

   function Is_Finite (Self : Godot.Quaternion) return Boolean;

   function Inverse (Self : Godot.Quaternion) return Godot.Quaternion;

   function Angle_To (Self : Godot.Quaternion; To : Godot.Quaternion) return Long_Float;

   function Dot (Self : Godot.Quaternion; With_Value : Godot.Quaternion) return Long_Float;

   function Slerp
     (Self   : Godot.Quaternion;
      To     : Godot.Quaternion;
      Weight : Long_Float) return Godot.Quaternion;

   function Get_Euler (Self : Godot.Quaternion; Order : Long_Long_Integer := 2) return Godot.Vector3;

   function From_Euler (Euler : Godot.Vector3) return Godot.Quaternion;

   function Get_Axis (Self : Godot.Quaternion) return Godot.Vector3;

   function Get_Angle (Self : Godot.Quaternion) return Long_Float;

   function "-" (Left : Godot.Quaternion) return Godot.Quaternion;

   function "+" (Left : Godot.Quaternion) return Godot.Quaternion;

   function "*" (Left : Godot.Quaternion; Right : Long_Long_Integer) return Godot.Quaternion;

   function "/" (Left : Godot.Quaternion; Right : Long_Long_Integer) return Godot.Quaternion;

   function "*" (Left : Godot.Quaternion; Right : Long_Float) return Godot.Quaternion;

   function "/" (Left : Godot.Quaternion; Right : Long_Float) return Godot.Quaternion;

   function "*" (Left : Godot.Quaternion; Right : Godot.Vector3) return Godot.Vector3;

   function "+" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion;

   function "-" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion;

   function "*" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion;

   function To_Basis (From : Godot.Quaternion) return Godot.Basis;

   function To_Basis (Axis : Godot.Vector3; Angle : Long_Float) return Godot.Basis;

   function To_Basis
     (X_Axis : Godot.Vector3;
      Y_Axis : Godot.Vector3;
      Z_Axis : Godot.Vector3) return Godot.Basis;

   function Inverse (Self : Godot.Basis) return Godot.Basis;

   function Transposed (Self : Godot.Basis) return Godot.Basis;

   function Orthonormalized (Self : Godot.Basis) return Godot.Basis;

   function Determinant (Self : Godot.Basis) return Long_Float;

   function Rotated
     (Self  : Godot.Basis;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Basis;

   function Scaled (Self : Godot.Basis; Scale : Godot.Vector3) return Godot.Basis;

   function Scaled_Local (Self : Godot.Basis; Scale : Godot.Vector3) return Godot.Basis;

   function Get_Scale (Self : Godot.Basis) return Godot.Vector3;

   function Get_Euler (Self : Godot.Basis; Order : Long_Long_Integer := 2) return Godot.Vector3;

   function Tdotx (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float;

   function Tdoty (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float;

   function Tdotz (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float;

   function Slerp
     (Self   : Godot.Basis;
      To     : Godot.Basis;
      Weight : Long_Float) return Godot.Basis;

   function Is_Conformal (Self : Godot.Basis) return Boolean;

   function Is_Equal_Approx (Self : Godot.Basis; B : Godot.Basis) return Boolean;

   function Is_Finite (Self : Godot.Basis) return Boolean;

   function Is_Orthonormal (Self : Godot.Basis) return Boolean;

   function Get_Rotation_Quaternion (Self : Godot.Basis) return Godot.Quaternion;

   function Looking_At
     (Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) return Godot.Basis;

   function From_Scale (Scale : Godot.Vector3) return Godot.Basis;

   function From_Euler (Euler : Godot.Vector3; Order : Long_Long_Integer := 2) return Godot.Basis;

   function "*" (Left : Godot.Basis; Right : Long_Long_Integer) return Godot.Basis;

   function "/" (Left : Godot.Basis; Right : Long_Long_Integer) return Godot.Basis;

   function "*" (Left : Godot.Basis; Right : Long_Float) return Godot.Basis;

   function "/" (Left : Godot.Basis; Right : Long_Float) return Godot.Basis;

   function "*" (Left : Godot.Basis; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Godot.Basis; Right : Godot.Basis) return Godot.Basis;

   function To_Transform3D
     (X_Axis : Godot.Vector3;
      Y_Axis : Godot.Vector3;
      Z_Axis : Godot.Vector3;
      Origin : Godot.Vector3) return Godot.Transform3D;

   function Inverse (Self : Godot.Transform3D) return Godot.Transform3D;

   function Affine_Inverse (Self : Godot.Transform3D) return Godot.Transform3D;

   function Orthonormalized (Self : Godot.Transform3D) return Godot.Transform3D;

   function Rotated
     (Self  : Godot.Transform3D;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Transform3D;

   function Rotated_Local
     (Self  : Godot.Transform3D;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Transform3D;

   function Scaled (Self : Godot.Transform3D; Scale : Godot.Vector3) return Godot.Transform3D;

   function Scaled_Local (Self : Godot.Transform3D; Scale : Godot.Vector3) return Godot.Transform3D;

   function Translated (Self : Godot.Transform3D; Offset : Godot.Vector3) return Godot.Transform3D;

   function Translated_Local (Self : Godot.Transform3D; Offset : Godot.Vector3) return Godot.Transform3D;

   function Looking_At
     (Self            : Godot.Transform3D;
      Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) return Godot.Transform3D;

   function Interpolate_With
     (Self   : Godot.Transform3D;
      Xform  : Godot.Transform3D;
      Weight : Long_Float) return Godot.Transform3D;

   function Is_Equal_Approx (Self : Godot.Transform3D; Xform : Godot.Transform3D) return Boolean;

   function Is_Finite (Self : Godot.Transform3D) return Boolean;

   function "*" (Left : Godot.Transform3D; Right : Long_Long_Integer) return Godot.Transform3D;

   function "/" (Left : Godot.Transform3D; Right : Long_Long_Integer) return Godot.Transform3D;

   function "*" (Left : Godot.Transform3D; Right : Long_Float) return Godot.Transform3D;

   function "/" (Left : Godot.Transform3D; Right : Long_Float) return Godot.Transform3D;

   function "*" (Left : Godot.Transform3D; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Godot.Transform3D; Right : Godot.Transform3D) return Godot.Transform3D;

   function Clamp
     (Self : Godot.Color;
      Min  : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0);
      Max  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) return Godot.Color;

   function Inverted (Self : Godot.Color) return Godot.Color;

   function Lerp
     (Self   : Godot.Color;
      To     : Godot.Color;
      Weight : Long_Float) return Godot.Color;

   function Lightened (Self : Godot.Color; Amount : Long_Float) return Godot.Color;

   function Darkened (Self : Godot.Color; Amount : Long_Float) return Godot.Color;

   function Blend (Self : Godot.Color; Over : Godot.Color) return Godot.Color;

   function Get_Luminance (Self : Godot.Color) return Long_Float;

   function Srgb_To_Linear (Self : Godot.Color) return Godot.Color;

   function Linear_To_Srgb (Self : Godot.Color) return Godot.Color;

   function Is_Equal_Approx (Self : Godot.Color; To : Godot.Color) return Boolean;

   function "-" (Left : Godot.Color) return Godot.Color;

   function "+" (Left : Godot.Color) return Godot.Color;

   function "*" (Left : Godot.Color; Right : Long_Long_Integer) return Godot.Color;

   function "/" (Left : Godot.Color; Right : Long_Long_Integer) return Godot.Color;

   function "*" (Left : Godot.Color; Right : Long_Float) return Godot.Color;

   function "/" (Left : Godot.Color; Right : Long_Float) return Godot.Color;

   function "+" (Left : Godot.Color; Right : Godot.Color) return Godot.Color;

   function "-" (Left : Godot.Color; Right : Godot.Color) return Godot.Color;

   function "*" (Left : Godot.Color; Right : Godot.Color) return Godot.Color;

   function "/" (Left : Godot.Color; Right : Godot.Color) return Godot.Color;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector2i) return Godot.Vector2i;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector3i) return Godot.Vector3i;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector4) return Godot.Vector4;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector4i) return Godot.Vector4i;

   function "*" (Left : Long_Long_Integer; Right : Godot.Quaternion) return Godot.Quaternion;

   function "*" (Left : Long_Long_Integer; Right : Godot.Color) return Godot.Color;

   function "*" (Left : Long_Float; Right : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Long_Float; Right : Godot.Vector2i) return Godot.Vector2;

   function "*" (Left : Long_Float; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Long_Float; Right : Godot.Vector3i) return Godot.Vector3;

   function "*" (Left : Long_Float; Right : Godot.Vector4) return Godot.Vector4;

   function "*" (Left : Long_Float; Right : Godot.Vector4i) return Godot.Vector4;

   function "*" (Left : Long_Float; Right : Godot.Quaternion) return Godot.Quaternion;

   function "*" (Left : Long_Float; Right : Godot.Color) return Godot.Color;


end Godot.Engine_Math;
