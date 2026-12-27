--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.XRTracker;

package Godot.XRFaceTracker is

   --  A tracked face.
   --
   --  An instance of this object represents a tracked face and its corresponding blend shapes. The blend shapes
   --  come from the Unified Expressions
   --  (https://docs.vrcft.io/docs/tutorial-avatars/tutorial-avatars-extras/unified-blendshapes) standard, and
   --  contain extended details and visuals for each blend shape. Additionally the Tracking Standard Comparison
   --  (https://docs.vrcft.io/docs/tutorial-avatars/tutorial-avatars-extras/compatibility/overview) page
   --  documents the relationship between Unified Expressions and other standards.
   --  As face trackers are turned on they are registered with the XRServer.
   type XRFaceTracker is new Godot.XRTracker.XRTracker with null record;

   type BlendShapeEntry is
      --  Right eye looks outwards.
     (FT_EYE_LOOK_OUT_RIGHT,
      --  Right eye looks inwards.
      FT_EYE_LOOK_IN_RIGHT,
      --  Right eye looks upwards.
      FT_EYE_LOOK_UP_RIGHT,
      --  Right eye looks downwards.
      FT_EYE_LOOK_DOWN_RIGHT,
      --  Left eye looks outwards.
      FT_EYE_LOOK_OUT_LEFT,
      --  Left eye looks inwards.
      FT_EYE_LOOK_IN_LEFT,
      --  Left eye looks upwards.
      FT_EYE_LOOK_UP_LEFT,
      --  Left eye looks downwards.
      FT_EYE_LOOK_DOWN_LEFT,
      --  Closes the right eyelid.
      FT_EYE_CLOSED_RIGHT,
      --  Closes the left eyelid.
      FT_EYE_CLOSED_LEFT,
      --  Squeezes the right eye socket muscles.
      FT_EYE_SQUINT_RIGHT,
      --  Squeezes the left eye socket muscles.
      FT_EYE_SQUINT_LEFT,
      --  Right eyelid widens beyond relaxed.
      FT_EYE_WIDE_RIGHT,
      --  Left eyelid widens beyond relaxed.
      FT_EYE_WIDE_LEFT,
      --  Dilates the right eye pupil.
      FT_EYE_DILATION_RIGHT,
      --  Dilates the left eye pupil.
      FT_EYE_DILATION_LEFT,
      --  Constricts the right eye pupil.
      FT_EYE_CONSTRICT_RIGHT,
      --  Constricts the left eye pupil.
      FT_EYE_CONSTRICT_LEFT,
      --  Right eyebrow pinches in.
      FT_BROW_PINCH_RIGHT,
      --  Left eyebrow pinches in.
      FT_BROW_PINCH_LEFT,
      --  Outer right eyebrow pulls down.
      FT_BROW_LOWERER_RIGHT,
      --  Outer left eyebrow pulls down.
      FT_BROW_LOWERER_LEFT,
      --  Inner right eyebrow pulls up.
      FT_BROW_INNER_UP_RIGHT,
      --  Inner left eyebrow pulls up.
      FT_BROW_INNER_UP_LEFT,
      --  Outer right eyebrow pulls up.
      FT_BROW_OUTER_UP_RIGHT,
      --  Outer left eyebrow pulls up.
      FT_BROW_OUTER_UP_LEFT,
      --  Right side face sneers.
      FT_NOSE_SNEER_RIGHT,
      --  Left side face sneers.
      FT_NOSE_SNEER_LEFT,
      --  Right side nose canal dilates.
      FT_NASAL_DILATION_RIGHT,
      --  Left side nose canal dilates.
      FT_NASAL_DILATION_LEFT,
      --  Right side nose canal constricts.
      FT_NASAL_CONSTRICT_RIGHT,
      --  Left side nose canal constricts.
      FT_NASAL_CONSTRICT_LEFT,
      --  Raises the right side cheek.
      FT_CHEEK_SQUINT_RIGHT,
      --  Raises the left side cheek.
      FT_CHEEK_SQUINT_LEFT,
      --  Puffs the right side cheek.
      FT_CHEEK_PUFF_RIGHT,
      --  Puffs the left side cheek.
      FT_CHEEK_PUFF_LEFT,
      --  Sucks in the right side cheek.
      FT_CHEEK_SUCK_RIGHT,
      --  Sucks in the left side cheek.
      FT_CHEEK_SUCK_LEFT,
      --  Opens jawbone.
      FT_JAW_OPEN,
      --  Closes the mouth.
      FT_MOUTH_CLOSED,
      --  Pushes jawbone right.
      FT_JAW_RIGHT,
      --  Pushes jawbone left.
      FT_JAW_LEFT,
      --  Pushes jawbone forward.
      FT_JAW_FORWARD,
      --  Pushes jawbone backward.
      FT_JAW_BACKWARD,
      --  Flexes jaw muscles.
      FT_JAW_CLENCH,
      --  Raises the jawbone.
      FT_JAW_MANDIBLE_RAISE,
      --  Upper right lip part tucks in the mouth.
      FT_LIP_SUCK_UPPER_RIGHT,
      --  Upper left lip part tucks in the mouth.
      FT_LIP_SUCK_UPPER_LEFT,
      --  Lower right lip part tucks in the mouth.
      FT_LIP_SUCK_LOWER_RIGHT,
      --  Lower left lip part tucks in the mouth.
      FT_LIP_SUCK_LOWER_LEFT,
      --  Right lip corner folds into the mouth.
      FT_LIP_SUCK_CORNER_RIGHT,
      --  Left lip corner folds into the mouth.
      FT_LIP_SUCK_CORNER_LEFT,
      --  Upper right lip part pushes into a funnel.
      FT_LIP_FUNNEL_UPPER_RIGHT,
      --  Upper left lip part pushes into a funnel.
      FT_LIP_FUNNEL_UPPER_LEFT,
      --  Lower right lip part pushes into a funnel.
      FT_LIP_FUNNEL_LOWER_RIGHT,
      --  Lower left lip part pushes into a funnel.
      FT_LIP_FUNNEL_LOWER_LEFT,
      --  Upper right lip part pushes outwards.
      FT_LIP_PUCKER_UPPER_RIGHT,
      --  Upper left lip part pushes outwards.
      FT_LIP_PUCKER_UPPER_LEFT,
      --  Lower right lip part pushes outwards.
      FT_LIP_PUCKER_LOWER_RIGHT,
      --  Lower left lip part pushes outwards.
      FT_LIP_PUCKER_LOWER_LEFT,
      --  Upper right part of the lip pulls up.
      FT_MOUTH_UPPER_UP_RIGHT,
      --  Upper left part of the lip pulls up.
      FT_MOUTH_UPPER_UP_LEFT,
      --  Lower right part of the lip pulls up.
      FT_MOUTH_LOWER_DOWN_RIGHT,
      --  Lower left part of the lip pulls up.
      FT_MOUTH_LOWER_DOWN_LEFT,
      --  Upper right lip part pushes in the cheek.
      FT_MOUTH_UPPER_DEEPEN_RIGHT,
      --  Upper left lip part pushes in the cheek.
      FT_MOUTH_UPPER_DEEPEN_LEFT,
      --  Moves upper lip right.
      FT_MOUTH_UPPER_RIGHT,
      --  Moves upper lip left.
      FT_MOUTH_UPPER_LEFT,
      --  Moves lower lip right.
      FT_MOUTH_LOWER_RIGHT,
      --  Moves lower lip left.
      FT_MOUTH_LOWER_LEFT,
      --  Right lip corner pulls diagonally up and out.
      FT_MOUTH_CORNER_PULL_RIGHT,
      --  Left lip corner pulls diagonally up and out.
      FT_MOUTH_CORNER_PULL_LEFT,
      --  Right corner lip slants up.
      FT_MOUTH_CORNER_SLANT_RIGHT,
      --  Left corner lip slants up.
      FT_MOUTH_CORNER_SLANT_LEFT,
      --  Right corner lip pulls down.
      FT_MOUTH_FROWN_RIGHT,
      --  Left corner lip pulls down.
      FT_MOUTH_FROWN_LEFT,
      --  Mouth corner lip pulls out and down.
      FT_MOUTH_STRETCH_RIGHT,
      --  Mouth corner lip pulls out and down.
      FT_MOUTH_STRETCH_LEFT,
      --  Right lip corner is pushed backwards.
      FT_MOUTH_DIMPLE_RIGHT,
      --  Left lip corner is pushed backwards.
      FT_MOUTH_DIMPLE_LEFT,
      --  Raises and slightly pushes out the upper mouth.
      FT_MOUTH_RAISER_UPPER,
      --  Raises and slightly pushes out the lower mouth.
      FT_MOUTH_RAISER_LOWER,
      --  Right side lips press and flatten together vertically.
      FT_MOUTH_PRESS_RIGHT,
      --  Left side lips press and flatten together vertically.
      FT_MOUTH_PRESS_LEFT,
      --  Right side lips squeeze together horizontally.
      FT_MOUTH_TIGHTENER_RIGHT,
      --  Left side lips squeeze together horizontally.
      FT_MOUTH_TIGHTENER_LEFT,
      --  Tongue visibly sticks out of the mouth.
      FT_TONGUE_OUT,
      --  Tongue points upwards.
      FT_TONGUE_UP,
      --  Tongue points downwards.
      FT_TONGUE_DOWN,
      --  Tongue points right.
      FT_TONGUE_RIGHT,
      --  Tongue points left.
      FT_TONGUE_LEFT,
      --  Sides of the tongue funnel, creating a roll.
      FT_TONGUE_ROLL,
      --  Tongue arches up then down inside the mouth.
      FT_TONGUE_BLEND_DOWN,
      --  Tongue arches down then up inside the mouth.
      FT_TONGUE_CURL_UP,
      --  Tongue squishes together and thickens.
      FT_TONGUE_SQUISH,
      --  Tongue flattens and thins out.
      FT_TONGUE_FLAT,
      --  Tongue tip rotates clockwise, with the rest following gradually.
      FT_TONGUE_TWIST_RIGHT,
      --  Tongue tip rotates counter-clockwise, with the rest following gradually.
      FT_TONGUE_TWIST_LEFT,
      --  Inner mouth throat closes.
      FT_SOFT_PALATE_CLOSE,
      --  The Adam's apple visibly swallows.
      FT_THROAT_SWALLOW,
      --  Right side neck visibly flexes.
      FT_NECK_FLEX_RIGHT,
      --  Left side neck visibly flexes.
      FT_NECK_FLEX_LEFT,
      --  Closes both eye lids.
      FT_EYE_CLOSED,
      --  Widens both eye lids.
      FT_EYE_WIDE,
      --  Squints both eye lids.
      FT_EYE_SQUINT,
      --  Dilates both pupils.
      FT_EYE_DILATION,
      --  Constricts both pupils.
      FT_EYE_CONSTRICT,
      --  Pulls the right eyebrow down and in.
      FT_BROW_DOWN_RIGHT,
      --  Pulls the left eyebrow down and in.
      FT_BROW_DOWN_LEFT,
      --  Pulls both eyebrows down and in.
      FT_BROW_DOWN,
      --  Right brow appears worried.
      FT_BROW_UP_RIGHT,
      --  Left brow appears worried.
      FT_BROW_UP_LEFT,
      --  Both brows appear worried.
      FT_BROW_UP,
      --  Entire face sneers.
      FT_NOSE_SNEER,
      --  Both nose canals dilate.
      FT_NASAL_DILATION,
      --  Both nose canals constrict.
      FT_NASAL_CONSTRICT,
      --  Puffs both cheeks.
      FT_CHEEK_PUFF,
      --  Sucks in both cheeks.
      FT_CHEEK_SUCK,
      --  Raises both cheeks.
      FT_CHEEK_SQUINT,
      --  Tucks in the upper lips.
      FT_LIP_SUCK_UPPER,
      --  Tucks in the lower lips.
      FT_LIP_SUCK_LOWER,
      --  Tucks in both lips.
      FT_LIP_SUCK,
      --  Funnels in the upper lips.
      FT_LIP_FUNNEL_UPPER,
      --  Funnels in the lower lips.
      FT_LIP_FUNNEL_LOWER,
      --  Funnels in both lips.
      FT_LIP_FUNNEL,
      --  Upper lip part pushes outwards.
      FT_LIP_PUCKER_UPPER,
      --  Lower lip part pushes outwards.
      FT_LIP_PUCKER_LOWER,
      --  Lips push outwards.
      FT_LIP_PUCKER,
      --  Raises the upper lips.
      FT_MOUTH_UPPER_UP,
      --  Lowers the lower lips.
      FT_MOUTH_LOWER_DOWN,
      --  Mouth opens, revealing teeth.
      FT_MOUTH_OPEN,
      --  Moves mouth right.
      FT_MOUTH_RIGHT,
      --  Moves mouth left.
      FT_MOUTH_LEFT,
      --  Right side of the mouth smiles.
      FT_MOUTH_SMILE_RIGHT,
      --  Left side of the mouth smiles.
      FT_MOUTH_SMILE_LEFT,
      --  Mouth expresses a smile.
      FT_MOUTH_SMILE,
      --  Right side of the mouth expresses sadness.
      FT_MOUTH_SAD_RIGHT,
      --  Left side of the mouth expresses sadness.
      FT_MOUTH_SAD_LEFT,
      --  Mouth expresses sadness.
      FT_MOUTH_SAD,
      --  Mouth stretches.
      FT_MOUTH_STRETCH,
      --  Lip corners dimple.
      FT_MOUTH_DIMPLE,
      --  Mouth tightens.
      FT_MOUTH_TIGHTENER,
      --  Mouth presses together.
      FT_MOUTH_PRESS,
      --  Represents the size of the BlendShapeEntry enum.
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

   --  Returns the requested face blend shape weight.
   function Get_Blend_Shape
     (Self        : Godot.XRFaceTracker.XRFaceTracker;
      Blend_Shape : Godot.XRFaceTracker.BlendShapeEntry) return Float;

   --  Sets a face blend shape weight.
   procedure Set_Blend_Shape
     (Self        : Godot.XRFaceTracker.XRFaceTracker;
      Blend_Shape : Godot.XRFaceTracker.BlendShapeEntry;
      Weight      : Float);

   --  The array of face blend shape weights with indices corresponding to the BlendShapeEntry enum.
   function Get_Blend_Shapes (Self : Godot.XRFaceTracker.XRFaceTracker) return Godot.PackedFloat32Array;

   --  The array of face blend shape weights with indices corresponding to the BlendShapeEntry enum.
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
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "XRFaceTracker", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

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
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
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
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.XRFaceTracker;
