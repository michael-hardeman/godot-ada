--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Signals;
with Godot.XRPositionalTracker;
with Interfaces;

package Godot.XRBodyTracker is

   type XRBodyTracker is new Godot.XRPositionalTracker.XRPositionalTracker with null record;

   type BodyFlags is new Interfaces.Unsigned_64;
   BODY_FLAG_UPPER_BODY_SUPPORTED : constant BodyFlags := 1;
   BODY_FLAG_LOWER_BODY_SUPPORTED : constant BodyFlags := 2;
   BODY_FLAG_HANDS_SUPPORTED      : constant BodyFlags := 4;

   type Joint is
     (JOINT_ROOT,
      JOINT_HIPS,
      JOINT_SPINE,
      JOINT_CHEST,
      JOINT_UPPER_CHEST,
      JOINT_NECK,
      JOINT_HEAD,
      JOINT_HEAD_TIP,
      JOINT_LEFT_SHOULDER,
      JOINT_LEFT_UPPER_ARM,
      JOINT_LEFT_LOWER_ARM,
      JOINT_RIGHT_SHOULDER,
      JOINT_RIGHT_UPPER_ARM,
      JOINT_RIGHT_LOWER_ARM,
      JOINT_LEFT_UPPER_LEG,
      JOINT_LEFT_LOWER_LEG,
      JOINT_LEFT_FOOT,
      JOINT_LEFT_TOES,
      JOINT_RIGHT_UPPER_LEG,
      JOINT_RIGHT_LOWER_LEG,
      JOINT_RIGHT_FOOT,
      JOINT_RIGHT_TOES,
      JOINT_LEFT_HAND,
      JOINT_LEFT_PALM,
      JOINT_LEFT_WRIST,
      JOINT_LEFT_THUMB_METACARPAL,
      JOINT_LEFT_THUMB_PHALANX_PROXIMAL,
      JOINT_LEFT_THUMB_PHALANX_DISTAL,
      JOINT_LEFT_THUMB_TIP,
      JOINT_LEFT_INDEX_FINGER_METACARPAL,
      JOINT_LEFT_INDEX_FINGER_PHALANX_PROXIMAL,
      JOINT_LEFT_INDEX_FINGER_PHALANX_INTERMEDIATE,
      JOINT_LEFT_INDEX_FINGER_PHALANX_DISTAL,
      JOINT_LEFT_INDEX_FINGER_TIP,
      JOINT_LEFT_MIDDLE_FINGER_METACARPAL,
      JOINT_LEFT_MIDDLE_FINGER_PHALANX_PROXIMAL,
      JOINT_LEFT_MIDDLE_FINGER_PHALANX_INTERMEDIATE,
      JOINT_LEFT_MIDDLE_FINGER_PHALANX_DISTAL,
      JOINT_LEFT_MIDDLE_FINGER_TIP,
      JOINT_LEFT_RING_FINGER_METACARPAL,
      JOINT_LEFT_RING_FINGER_PHALANX_PROXIMAL,
      JOINT_LEFT_RING_FINGER_PHALANX_INTERMEDIATE,
      JOINT_LEFT_RING_FINGER_PHALANX_DISTAL,
      JOINT_LEFT_RING_FINGER_TIP,
      JOINT_LEFT_PINKY_FINGER_METACARPAL,
      JOINT_LEFT_PINKY_FINGER_PHALANX_PROXIMAL,
      JOINT_LEFT_PINKY_FINGER_PHALANX_INTERMEDIATE,
      JOINT_LEFT_PINKY_FINGER_PHALANX_DISTAL,
      JOINT_LEFT_PINKY_FINGER_TIP,
      JOINT_RIGHT_HAND,
      JOINT_RIGHT_PALM,
      JOINT_RIGHT_WRIST,
      JOINT_RIGHT_THUMB_METACARPAL,
      JOINT_RIGHT_THUMB_PHALANX_PROXIMAL,
      JOINT_RIGHT_THUMB_PHALANX_DISTAL,
      JOINT_RIGHT_THUMB_TIP,
      JOINT_RIGHT_INDEX_FINGER_METACARPAL,
      JOINT_RIGHT_INDEX_FINGER_PHALANX_PROXIMAL,
      JOINT_RIGHT_INDEX_FINGER_PHALANX_INTERMEDIATE,
      JOINT_RIGHT_INDEX_FINGER_PHALANX_DISTAL,
      JOINT_RIGHT_INDEX_FINGER_TIP,
      JOINT_RIGHT_MIDDLE_FINGER_METACARPAL,
      JOINT_RIGHT_MIDDLE_FINGER_PHALANX_PROXIMAL,
      JOINT_RIGHT_MIDDLE_FINGER_PHALANX_INTERMEDIATE,
      JOINT_RIGHT_MIDDLE_FINGER_PHALANX_DISTAL,
      JOINT_RIGHT_MIDDLE_FINGER_TIP,
      JOINT_RIGHT_RING_FINGER_METACARPAL,
      JOINT_RIGHT_RING_FINGER_PHALANX_PROXIMAL,
      JOINT_RIGHT_RING_FINGER_PHALANX_INTERMEDIATE,
      JOINT_RIGHT_RING_FINGER_PHALANX_DISTAL,
      JOINT_RIGHT_RING_FINGER_TIP,
      JOINT_RIGHT_PINKY_FINGER_METACARPAL,
      JOINT_RIGHT_PINKY_FINGER_PHALANX_PROXIMAL,
      JOINT_RIGHT_PINKY_FINGER_PHALANX_INTERMEDIATE,
      JOINT_RIGHT_PINKY_FINGER_PHALANX_DISTAL,
      JOINT_RIGHT_PINKY_FINGER_TIP,
      JOINT_LOWER_CHEST,
      JOINT_LEFT_SCAPULA,
      JOINT_LEFT_WRIST_TWIST,
      JOINT_RIGHT_SCAPULA,
      JOINT_RIGHT_WRIST_TWIST,
      JOINT_LEFT_FOOT_TWIST,
      JOINT_LEFT_HEEL,
      JOINT_LEFT_MIDDLE_FOOT,
      JOINT_RIGHT_FOOT_TWIST,
      JOINT_RIGHT_HEEL,
      JOINT_RIGHT_MIDDLE_FOOT,
      JOINT_MAX);
   for Joint use
     (JOINT_ROOT => 0,
      JOINT_HIPS => 1,
      JOINT_SPINE => 2,
      JOINT_CHEST => 3,
      JOINT_UPPER_CHEST => 4,
      JOINT_NECK => 5,
      JOINT_HEAD => 6,
      JOINT_HEAD_TIP => 7,
      JOINT_LEFT_SHOULDER => 8,
      JOINT_LEFT_UPPER_ARM => 9,
      JOINT_LEFT_LOWER_ARM => 10,
      JOINT_RIGHT_SHOULDER => 11,
      JOINT_RIGHT_UPPER_ARM => 12,
      JOINT_RIGHT_LOWER_ARM => 13,
      JOINT_LEFT_UPPER_LEG => 14,
      JOINT_LEFT_LOWER_LEG => 15,
      JOINT_LEFT_FOOT => 16,
      JOINT_LEFT_TOES => 17,
      JOINT_RIGHT_UPPER_LEG => 18,
      JOINT_RIGHT_LOWER_LEG => 19,
      JOINT_RIGHT_FOOT => 20,
      JOINT_RIGHT_TOES => 21,
      JOINT_LEFT_HAND => 22,
      JOINT_LEFT_PALM => 23,
      JOINT_LEFT_WRIST => 24,
      JOINT_LEFT_THUMB_METACARPAL => 25,
      JOINT_LEFT_THUMB_PHALANX_PROXIMAL => 26,
      JOINT_LEFT_THUMB_PHALANX_DISTAL => 27,
      JOINT_LEFT_THUMB_TIP => 28,
      JOINT_LEFT_INDEX_FINGER_METACARPAL => 29,
      JOINT_LEFT_INDEX_FINGER_PHALANX_PROXIMAL => 30,
      JOINT_LEFT_INDEX_FINGER_PHALANX_INTERMEDIATE => 31,
      JOINT_LEFT_INDEX_FINGER_PHALANX_DISTAL => 32,
      JOINT_LEFT_INDEX_FINGER_TIP => 33,
      JOINT_LEFT_MIDDLE_FINGER_METACARPAL => 34,
      JOINT_LEFT_MIDDLE_FINGER_PHALANX_PROXIMAL => 35,
      JOINT_LEFT_MIDDLE_FINGER_PHALANX_INTERMEDIATE => 36,
      JOINT_LEFT_MIDDLE_FINGER_PHALANX_DISTAL => 37,
      JOINT_LEFT_MIDDLE_FINGER_TIP => 38,
      JOINT_LEFT_RING_FINGER_METACARPAL => 39,
      JOINT_LEFT_RING_FINGER_PHALANX_PROXIMAL => 40,
      JOINT_LEFT_RING_FINGER_PHALANX_INTERMEDIATE => 41,
      JOINT_LEFT_RING_FINGER_PHALANX_DISTAL => 42,
      JOINT_LEFT_RING_FINGER_TIP => 43,
      JOINT_LEFT_PINKY_FINGER_METACARPAL => 44,
      JOINT_LEFT_PINKY_FINGER_PHALANX_PROXIMAL => 45,
      JOINT_LEFT_PINKY_FINGER_PHALANX_INTERMEDIATE => 46,
      JOINT_LEFT_PINKY_FINGER_PHALANX_DISTAL => 47,
      JOINT_LEFT_PINKY_FINGER_TIP => 48,
      JOINT_RIGHT_HAND => 49,
      JOINT_RIGHT_PALM => 50,
      JOINT_RIGHT_WRIST => 51,
      JOINT_RIGHT_THUMB_METACARPAL => 52,
      JOINT_RIGHT_THUMB_PHALANX_PROXIMAL => 53,
      JOINT_RIGHT_THUMB_PHALANX_DISTAL => 54,
      JOINT_RIGHT_THUMB_TIP => 55,
      JOINT_RIGHT_INDEX_FINGER_METACARPAL => 56,
      JOINT_RIGHT_INDEX_FINGER_PHALANX_PROXIMAL => 57,
      JOINT_RIGHT_INDEX_FINGER_PHALANX_INTERMEDIATE => 58,
      JOINT_RIGHT_INDEX_FINGER_PHALANX_DISTAL => 59,
      JOINT_RIGHT_INDEX_FINGER_TIP => 60,
      JOINT_RIGHT_MIDDLE_FINGER_METACARPAL => 61,
      JOINT_RIGHT_MIDDLE_FINGER_PHALANX_PROXIMAL => 62,
      JOINT_RIGHT_MIDDLE_FINGER_PHALANX_INTERMEDIATE => 63,
      JOINT_RIGHT_MIDDLE_FINGER_PHALANX_DISTAL => 64,
      JOINT_RIGHT_MIDDLE_FINGER_TIP => 65,
      JOINT_RIGHT_RING_FINGER_METACARPAL => 66,
      JOINT_RIGHT_RING_FINGER_PHALANX_PROXIMAL => 67,
      JOINT_RIGHT_RING_FINGER_PHALANX_INTERMEDIATE => 68,
      JOINT_RIGHT_RING_FINGER_PHALANX_DISTAL => 69,
      JOINT_RIGHT_RING_FINGER_TIP => 70,
      JOINT_RIGHT_PINKY_FINGER_METACARPAL => 71,
      JOINT_RIGHT_PINKY_FINGER_PHALANX_PROXIMAL => 72,
      JOINT_RIGHT_PINKY_FINGER_PHALANX_INTERMEDIATE => 73,
      JOINT_RIGHT_PINKY_FINGER_PHALANX_DISTAL => 74,
      JOINT_RIGHT_PINKY_FINGER_TIP => 75,
      JOINT_LOWER_CHEST => 76,
      JOINT_LEFT_SCAPULA => 77,
      JOINT_LEFT_WRIST_TWIST => 78,
      JOINT_RIGHT_SCAPULA => 79,
      JOINT_RIGHT_WRIST_TWIST => 80,
      JOINT_LEFT_FOOT_TWIST => 81,
      JOINT_LEFT_HEEL => 82,
      JOINT_LEFT_MIDDLE_FOOT => 83,
      JOINT_RIGHT_FOOT_TWIST => 84,
      JOINT_RIGHT_HEEL => 85,
      JOINT_RIGHT_MIDDLE_FOOT => 86,
      JOINT_MAX => 87);
   for Joint'Size use 64;

   type JointFlags is new Interfaces.Unsigned_64;
   JOINT_FLAG_ORIENTATION_VALID   : constant JointFlags := 1;
   JOINT_FLAG_ORIENTATION_TRACKED : constant JointFlags := 2;
   JOINT_FLAG_POSITION_VALID      : constant JointFlags := 4;
   JOINT_FLAG_POSITION_TRACKED    : constant JointFlags := 8;

   --  A new XRBodyTracker, like XRBodyTracker.new () in GDScript.
   function Create return XRBodyTracker'Class;

   procedure Set_Has_Tracking_Data (Self : Godot.XRBodyTracker.XRBodyTracker; Has_Data : Boolean);

   function Get_Has_Tracking_Data (Self : Godot.XRBodyTracker.XRBodyTracker) return Boolean;

   procedure Set_Body_Flags (Self : Godot.XRBodyTracker.XRBodyTracker; Flags : Godot.XRBodyTracker.BodyFlags);

   function Get_Body_Flags (Self : Godot.XRBodyTracker.XRBodyTracker) return Godot.XRBodyTracker.BodyFlags;

   procedure Set_Joint_Flags
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint;
      Flags       : Godot.XRBodyTracker.JointFlags);

   function Get_Joint_Flags
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint) return Godot.XRBodyTracker.JointFlags;

   procedure Set_Joint_Transform
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint;
      Transform   : Godot.Transform3D);

   function Get_Joint_Transform
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint) return Godot.Transform3D;

   --  Make Extended, an Ada type derived from XRBodyTracker, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRBodyTracker.XRBodyTracker with private;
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

end Godot.XRBodyTracker;
