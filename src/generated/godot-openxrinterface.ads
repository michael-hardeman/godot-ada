--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Signals;
with Godot.XRInterface;
with Interfaces;

package Godot.OpenXRInterface is

   type OpenXRInterface is new Godot.XRInterface.XRInterface with null record;

   type SessionState is
     (SESSION_STATE_UNKNOWN,
      SESSION_STATE_IDLE,
      SESSION_STATE_READY,
      SESSION_STATE_SYNCHRONIZED,
      SESSION_STATE_VISIBLE,
      SESSION_STATE_FOCUSED,
      SESSION_STATE_STOPPING,
      SESSION_STATE_LOSS_PENDING,
      SESSION_STATE_EXITING);
   for SessionState use
     (SESSION_STATE_UNKNOWN => 0,
      SESSION_STATE_IDLE => 1,
      SESSION_STATE_READY => 2,
      SESSION_STATE_SYNCHRONIZED => 3,
      SESSION_STATE_VISIBLE => 4,
      SESSION_STATE_FOCUSED => 5,
      SESSION_STATE_STOPPING => 6,
      SESSION_STATE_LOSS_PENDING => 7,
      SESSION_STATE_EXITING => 8);
   for SessionState'Size use 64;

   type ViewConfiguration is
     (VIEW_CONFIGURATION_MONO,
      VIEW_CONFIGURATION_STEREO,
      VIEW_CONFIGURATION_STEREO_WITH_INSET,
      VIEW_CONFIGURATION_UNSET,
      VIEW_CONFIGURATION_UNKNOWN);
   for ViewConfiguration use
     (VIEW_CONFIGURATION_MONO => 0,
      VIEW_CONFIGURATION_STEREO => 1,
      VIEW_CONFIGURATION_STEREO_WITH_INSET => 2,
      VIEW_CONFIGURATION_UNSET => 254,
      VIEW_CONFIGURATION_UNKNOWN => 255);
   for ViewConfiguration'Size use 64;

   type Hand is
     (HAND_LEFT,
      HAND_RIGHT,
      HAND_MAX);
   for Hand use
     (HAND_LEFT => 0,
      HAND_RIGHT => 1,
      HAND_MAX => 2);
   for Hand'Size use 64;

   type HandMotionRange is
     (HAND_MOTION_RANGE_UNOBSTRUCTED,
      HAND_MOTION_RANGE_CONFORM_TO_CONTROLLER,
      HAND_MOTION_RANGE_MAX);
   for HandMotionRange use
     (HAND_MOTION_RANGE_UNOBSTRUCTED => 0,
      HAND_MOTION_RANGE_CONFORM_TO_CONTROLLER => 1,
      HAND_MOTION_RANGE_MAX => 2);
   for HandMotionRange'Size use 64;

   type HandTrackedSource is
     (HAND_TRACKED_SOURCE_UNKNOWN,
      HAND_TRACKED_SOURCE_UNOBSTRUCTED,
      HAND_TRACKED_SOURCE_CONTROLLER,
      HAND_TRACKED_SOURCE_MAX);
   for HandTrackedSource use
     (HAND_TRACKED_SOURCE_UNKNOWN => 0,
      HAND_TRACKED_SOURCE_UNOBSTRUCTED => 1,
      HAND_TRACKED_SOURCE_CONTROLLER => 2,
      HAND_TRACKED_SOURCE_MAX => 3);
   for HandTrackedSource'Size use 64;

   type HandJoints is
     (HAND_JOINT_PALM,
      HAND_JOINT_WRIST,
      HAND_JOINT_THUMB_METACARPAL,
      HAND_JOINT_THUMB_PROXIMAL,
      HAND_JOINT_THUMB_DISTAL,
      HAND_JOINT_THUMB_TIP,
      HAND_JOINT_INDEX_METACARPAL,
      HAND_JOINT_INDEX_PROXIMAL,
      HAND_JOINT_INDEX_INTERMEDIATE,
      HAND_JOINT_INDEX_DISTAL,
      HAND_JOINT_INDEX_TIP,
      HAND_JOINT_MIDDLE_METACARPAL,
      HAND_JOINT_MIDDLE_PROXIMAL,
      HAND_JOINT_MIDDLE_INTERMEDIATE,
      HAND_JOINT_MIDDLE_DISTAL,
      HAND_JOINT_MIDDLE_TIP,
      HAND_JOINT_RING_METACARPAL,
      HAND_JOINT_RING_PROXIMAL,
      HAND_JOINT_RING_INTERMEDIATE,
      HAND_JOINT_RING_DISTAL,
      HAND_JOINT_RING_TIP,
      HAND_JOINT_LITTLE_METACARPAL,
      HAND_JOINT_LITTLE_PROXIMAL,
      HAND_JOINT_LITTLE_INTERMEDIATE,
      HAND_JOINT_LITTLE_DISTAL,
      HAND_JOINT_LITTLE_TIP,
      HAND_JOINT_MAX);
   for HandJoints use
     (HAND_JOINT_PALM => 0,
      HAND_JOINT_WRIST => 1,
      HAND_JOINT_THUMB_METACARPAL => 2,
      HAND_JOINT_THUMB_PROXIMAL => 3,
      HAND_JOINT_THUMB_DISTAL => 4,
      HAND_JOINT_THUMB_TIP => 5,
      HAND_JOINT_INDEX_METACARPAL => 6,
      HAND_JOINT_INDEX_PROXIMAL => 7,
      HAND_JOINT_INDEX_INTERMEDIATE => 8,
      HAND_JOINT_INDEX_DISTAL => 9,
      HAND_JOINT_INDEX_TIP => 10,
      HAND_JOINT_MIDDLE_METACARPAL => 11,
      HAND_JOINT_MIDDLE_PROXIMAL => 12,
      HAND_JOINT_MIDDLE_INTERMEDIATE => 13,
      HAND_JOINT_MIDDLE_DISTAL => 14,
      HAND_JOINT_MIDDLE_TIP => 15,
      HAND_JOINT_RING_METACARPAL => 16,
      HAND_JOINT_RING_PROXIMAL => 17,
      HAND_JOINT_RING_INTERMEDIATE => 18,
      HAND_JOINT_RING_DISTAL => 19,
      HAND_JOINT_RING_TIP => 20,
      HAND_JOINT_LITTLE_METACARPAL => 21,
      HAND_JOINT_LITTLE_PROXIMAL => 22,
      HAND_JOINT_LITTLE_INTERMEDIATE => 23,
      HAND_JOINT_LITTLE_DISTAL => 24,
      HAND_JOINT_LITTLE_TIP => 25,
      HAND_JOINT_MAX => 26);
   for HandJoints'Size use 64;

   type PerfSettingsLevel is
     (PERF_SETTINGS_LEVEL_POWER_SAVINGS,
      PERF_SETTINGS_LEVEL_SUSTAINED_LOW,
      PERF_SETTINGS_LEVEL_SUSTAINED_HIGH,
      PERF_SETTINGS_LEVEL_BOOST);
   for PerfSettingsLevel use
     (PERF_SETTINGS_LEVEL_POWER_SAVINGS => 0,
      PERF_SETTINGS_LEVEL_SUSTAINED_LOW => 1,
      PERF_SETTINGS_LEVEL_SUSTAINED_HIGH => 2,
      PERF_SETTINGS_LEVEL_BOOST => 3);
   for PerfSettingsLevel'Size use 64;

   type PerfSettingsSubDomain is
     (PERF_SETTINGS_SUB_DOMAIN_COMPOSITING,
      PERF_SETTINGS_SUB_DOMAIN_RENDERING,
      PERF_SETTINGS_SUB_DOMAIN_THERMAL);
   for PerfSettingsSubDomain use
     (PERF_SETTINGS_SUB_DOMAIN_COMPOSITING => 0,
      PERF_SETTINGS_SUB_DOMAIN_RENDERING => 1,
      PERF_SETTINGS_SUB_DOMAIN_THERMAL => 2);
   for PerfSettingsSubDomain'Size use 64;

   type PerfSettingsNotificationLevel is
     (PERF_SETTINGS_NOTIF_LEVEL_NORMAL,
      PERF_SETTINGS_NOTIF_LEVEL_WARNING,
      PERF_SETTINGS_NOTIF_LEVEL_IMPAIRED);
   for PerfSettingsNotificationLevel use
     (PERF_SETTINGS_NOTIF_LEVEL_NORMAL => 0,
      PERF_SETTINGS_NOTIF_LEVEL_WARNING => 1,
      PERF_SETTINGS_NOTIF_LEVEL_IMPAIRED => 2);
   for PerfSettingsNotificationLevel'Size use 64;

   type HandJointFlags is new Interfaces.Unsigned_64;
   HAND_JOINT_NONE                   : constant HandJointFlags := 0;
   HAND_JOINT_ORIENTATION_VALID      : constant HandJointFlags := 1;
   HAND_JOINT_ORIENTATION_TRACKED    : constant HandJointFlags := 2;
   HAND_JOINT_POSITION_VALID         : constant HandJointFlags := 4;
   HAND_JOINT_POSITION_TRACKED       : constant HandJointFlags := 8;
   HAND_JOINT_LINEAR_VELOCITY_VALID  : constant HandJointFlags := 16;
   HAND_JOINT_ANGULAR_VELOCITY_VALID : constant HandJointFlags := 32;

   --  A new OpenXRInterface, like OpenXRInterface.new () in GDScript.
   function Create return OpenXRInterface'Class;

   function Get_Session_State
     (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.OpenXRInterface.SessionState;

   function Is_User_Presence_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   function Is_User_Present (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   function Get_Active_View_Configuration
     (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.OpenXRInterface.ViewConfiguration;

   function Get_Display_Refresh_Rate (Self : Godot.OpenXRInterface.OpenXRInterface) return Float;

   procedure Set_Display_Refresh_Rate (Self : Godot.OpenXRInterface.OpenXRInterface; Refresh_Rate : Float);

   function Get_Recommended_Target_Size (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.Vector2;

   function Get_Render_Target_Size_Multiplier (Self : Godot.OpenXRInterface.OpenXRInterface) return Long_Float;

   procedure Set_Render_Target_Size_Multiplier
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Multiplier : Long_Float);

   function Is_Foveation_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   function Get_Foveation_Level (Self : Godot.OpenXRInterface.OpenXRInterface) return Integer;

   procedure Set_Foveation_Level (Self : Godot.OpenXRInterface.OpenXRInterface; Foveation_Level : Integer);

   function Get_Foveation_Dynamic (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   procedure Set_Foveation_Dynamic (Self : Godot.OpenXRInterface.OpenXRInterface; Foveation_Dynamic : Boolean);

   function Get_Foveation_With_Subsampled_Images (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   procedure Set_Foveation_With_Subsampled_Images (Self : Godot.OpenXRInterface.OpenXRInterface; Enabled : Boolean);

   function Is_Action_Set_Active (Self : Godot.OpenXRInterface.OpenXRInterface; Name : Godot.GString) return Boolean;

   procedure Set_Action_Set_Active
     (Self   : Godot.OpenXRInterface.OpenXRInterface;
      Name   : Godot.GString;
      Active : Boolean);

   function Get_Action_Sets (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.GArray;

   function Get_Available_Display_Refresh_Rates (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.GArray;

   procedure Set_Motion_Range
     (Self         : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value   : Godot.OpenXRInterface.Hand;
      Motion_Range : Godot.OpenXRInterface.HandMotionRange);

   function Get_Motion_Range
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand) return Godot.OpenXRInterface.HandMotionRange;

   function Get_Hand_Tracking_Source
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand) return Godot.OpenXRInterface.HandTrackedSource;

   function Get_Hand_Joint_Flags
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.OpenXRInterface.HandJointFlags;

   function Get_Hand_Joint_Rotation
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.Quaternion;

   function Get_Hand_Joint_Position
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.Vector3;

   function Get_Hand_Joint_Radius
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Float;

   function Get_Hand_Joint_Linear_Velocity
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.Vector3;

   function Get_Hand_Joint_Angular_Velocity
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.Vector3;

   function Is_Hand_Tracking_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   function Is_Hand_Interaction_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   function Is_Eye_Gaze_Interaction_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   function Get_Vrs_Min_Radius (Self : Godot.OpenXRInterface.OpenXRInterface) return Float;

   procedure Set_Vrs_Min_Radius (Self : Godot.OpenXRInterface.OpenXRInterface; Radius : Float);

   function Get_Vrs_Strength (Self : Godot.OpenXRInterface.OpenXRInterface) return Float;

   procedure Set_Vrs_Strength (Self : Godot.OpenXRInterface.OpenXRInterface; Strength : Float);

   procedure Set_Cpu_Level
     (Self  : Godot.OpenXRInterface.OpenXRInterface;
      Level : Godot.OpenXRInterface.PerfSettingsLevel);

   procedure Set_Gpu_Level
     (Self  : Godot.OpenXRInterface.OpenXRInterface;
      Level : Godot.OpenXRInterface.PerfSettingsLevel);

   --  Make Extended, an Ada type derived from OpenXRInterface, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRInterface.OpenXRInterface with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "OpenXRInterface", Runs_In_Editor, Notification);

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

end Godot.OpenXRInterface;
