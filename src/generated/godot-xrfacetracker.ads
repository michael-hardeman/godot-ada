--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Signals;
with Godot.XRTracker;

package Godot.XRFaceTracker is

   type XRFaceTracker is new Godot.XRTracker.XRTracker with null record;

   type BlendShapeEntry is
     (FT_EYE_LOOK_OUT_RIGHT,
      FT_EYE_LOOK_IN_RIGHT,
      FT_EYE_LOOK_UP_RIGHT,
      FT_EYE_LOOK_DOWN_RIGHT,
      FT_EYE_LOOK_OUT_LEFT,
      FT_EYE_LOOK_IN_LEFT,
      FT_EYE_LOOK_UP_LEFT,
      FT_EYE_LOOK_DOWN_LEFT,
      FT_EYE_CLOSED_RIGHT,
      FT_EYE_CLOSED_LEFT,
      FT_EYE_SQUINT_RIGHT,
      FT_EYE_SQUINT_LEFT,
      FT_EYE_WIDE_RIGHT,
      FT_EYE_WIDE_LEFT,
      FT_EYE_DILATION_RIGHT,
      FT_EYE_DILATION_LEFT,
      FT_EYE_CONSTRICT_RIGHT,
      FT_EYE_CONSTRICT_LEFT,
      FT_BROW_PINCH_RIGHT,
      FT_BROW_PINCH_LEFT,
      FT_BROW_LOWERER_RIGHT,
      FT_BROW_LOWERER_LEFT,
      FT_BROW_INNER_UP_RIGHT,
      FT_BROW_INNER_UP_LEFT,
      FT_BROW_OUTER_UP_RIGHT,
      FT_BROW_OUTER_UP_LEFT,
      FT_NOSE_SNEER_RIGHT,
      FT_NOSE_SNEER_LEFT,
      FT_NASAL_DILATION_RIGHT,
      FT_NASAL_DILATION_LEFT,
      FT_NASAL_CONSTRICT_RIGHT,
      FT_NASAL_CONSTRICT_LEFT,
      FT_CHEEK_SQUINT_RIGHT,
      FT_CHEEK_SQUINT_LEFT,
      FT_CHEEK_PUFF_RIGHT,
      FT_CHEEK_PUFF_LEFT,
      FT_CHEEK_SUCK_RIGHT,
      FT_CHEEK_SUCK_LEFT,
      FT_JAW_OPEN,
      FT_MOUTH_CLOSED,
      FT_JAW_RIGHT,
      FT_JAW_LEFT,
      FT_JAW_FORWARD,
      FT_JAW_BACKWARD,
      FT_JAW_CLENCH,
      FT_JAW_MANDIBLE_RAISE,
      FT_LIP_SUCK_UPPER_RIGHT,
      FT_LIP_SUCK_UPPER_LEFT,
      FT_LIP_SUCK_LOWER_RIGHT,
      FT_LIP_SUCK_LOWER_LEFT,
      FT_LIP_SUCK_CORNER_RIGHT,
      FT_LIP_SUCK_CORNER_LEFT,
      FT_LIP_FUNNEL_UPPER_RIGHT,
      FT_LIP_FUNNEL_UPPER_LEFT,
      FT_LIP_FUNNEL_LOWER_RIGHT,
      FT_LIP_FUNNEL_LOWER_LEFT,
      FT_LIP_PUCKER_UPPER_RIGHT,
      FT_LIP_PUCKER_UPPER_LEFT,
      FT_LIP_PUCKER_LOWER_RIGHT,
      FT_LIP_PUCKER_LOWER_LEFT,
      FT_MOUTH_UPPER_UP_RIGHT,
      FT_MOUTH_UPPER_UP_LEFT,
      FT_MOUTH_LOWER_DOWN_RIGHT,
      FT_MOUTH_LOWER_DOWN_LEFT,
      FT_MOUTH_UPPER_DEEPEN_RIGHT,
      FT_MOUTH_UPPER_DEEPEN_LEFT,
      FT_MOUTH_UPPER_RIGHT,
      FT_MOUTH_UPPER_LEFT,
      FT_MOUTH_LOWER_RIGHT,
      FT_MOUTH_LOWER_LEFT,
      FT_MOUTH_CORNER_PULL_RIGHT,
      FT_MOUTH_CORNER_PULL_LEFT,
      FT_MOUTH_CORNER_SLANT_RIGHT,
      FT_MOUTH_CORNER_SLANT_LEFT,
      FT_MOUTH_FROWN_RIGHT,
      FT_MOUTH_FROWN_LEFT,
      FT_MOUTH_STRETCH_RIGHT,
      FT_MOUTH_STRETCH_LEFT,
      FT_MOUTH_DIMPLE_RIGHT,
      FT_MOUTH_DIMPLE_LEFT,
      FT_MOUTH_RAISER_UPPER,
      FT_MOUTH_RAISER_LOWER,
      FT_MOUTH_PRESS_RIGHT,
      FT_MOUTH_PRESS_LEFT,
      FT_MOUTH_TIGHTENER_RIGHT,
      FT_MOUTH_TIGHTENER_LEFT,
      FT_TONGUE_OUT,
      FT_TONGUE_UP,
      FT_TONGUE_DOWN,
      FT_TONGUE_RIGHT,
      FT_TONGUE_LEFT,
      FT_TONGUE_ROLL,
      FT_TONGUE_BLEND_DOWN,
      FT_TONGUE_CURL_UP,
      FT_TONGUE_SQUISH,
      FT_TONGUE_FLAT,
      FT_TONGUE_TWIST_RIGHT,
      FT_TONGUE_TWIST_LEFT,
      FT_SOFT_PALATE_CLOSE,
      FT_THROAT_SWALLOW,
      FT_NECK_FLEX_RIGHT,
      FT_NECK_FLEX_LEFT,
      FT_EYE_CLOSED,
      FT_EYE_WIDE,
      FT_EYE_SQUINT,
      FT_EYE_DILATION,
      FT_EYE_CONSTRICT,
      FT_BROW_DOWN_RIGHT,
      FT_BROW_DOWN_LEFT,
      FT_BROW_DOWN,
      FT_BROW_UP_RIGHT,
      FT_BROW_UP_LEFT,
      FT_BROW_UP,
      FT_NOSE_SNEER,
      FT_NASAL_DILATION,
      FT_NASAL_CONSTRICT,
      FT_CHEEK_PUFF,
      FT_CHEEK_SUCK,
      FT_CHEEK_SQUINT,
      FT_LIP_SUCK_UPPER,
      FT_LIP_SUCK_LOWER,
      FT_LIP_SUCK,
      FT_LIP_FUNNEL_UPPER,
      FT_LIP_FUNNEL_LOWER,
      FT_LIP_FUNNEL,
      FT_LIP_PUCKER_UPPER,
      FT_LIP_PUCKER_LOWER,
      FT_LIP_PUCKER,
      FT_MOUTH_UPPER_UP,
      FT_MOUTH_LOWER_DOWN,
      FT_MOUTH_OPEN,
      FT_MOUTH_RIGHT,
      FT_MOUTH_LEFT,
      FT_MOUTH_SMILE_RIGHT,
      FT_MOUTH_SMILE_LEFT,
      FT_MOUTH_SMILE,
      FT_MOUTH_SAD_RIGHT,
      FT_MOUTH_SAD_LEFT,
      FT_MOUTH_SAD,
      FT_MOUTH_STRETCH,
      FT_MOUTH_DIMPLE,
      FT_MOUTH_TIGHTENER,
      FT_MOUTH_PRESS,
      FT_MAX);
   for BlendShapeEntry use
     (FT_EYE_LOOK_OUT_RIGHT => 0,
      FT_EYE_LOOK_IN_RIGHT => 1,
      FT_EYE_LOOK_UP_RIGHT => 2,
      FT_EYE_LOOK_DOWN_RIGHT => 3,
      FT_EYE_LOOK_OUT_LEFT => 4,
      FT_EYE_LOOK_IN_LEFT => 5,
      FT_EYE_LOOK_UP_LEFT => 6,
      FT_EYE_LOOK_DOWN_LEFT => 7,
      FT_EYE_CLOSED_RIGHT => 8,
      FT_EYE_CLOSED_LEFT => 9,
      FT_EYE_SQUINT_RIGHT => 10,
      FT_EYE_SQUINT_LEFT => 11,
      FT_EYE_WIDE_RIGHT => 12,
      FT_EYE_WIDE_LEFT => 13,
      FT_EYE_DILATION_RIGHT => 14,
      FT_EYE_DILATION_LEFT => 15,
      FT_EYE_CONSTRICT_RIGHT => 16,
      FT_EYE_CONSTRICT_LEFT => 17,
      FT_BROW_PINCH_RIGHT => 18,
      FT_BROW_PINCH_LEFT => 19,
      FT_BROW_LOWERER_RIGHT => 20,
      FT_BROW_LOWERER_LEFT => 21,
      FT_BROW_INNER_UP_RIGHT => 22,
      FT_BROW_INNER_UP_LEFT => 23,
      FT_BROW_OUTER_UP_RIGHT => 24,
      FT_BROW_OUTER_UP_LEFT => 25,
      FT_NOSE_SNEER_RIGHT => 26,
      FT_NOSE_SNEER_LEFT => 27,
      FT_NASAL_DILATION_RIGHT => 28,
      FT_NASAL_DILATION_LEFT => 29,
      FT_NASAL_CONSTRICT_RIGHT => 30,
      FT_NASAL_CONSTRICT_LEFT => 31,
      FT_CHEEK_SQUINT_RIGHT => 32,
      FT_CHEEK_SQUINT_LEFT => 33,
      FT_CHEEK_PUFF_RIGHT => 34,
      FT_CHEEK_PUFF_LEFT => 35,
      FT_CHEEK_SUCK_RIGHT => 36,
      FT_CHEEK_SUCK_LEFT => 37,
      FT_JAW_OPEN => 38,
      FT_MOUTH_CLOSED => 39,
      FT_JAW_RIGHT => 40,
      FT_JAW_LEFT => 41,
      FT_JAW_FORWARD => 42,
      FT_JAW_BACKWARD => 43,
      FT_JAW_CLENCH => 44,
      FT_JAW_MANDIBLE_RAISE => 45,
      FT_LIP_SUCK_UPPER_RIGHT => 46,
      FT_LIP_SUCK_UPPER_LEFT => 47,
      FT_LIP_SUCK_LOWER_RIGHT => 48,
      FT_LIP_SUCK_LOWER_LEFT => 49,
      FT_LIP_SUCK_CORNER_RIGHT => 50,
      FT_LIP_SUCK_CORNER_LEFT => 51,
      FT_LIP_FUNNEL_UPPER_RIGHT => 52,
      FT_LIP_FUNNEL_UPPER_LEFT => 53,
      FT_LIP_FUNNEL_LOWER_RIGHT => 54,
      FT_LIP_FUNNEL_LOWER_LEFT => 55,
      FT_LIP_PUCKER_UPPER_RIGHT => 56,
      FT_LIP_PUCKER_UPPER_LEFT => 57,
      FT_LIP_PUCKER_LOWER_RIGHT => 58,
      FT_LIP_PUCKER_LOWER_LEFT => 59,
      FT_MOUTH_UPPER_UP_RIGHT => 60,
      FT_MOUTH_UPPER_UP_LEFT => 61,
      FT_MOUTH_LOWER_DOWN_RIGHT => 62,
      FT_MOUTH_LOWER_DOWN_LEFT => 63,
      FT_MOUTH_UPPER_DEEPEN_RIGHT => 64,
      FT_MOUTH_UPPER_DEEPEN_LEFT => 65,
      FT_MOUTH_UPPER_RIGHT => 66,
      FT_MOUTH_UPPER_LEFT => 67,
      FT_MOUTH_LOWER_RIGHT => 68,
      FT_MOUTH_LOWER_LEFT => 69,
      FT_MOUTH_CORNER_PULL_RIGHT => 70,
      FT_MOUTH_CORNER_PULL_LEFT => 71,
      FT_MOUTH_CORNER_SLANT_RIGHT => 72,
      FT_MOUTH_CORNER_SLANT_LEFT => 73,
      FT_MOUTH_FROWN_RIGHT => 74,
      FT_MOUTH_FROWN_LEFT => 75,
      FT_MOUTH_STRETCH_RIGHT => 76,
      FT_MOUTH_STRETCH_LEFT => 77,
      FT_MOUTH_DIMPLE_RIGHT => 78,
      FT_MOUTH_DIMPLE_LEFT => 79,
      FT_MOUTH_RAISER_UPPER => 80,
      FT_MOUTH_RAISER_LOWER => 81,
      FT_MOUTH_PRESS_RIGHT => 82,
      FT_MOUTH_PRESS_LEFT => 83,
      FT_MOUTH_TIGHTENER_RIGHT => 84,
      FT_MOUTH_TIGHTENER_LEFT => 85,
      FT_TONGUE_OUT => 86,
      FT_TONGUE_UP => 87,
      FT_TONGUE_DOWN => 88,
      FT_TONGUE_RIGHT => 89,
      FT_TONGUE_LEFT => 90,
      FT_TONGUE_ROLL => 91,
      FT_TONGUE_BLEND_DOWN => 92,
      FT_TONGUE_CURL_UP => 93,
      FT_TONGUE_SQUISH => 94,
      FT_TONGUE_FLAT => 95,
      FT_TONGUE_TWIST_RIGHT => 96,
      FT_TONGUE_TWIST_LEFT => 97,
      FT_SOFT_PALATE_CLOSE => 98,
      FT_THROAT_SWALLOW => 99,
      FT_NECK_FLEX_RIGHT => 100,
      FT_NECK_FLEX_LEFT => 101,
      FT_EYE_CLOSED => 102,
      FT_EYE_WIDE => 103,
      FT_EYE_SQUINT => 104,
      FT_EYE_DILATION => 105,
      FT_EYE_CONSTRICT => 106,
      FT_BROW_DOWN_RIGHT => 107,
      FT_BROW_DOWN_LEFT => 108,
      FT_BROW_DOWN => 109,
      FT_BROW_UP_RIGHT => 110,
      FT_BROW_UP_LEFT => 111,
      FT_BROW_UP => 112,
      FT_NOSE_SNEER => 113,
      FT_NASAL_DILATION => 114,
      FT_NASAL_CONSTRICT => 115,
      FT_CHEEK_PUFF => 116,
      FT_CHEEK_SUCK => 117,
      FT_CHEEK_SQUINT => 118,
      FT_LIP_SUCK_UPPER => 119,
      FT_LIP_SUCK_LOWER => 120,
      FT_LIP_SUCK => 121,
      FT_LIP_FUNNEL_UPPER => 122,
      FT_LIP_FUNNEL_LOWER => 123,
      FT_LIP_FUNNEL => 124,
      FT_LIP_PUCKER_UPPER => 125,
      FT_LIP_PUCKER_LOWER => 126,
      FT_LIP_PUCKER => 127,
      FT_MOUTH_UPPER_UP => 128,
      FT_MOUTH_LOWER_DOWN => 129,
      FT_MOUTH_OPEN => 130,
      FT_MOUTH_RIGHT => 131,
      FT_MOUTH_LEFT => 132,
      FT_MOUTH_SMILE_RIGHT => 133,
      FT_MOUTH_SMILE_LEFT => 134,
      FT_MOUTH_SMILE => 135,
      FT_MOUTH_SAD_RIGHT => 136,
      FT_MOUTH_SAD_LEFT => 137,
      FT_MOUTH_SAD => 138,
      FT_MOUTH_STRETCH => 139,
      FT_MOUTH_DIMPLE => 140,
      FT_MOUTH_TIGHTENER => 141,
      FT_MOUTH_PRESS => 142,
      FT_MAX => 143);
   for BlendShapeEntry'Size use 64;

   --  A new XRFaceTracker, like XRFaceTracker.new () in GDScript.
   function Create return XRFaceTracker'Class;

   function Get_Blend_Shape
     (Self        : Godot.XRFaceTracker.XRFaceTracker;
      Blend_Shape : Godot.XRFaceTracker.BlendShapeEntry) return Float;

   procedure Set_Blend_Shape
     (Self        : Godot.XRFaceTracker.XRFaceTracker;
      Blend_Shape : Godot.XRFaceTracker.BlendShapeEntry;
      Weight      : Float);

   function Get_Blend_Shapes (Self : Godot.XRFaceTracker.XRFaceTracker) return Godot.PackedFloat32Array;

   procedure Set_Blend_Shapes (Self : Godot.XRFaceTracker.XRFaceTracker; Weights : Godot.PackedFloat32Array);

   --  Make Extended, an Ada type derived from XRFaceTracker, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRFaceTracker.XRFaceTracker with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "XRFaceTracker", Runs_In_Editor, Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.XRFaceTracker;
