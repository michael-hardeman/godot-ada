--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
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

      package Shared is new Godot.Classes (Extended, Name, "XRBodyTracker", Runs_In_Editor, Notification);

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

end Godot.XRBodyTracker;
