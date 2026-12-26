--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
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

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.XRFaceTracker;
