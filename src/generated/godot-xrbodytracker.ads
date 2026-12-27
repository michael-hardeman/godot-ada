--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.XRPositionalTracker;
with Interfaces;

package Godot.XRBodyTracker is

   --  A tracked body in XR.
   --
   --  A body tracking system will create an instance of this object and add it to the XRServer. This tracking
   --  system will then obtain skeleton data, convert it to the Godot Humanoid skeleton and store this data on
   --  the XRBodyTracker object.
   --  Use XRBodyModifier3D to animate a body mesh using body tracking data.
   type XRBodyTracker is new Godot.XRPositionalTracker.XRPositionalTracker with null record;

   type BodyFlags is new Interfaces.Unsigned_64;
   --  Upper body tracking supported.
   BODY_FLAG_UPPER_BODY_SUPPORTED : constant BodyFlags := 1;
   --  Lower body tracking supported.
   BODY_FLAG_LOWER_BODY_SUPPORTED : constant BodyFlags := 2;
   --  Hand tracking supported.
   BODY_FLAG_HANDS_SUPPORTED      : constant BodyFlags := 4;

   type Joint is
      --  Root joint.
     (JOINT_ROOT,
      --  Hips joint.
      JOINT_HIPS,
      --  Spine joint.
      JOINT_SPINE,
      --  Chest joint.
      JOINT_CHEST,
      --  Upper chest joint.
      JOINT_UPPER_CHEST,
      --  Neck joint.
      JOINT_NECK,
      --  Head joint.
      JOINT_HEAD,
      --  Head tip joint.
      JOINT_HEAD_TIP,
      --  Left shoulder joint.
      JOINT_LEFT_SHOULDER,
      --  Left upper arm joint.
      JOINT_LEFT_UPPER_ARM,
      --  Left lower arm joint.
      JOINT_LEFT_LOWER_ARM,
      --  Right shoulder joint.
      JOINT_RIGHT_SHOULDER,
      --  Right upper arm joint.
      JOINT_RIGHT_UPPER_ARM,
      --  Right lower arm joint.
      JOINT_RIGHT_LOWER_ARM,
      --  Left upper leg joint.
      JOINT_LEFT_UPPER_LEG,
      --  Left lower leg joint.
      JOINT_LEFT_LOWER_LEG,
      --  Left foot joint.
      JOINT_LEFT_FOOT,
      --  Left toes joint.
      JOINT_LEFT_TOES,
      --  Right upper leg joint.
      JOINT_RIGHT_UPPER_LEG,
      --  Right lower leg joint.
      JOINT_RIGHT_LOWER_LEG,
      --  Right foot joint.
      JOINT_RIGHT_FOOT,
      --  Right toes joint.
      JOINT_RIGHT_TOES,
      --  Left hand joint.
      JOINT_LEFT_HAND,
      --  Left palm joint.
      JOINT_LEFT_PALM,
      --  Left wrist joint.
      JOINT_LEFT_WRIST,
      --  Left thumb metacarpal joint.
      JOINT_LEFT_THUMB_METACARPAL,
      --  Left thumb phalanx proximal joint.
      JOINT_LEFT_THUMB_PHALANX_PROXIMAL,
      --  Left thumb phalanx distal joint.
      JOINT_LEFT_THUMB_PHALANX_DISTAL,
      --  Left thumb tip joint.
      JOINT_LEFT_THUMB_TIP,
      --  Left index finger metacarpal joint.
      JOINT_LEFT_INDEX_FINGER_METACARPAL,
      --  Left index finger phalanx proximal joint.
      JOINT_LEFT_INDEX_FINGER_PHALANX_PROXIMAL,
      --  Left index finger phalanx intermediate joint.
      JOINT_LEFT_INDEX_FINGER_PHALANX_INTERMEDIATE,
      --  Left index finger phalanx distal joint.
      JOINT_LEFT_INDEX_FINGER_PHALANX_DISTAL,
      --  Left index finger tip joint.
      JOINT_LEFT_INDEX_FINGER_TIP,
      --  Left middle finger metacarpal joint.
      JOINT_LEFT_MIDDLE_FINGER_METACARPAL,
      --  Left middle finger phalanx proximal joint.
      JOINT_LEFT_MIDDLE_FINGER_PHALANX_PROXIMAL,
      --  Left middle finger phalanx intermediate joint.
      JOINT_LEFT_MIDDLE_FINGER_PHALANX_INTERMEDIATE,
      --  Left middle finger phalanx distal joint.
      JOINT_LEFT_MIDDLE_FINGER_PHALANX_DISTAL,
      --  Left middle finger tip joint.
      JOINT_LEFT_MIDDLE_FINGER_TIP,
      --  Left ring finger metacarpal joint.
      JOINT_LEFT_RING_FINGER_METACARPAL,
      --  Left ring finger phalanx proximal joint.
      JOINT_LEFT_RING_FINGER_PHALANX_PROXIMAL,
      --  Left ring finger phalanx intermediate joint.
      JOINT_LEFT_RING_FINGER_PHALANX_INTERMEDIATE,
      --  Left ring finger phalanx distal joint.
      JOINT_LEFT_RING_FINGER_PHALANX_DISTAL,
      --  Left ring finger tip joint.
      JOINT_LEFT_RING_FINGER_TIP,
      --  Left pinky finger metacarpal joint.
      JOINT_LEFT_PINKY_FINGER_METACARPAL,
      --  Left pinky finger phalanx proximal joint.
      JOINT_LEFT_PINKY_FINGER_PHALANX_PROXIMAL,
      --  Left pinky finger phalanx intermediate joint.
      JOINT_LEFT_PINKY_FINGER_PHALANX_INTERMEDIATE,
      --  Left pinky finger phalanx distal joint.
      JOINT_LEFT_PINKY_FINGER_PHALANX_DISTAL,
      --  Left pinky finger tip joint.
      JOINT_LEFT_PINKY_FINGER_TIP,
      --  Right hand joint.
      JOINT_RIGHT_HAND,
      --  Right palm joint.
      JOINT_RIGHT_PALM,
      --  Right wrist joint.
      JOINT_RIGHT_WRIST,
      --  Right thumb metacarpal joint.
      JOINT_RIGHT_THUMB_METACARPAL,
      --  Right thumb phalanx proximal joint.
      JOINT_RIGHT_THUMB_PHALANX_PROXIMAL,
      --  Right thumb phalanx distal joint.
      JOINT_RIGHT_THUMB_PHALANX_DISTAL,
      --  Right thumb tip joint.
      JOINT_RIGHT_THUMB_TIP,
      --  Right index finger metacarpal joint.
      JOINT_RIGHT_INDEX_FINGER_METACARPAL,
      --  Right index finger phalanx proximal joint.
      JOINT_RIGHT_INDEX_FINGER_PHALANX_PROXIMAL,
      --  Right index finger phalanx intermediate joint.
      JOINT_RIGHT_INDEX_FINGER_PHALANX_INTERMEDIATE,
      --  Right index finger phalanx distal joint.
      JOINT_RIGHT_INDEX_FINGER_PHALANX_DISTAL,
      --  Right index finger tip joint.
      JOINT_RIGHT_INDEX_FINGER_TIP,
      --  Right middle finger metacarpal joint.
      JOINT_RIGHT_MIDDLE_FINGER_METACARPAL,
      --  Right middle finger phalanx proximal joint.
      JOINT_RIGHT_MIDDLE_FINGER_PHALANX_PROXIMAL,
      --  Right middle finger phalanx intermediate joint.
      JOINT_RIGHT_MIDDLE_FINGER_PHALANX_INTERMEDIATE,
      --  Right middle finger phalanx distal joint.
      JOINT_RIGHT_MIDDLE_FINGER_PHALANX_DISTAL,
      --  Right middle finger tip joint.
      JOINT_RIGHT_MIDDLE_FINGER_TIP,
      --  Right ring finger metacarpal joint.
      JOINT_RIGHT_RING_FINGER_METACARPAL,
      --  Right ring finger phalanx proximal joint.
      JOINT_RIGHT_RING_FINGER_PHALANX_PROXIMAL,
      --  Right ring finger phalanx intermediate joint.
      JOINT_RIGHT_RING_FINGER_PHALANX_INTERMEDIATE,
      --  Right ring finger phalanx distal joint.
      JOINT_RIGHT_RING_FINGER_PHALANX_DISTAL,
      --  Right ring finger tip joint.
      JOINT_RIGHT_RING_FINGER_TIP,
      --  Right pinky finger metacarpal joint.
      JOINT_RIGHT_PINKY_FINGER_METACARPAL,
      --  Right pinky finger phalanx proximal joint.
      JOINT_RIGHT_PINKY_FINGER_PHALANX_PROXIMAL,
      --  Right pinky finger phalanx intermediate joint.
      JOINT_RIGHT_PINKY_FINGER_PHALANX_INTERMEDIATE,
      --  Right pinky finger phalanx distal joint.
      JOINT_RIGHT_PINKY_FINGER_PHALANX_DISTAL,
      --  Right pinky finger tip joint.
      JOINT_RIGHT_PINKY_FINGER_TIP,
      --  Lower chest joint.
      JOINT_LOWER_CHEST,
      --  Left scapula joint.
      JOINT_LEFT_SCAPULA,
      --  Left wrist twist joint.
      JOINT_LEFT_WRIST_TWIST,
      --  Right scapula joint.
      JOINT_RIGHT_SCAPULA,
      --  Right wrist twist joint.
      JOINT_RIGHT_WRIST_TWIST,
      --  Left foot twist joint.
      JOINT_LEFT_FOOT_TWIST,
      --  Left heel joint.
      JOINT_LEFT_HEEL,
      --  Left middle foot joint.
      JOINT_LEFT_MIDDLE_FOOT,
      --  Right foot twist joint.
      JOINT_RIGHT_FOOT_TWIST,
      --  Right heel joint.
      JOINT_RIGHT_HEEL,
      --  Right middle foot joint.
      JOINT_RIGHT_MIDDLE_FOOT,
      --  Represents the size of the Joint enum.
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
   --  The joint's orientation data is valid.
   JOINT_FLAG_ORIENTATION_VALID   : constant JointFlags := 1;
   --  The joint's orientation is actively tracked. May not be set if tracking has been temporarily lost.
   JOINT_FLAG_ORIENTATION_TRACKED : constant JointFlags := 2;
   --  The joint's position data is valid.
   JOINT_FLAG_POSITION_VALID      : constant JointFlags := 4;
   --  The joint's position is actively tracked. May not be set if tracking has been temporarily lost.
   JOINT_FLAG_POSITION_TRACKED    : constant JointFlags := 8;

   --  A new XRBodyTracker, like XRBodyTracker.new () in GDScript.
   function Create return XRBodyTracker'Class;

   --  If true, the body tracking data is valid.
   procedure Set_Has_Tracking_Data (Self : Godot.XRBodyTracker.XRBodyTracker; Has_Data : Boolean);

   --  If true, the body tracking data is valid.
   function Get_Has_Tracking_Data (Self : Godot.XRBodyTracker.XRBodyTracker) return Boolean;

   --  The type of body tracking data captured.
   procedure Set_Body_Flags (Self : Godot.XRBodyTracker.XRBodyTracker; Flags : Godot.XRBodyTracker.BodyFlags);

   --  The type of body tracking data captured.
   function Get_Body_Flags (Self : Godot.XRBodyTracker.XRBodyTracker) return Godot.XRBodyTracker.BodyFlags;

   --  Sets flags about the validity of the tracking data for the given body joint.
   procedure Set_Joint_Flags
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint;
      Flags       : Godot.XRBodyTracker.JointFlags);

   --  Returns flags about the validity of the tracking data for the given body joint.
   function Get_Joint_Flags
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint) return Godot.XRBodyTracker.JointFlags;

   --  Sets the transform for the given body joint.
   procedure Set_Joint_Transform
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint;
      Transform   : Godot.Transform3D);

   --  Returns the transform for the given body joint.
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
        (Extended, Name, "XRBodyTracker", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.XRBodyTracker;
