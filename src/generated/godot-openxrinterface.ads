--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.XRInterface;
with Interfaces;

package Godot.OpenXRInterface is

   --  Our OpenXR interface.
   --
   --  The OpenXR interface allows Godot to interact with OpenXR runtimes and make it possible to create XR
   --  experiences and games.
   --  Due to the needs of OpenXR this interface works slightly different than other plugin based XR interfaces.
   --  It needs to be initialized when Godot starts. You need to enable OpenXR, settings for this can be found in
   --  your games project settings under the XR heading. You do need to mark a viewport for use with XR in order
   --  for Godot to know which render result should be output to the headset.
   type OpenXRInterface is new Godot.XRInterface.XRInterface with null record;

   type SessionState is
      --  The state of the session is unknown, we haven't tried setting up OpenXR yet.
     (SESSION_STATE_UNKNOWN,
      --  The initial state after the OpenXR session is created or after the session is destroyed.
      SESSION_STATE_IDLE,
      --  OpenXR is ready to begin our session. session_begun is emitted when we change to this state.
      SESSION_STATE_READY,
      --  The application has synched its frame loop with the runtime but we're not rendering anything.
      --  session_synchronized is emitted when we change to this state.
      SESSION_STATE_SYNCHRONIZED,
      --  The application has synched its frame loop with the runtime and we're rendering output to the user,
      --  however we receive no user input. session_visible is emitted when we change to this state.
      --  Note: This is the current state just before we get the focused state, whenever the user opens a
      --  system menu, switches to another application, or takes off their headset.
      SESSION_STATE_VISIBLE,
      --  The application has synched its frame loop with the runtime, we're rendering output to the user and
      --  we're receiving XR input. session_focussed is emitted when we change to this state.
      --  Note: This is the state OpenXR will be in when the user can fully interact with your game.
      SESSION_STATE_FOCUSED,
      --  Our session is being stopped. session_stopping is emitted when we change to this state.
      SESSION_STATE_STOPPING,
      --  The session is about to be lost. session_loss_pending is emitted when we change to this state.
      SESSION_STATE_LOSS_PENDING,
      --  The OpenXR instance is about to be destroyed and we're exiting. instance_exiting is emitted when we
      --  change to this state.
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
      --  Our XR output configuration is monoscopic.
     (VIEW_CONFIGURATION_MONO,
      --  Our XR output configuration is stereoscopic.
      VIEW_CONFIGURATION_STEREO,
      --  Our XR output configuration is stereoscopic with an additional foveated inset render.
      VIEW_CONFIGURATION_STEREO_WITH_INSET,
      --  Our XR output configuration has not yet been determined.
      VIEW_CONFIGURATION_UNSET,
      --  Our XR output configuration is unknown.
      VIEW_CONFIGURATION_UNKNOWN);
   for ViewConfiguration use
     (VIEW_CONFIGURATION_MONO => 0,
      VIEW_CONFIGURATION_STEREO => 1,
      VIEW_CONFIGURATION_STEREO_WITH_INSET => 2,
      VIEW_CONFIGURATION_UNSET => 254,
      VIEW_CONFIGURATION_UNKNOWN => 255);
   for ViewConfiguration'Size use 64;

   type Hand is
      --  Left hand.
     (HAND_LEFT,
      --  Right hand.
      HAND_RIGHT,
      --  Maximum value for the hand enum.
      HAND_MAX);
   for Hand use
     (HAND_LEFT => 0,
      HAND_RIGHT => 1,
      HAND_MAX => 2);
   for Hand'Size use 64;

   type HandMotionRange is
      --  Full hand range, if user closes their hands, we make a full fist.
     (HAND_MOTION_RANGE_UNOBSTRUCTED,
      --  Conform to controller, if user closes their hands, the tracked data conforms to the shape of the
      --  controller.
      HAND_MOTION_RANGE_CONFORM_TO_CONTROLLER,
      --  Maximum value for the motion range enum.
      HAND_MOTION_RANGE_MAX);
   for HandMotionRange use
     (HAND_MOTION_RANGE_UNOBSTRUCTED => 0,
      HAND_MOTION_RANGE_CONFORM_TO_CONTROLLER => 1,
      HAND_MOTION_RANGE_MAX => 2);
   for HandMotionRange'Size use 64;

   type HandTrackedSource is
      --  The source of hand tracking data is unknown (the extension is likely unsupported).
     (HAND_TRACKED_SOURCE_UNKNOWN,
      --  The source of hand tracking is unobstructed, this means that an accurate method of hand tracking is
      --  used, e.g. optical hand tracking, data gloves, etc.
      HAND_TRACKED_SOURCE_UNOBSTRUCTED,
      --  The source of hand tracking is a controller, bone positions are inferred from controller inputs.
      HAND_TRACKED_SOURCE_CONTROLLER,
      --  Represents the size of the HandTrackedSource enum.
      HAND_TRACKED_SOURCE_MAX);
   for HandTrackedSource use
     (HAND_TRACKED_SOURCE_UNKNOWN => 0,
      HAND_TRACKED_SOURCE_UNOBSTRUCTED => 1,
      HAND_TRACKED_SOURCE_CONTROLLER => 2,
      HAND_TRACKED_SOURCE_MAX => 3);
   for HandTrackedSource'Size use 64;

   type HandJoints is
      --  Palm joint.
     (HAND_JOINT_PALM,
      --  Wrist joint.
      HAND_JOINT_WRIST,
      --  Thumb metacarpal joint.
      HAND_JOINT_THUMB_METACARPAL,
      --  Thumb proximal joint.
      HAND_JOINT_THUMB_PROXIMAL,
      --  Thumb distal joint.
      HAND_JOINT_THUMB_DISTAL,
      --  Thumb tip joint.
      HAND_JOINT_THUMB_TIP,
      --  Index finger metacarpal joint.
      HAND_JOINT_INDEX_METACARPAL,
      --  Index finger phalanx proximal joint.
      HAND_JOINT_INDEX_PROXIMAL,
      --  Index finger phalanx intermediate joint.
      HAND_JOINT_INDEX_INTERMEDIATE,
      --  Index finger phalanx distal joint.
      HAND_JOINT_INDEX_DISTAL,
      --  Index finger tip joint.
      HAND_JOINT_INDEX_TIP,
      --  Middle finger metacarpal joint.
      HAND_JOINT_MIDDLE_METACARPAL,
      --  Middle finger phalanx proximal joint.
      HAND_JOINT_MIDDLE_PROXIMAL,
      --  Middle finger phalanx intermediate joint.
      HAND_JOINT_MIDDLE_INTERMEDIATE,
      --  Middle finger phalanx distal joint.
      HAND_JOINT_MIDDLE_DISTAL,
      --  Middle finger tip joint.
      HAND_JOINT_MIDDLE_TIP,
      --  Ring finger metacarpal joint.
      HAND_JOINT_RING_METACARPAL,
      --  Ring finger phalanx proximal joint.
      HAND_JOINT_RING_PROXIMAL,
      --  Ring finger phalanx intermediate joint.
      HAND_JOINT_RING_INTERMEDIATE,
      --  Ring finger phalanx distal joint.
      HAND_JOINT_RING_DISTAL,
      --  Ring finger tip joint.
      HAND_JOINT_RING_TIP,
      --  Pinky finger metacarpal joint.
      HAND_JOINT_LITTLE_METACARPAL,
      --  Pinky finger phalanx proximal joint.
      HAND_JOINT_LITTLE_PROXIMAL,
      --  Pinky finger phalanx intermediate joint.
      HAND_JOINT_LITTLE_INTERMEDIATE,
      --  Pinky finger phalanx distal joint.
      HAND_JOINT_LITTLE_DISTAL,
      --  Pinky finger tip joint.
      HAND_JOINT_LITTLE_TIP,
      --  Represents the size of the HandJoints enum.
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
      --  The application has entered a non-XR section (head-locked / static screen), during which power
      --  savings are to be prioritized.
     (PERF_SETTINGS_LEVEL_POWER_SAVINGS,
      --  The application has entered a low and stable complexity section, during which reducing power is more
      --  important than occasional late rendering frames.
      PERF_SETTINGS_LEVEL_SUSTAINED_LOW,
      --  The application has entered a high or dynamic complexity section, during which the XR Runtime
      --  strives for consistent XR compositing and frame rendering within a thermally sustainable range.
      PERF_SETTINGS_LEVEL_SUSTAINED_HIGH,
      --  The application has entered a section with very high complexity, during which the XR Runtime is
      --  allowed to step up beyond the thermally sustainable range.
      PERF_SETTINGS_LEVEL_BOOST);
   for PerfSettingsLevel use
     (PERF_SETTINGS_LEVEL_POWER_SAVINGS => 0,
      PERF_SETTINGS_LEVEL_SUSTAINED_LOW => 1,
      PERF_SETTINGS_LEVEL_SUSTAINED_HIGH => 2,
      PERF_SETTINGS_LEVEL_BOOST => 3);
   for PerfSettingsLevel'Size use 64;

   type PerfSettingsSubDomain is
      --  The compositing performance within the runtime has reached a new level.
     (PERF_SETTINGS_SUB_DOMAIN_COMPOSITING,
      --  The application rendering performance has reached a new level.
      PERF_SETTINGS_SUB_DOMAIN_RENDERING,
      --  The temperature of the device has reached a new level.
      PERF_SETTINGS_SUB_DOMAIN_THERMAL);
   for PerfSettingsSubDomain use
     (PERF_SETTINGS_SUB_DOMAIN_COMPOSITING => 0,
      PERF_SETTINGS_SUB_DOMAIN_RENDERING => 1,
      PERF_SETTINGS_SUB_DOMAIN_THERMAL => 2);
   for PerfSettingsSubDomain'Size use 64;

   type PerfSettingsNotificationLevel is
      --  The sub-domain has reached a level where no further actions other than currently applied are
      --  necessary.
     (PERF_SETTINGS_NOTIF_LEVEL_NORMAL,
      --  The sub-domain has reached an early warning level where the application should start proactive
      --  mitigation actions.
      PERF_SETTINGS_NOTIF_LEVEL_WARNING,
      --  The sub-domain has reached a critical level where the application should start drastic mitigation
      --  actions.
      PERF_SETTINGS_NOTIF_LEVEL_IMPAIRED);
   for PerfSettingsNotificationLevel use
     (PERF_SETTINGS_NOTIF_LEVEL_NORMAL => 0,
      PERF_SETTINGS_NOTIF_LEVEL_WARNING => 1,
      PERF_SETTINGS_NOTIF_LEVEL_IMPAIRED => 2);
   for PerfSettingsNotificationLevel'Size use 64;

   type HandJointFlags is new Interfaces.Unsigned_64;
   --  No flags are set.
   HAND_JOINT_NONE                   : constant HandJointFlags := 0;
   --  If set, the orientation data is valid, otherwise, the orientation data is unreliable and should not be
   --  used.
   HAND_JOINT_ORIENTATION_VALID      : constant HandJointFlags := 1;
   --  If set, the orientation data comes from tracking data, otherwise, the orientation data contains predicted
   --  data.
   HAND_JOINT_ORIENTATION_TRACKED    : constant HandJointFlags := 2;
   --  If set, the positional data is valid, otherwise, the positional data is unreliable and should not be used.
   HAND_JOINT_POSITION_VALID         : constant HandJointFlags := 4;
   --  If set, the positional data comes from tracking data, otherwise, the positional data contains predicted
   --  data.
   HAND_JOINT_POSITION_TRACKED       : constant HandJointFlags := 8;
   --  If set, our linear velocity data is valid, otherwise, the linear velocity data is unreliable and should
   --  not be used.
   HAND_JOINT_LINEAR_VELOCITY_VALID  : constant HandJointFlags := 16;
   --  If set, our angular velocity data is valid, otherwise, the angular velocity data is unreliable and should
   --  not be used.
   HAND_JOINT_ANGULAR_VELOCITY_VALID : constant HandJointFlags := 32;

   --  A new OpenXRInterface, like OpenXRInterface.new () in GDScript.
   function Create return OpenXRInterface'Class;

   --  Returns the current state of our OpenXR session.
   function Get_Session_State
     (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.OpenXRInterface.SessionState;

   --  Returns true if OpenXR's user presence extension is supported and enabled.
   --  Note: This only returns a valid value after OpenXR has been initialized.
   function Is_User_Presence_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   --  Returns true if system has detected the presence of a user in the XR experience.
   function Is_User_Present (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   --  Gets the active view configuration.
   --  Note: This will only return a valid value after OpenXR is initialized.
   function Get_Active_View_Configuration
     (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.OpenXRInterface.ViewConfiguration;

   --  The display refresh rate for the current HMD. Only functional if this feature is supported by the OpenXR
   --  runtime and after the interface has been initialized.
   function Get_Display_Refresh_Rate (Self : Godot.OpenXRInterface.OpenXRInterface) return Float;

   --  The display refresh rate for the current HMD. Only functional if this feature is supported by the OpenXR
   --  runtime and after the interface has been initialized.
   procedure Set_Display_Refresh_Rate (Self : Godot.OpenXRInterface.OpenXRInterface; Refresh_Rate : Float);

   --  Returns the recommended render target size from the OpenXR runtime.
   --  This may not match the current render target size returned by XRInterface.Get_Render_Target_Size.
   function Get_Recommended_Target_Size (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.Vector2;

   --  The render size multiplier for the current HMD. Must be set before the interface has been initialized.
   function Get_Render_Target_Size_Multiplier (Self : Godot.OpenXRInterface.OpenXRInterface) return Long_Float;

   --  The render size multiplier for the current HMD. Must be set before the interface has been initialized.
   procedure Set_Render_Target_Size_Multiplier
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Multiplier : Long_Float);

   --  Returns true if OpenXR's foveation extension is supported. The interface must be initialized before this
   --  returns a valid value.
   --  Note: When using the Vulkan rendering driver, Viewport.vrs_mode must be set to Viewport.VRS_XR to support
   --  foveation.
   function Is_Foveation_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   --  The foveation level, from 0 (off) to 3 (high). The interface must be initialized before this is
   --  accessible.
   function Get_Foveation_Level (Self : Godot.OpenXRInterface.OpenXRInterface) return Integer;

   --  The foveation level, from 0 (off) to 3 (high). The interface must be initialized before this is
   --  accessible.
   procedure Set_Foveation_Level (Self : Godot.OpenXRInterface.OpenXRInterface; Foveation_Level : Integer);

   --  If true, enables dynamic foveation adjustment. The interface must be initialized before this is
   --  accessible. If enabled, foveation will automatically be adjusted between low and foveation_level.
   function Get_Foveation_Dynamic (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   --  If true, enables dynamic foveation adjustment. The interface must be initialized before this is
   --  accessible. If enabled, foveation will automatically be adjusted between low and foveation_level.
   procedure Set_Foveation_Dynamic (Self : Godot.OpenXRInterface.OpenXRInterface; Foveation_Dynamic : Boolean);

   --  If true, enables subsampled images with foveation, which can provide a performance boost on Vulkan.
   function Get_Foveation_With_Subsampled_Images (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   --  If true, enables subsampled images with foveation, which can provide a performance boost on Vulkan.
   procedure Set_Foveation_With_Subsampled_Images (Self : Godot.OpenXRInterface.OpenXRInterface; Enabled : Boolean);

   --  Returns true if the given action set is active.
   function Is_Action_Set_Active (Self : Godot.OpenXRInterface.OpenXRInterface; Name : Godot.GString) return Boolean;

   --  Sets the given action set as active or inactive.
   procedure Set_Action_Set_Active
     (Self   : Godot.OpenXRInterface.OpenXRInterface;
      Name   : Godot.GString;
      Active : Boolean);

   --  Returns a list of action sets registered with Godot (loaded from the action map at runtime).
   function Get_Action_Sets (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.GArray;

   --  Returns a list of display refresh rates supported by the current HMD. Only returned if this feature is
   --  supported by the OpenXR runtime and after the interface has been initialized.
   function Get_Available_Display_Refresh_Rates (Self : Godot.OpenXRInterface.OpenXRInterface) return Godot.GArray;

   --  If handtracking is enabled and motion range is supported, sets the currently configured motion range for
   --  Hand to Motion_Range.
   procedure Set_Motion_Range
     (Self         : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value   : Godot.OpenXRInterface.Hand;
      Motion_Range : Godot.OpenXRInterface.HandMotionRange);

   --  If handtracking is enabled and motion range is supported, gets the currently configured motion range for
   --  Hand.
   function Get_Motion_Range
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand) return Godot.OpenXRInterface.HandMotionRange;

   --  If handtracking is enabled and hand tracking source is supported, gets the source of the hand tracking
   --  data for Hand.
   function Get_Hand_Tracking_Source
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand) return Godot.OpenXRInterface.HandTrackedSource;

   --  If handtracking is enabled, returns flags that inform us of the validity of the tracking data.
   function Get_Hand_Joint_Flags
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.OpenXRInterface.HandJointFlags;

   --  If handtracking is enabled, returns the rotation of a joint (Joint) of a hand (Hand) as provided by
   --  OpenXR.
   function Get_Hand_Joint_Rotation
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.Quaternion;

   --  If handtracking is enabled, returns the position of a joint (Joint) of a hand (Hand) as provided by
   --  OpenXR. This is relative to XROrigin3D without worldscale applied!
   function Get_Hand_Joint_Position
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.Vector3;

   --  If handtracking is enabled, returns the radius of a joint (Joint) of a hand (Hand) as provided by OpenXR.
   --  This is without worldscale applied!
   function Get_Hand_Joint_Radius
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Float;

   --  If handtracking is enabled, returns the linear velocity of a joint (Joint) of a hand (Hand) as provided by
   --  OpenXR. This is relative to XROrigin3D without worldscale applied!
   function Get_Hand_Joint_Linear_Velocity
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.Vector3;

   --  If handtracking is enabled, returns the angular velocity of a joint (Joint) of a hand (Hand) as provided
   --  by OpenXR. This is relative to XROrigin3D!
   function Get_Hand_Joint_Angular_Velocity
     (Self       : Godot.OpenXRInterface.OpenXRInterface;
      Hand_Value : Godot.OpenXRInterface.Hand;
      Joint      : Godot.OpenXRInterface.HandJoints) return Godot.Vector3;

   --  Returns true if OpenXR's hand tracking is supported and enabled.
   --  Note: This only returns a valid value after OpenXR has been initialized.
   function Is_Hand_Tracking_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   --  Returns true if OpenXR's hand interaction profile is supported and enabled.
   --  Note: This only returns a valid value after OpenXR has been initialized.
   function Is_Hand_Interaction_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   --  Returns the capabilities of the eye gaze interaction extension.
   --  Note: This only returns a valid value after OpenXR has been initialized.
   function Is_Eye_Gaze_Interaction_Supported (Self : Godot.OpenXRInterface.OpenXRInterface) return Boolean;

   --  The minimum radius around the focal point where full quality is guaranteed if VRS is used as a percentage
   --  of screen size.
   --  Note: Mobile and Forward+ renderers only. Requires Viewport.vrs_mode to be set to Viewport.VRS_XR.
   function Get_Vrs_Min_Radius (Self : Godot.OpenXRInterface.OpenXRInterface) return Float;

   --  The minimum radius around the focal point where full quality is guaranteed if VRS is used as a percentage
   --  of screen size.
   --  Note: Mobile and Forward+ renderers only. Requires Viewport.vrs_mode to be set to Viewport.VRS_XR.
   procedure Set_Vrs_Min_Radius (Self : Godot.OpenXRInterface.OpenXRInterface; Radius : Float);

   --  The strength used to calculate the VRS density map. The greater this value, the more noticeable VRS is.
   --  This improves performance at the cost of quality.
   --  Note: Mobile and Forward+ renderers only. Requires Viewport.vrs_mode to be set to Viewport.VRS_XR.
   function Get_Vrs_Strength (Self : Godot.OpenXRInterface.OpenXRInterface) return Float;

   --  The strength used to calculate the VRS density map. The greater this value, the more noticeable VRS is.
   --  This improves performance at the cost of quality.
   --  Note: Mobile and Forward+ renderers only. Requires Viewport.vrs_mode to be set to Viewport.VRS_XR.
   procedure Set_Vrs_Strength (Self : Godot.OpenXRInterface.OpenXRInterface; Strength : Float);

   --  Sets the CPU performance level of the OpenXR device.
   procedure Set_Cpu_Level
     (Self  : Godot.OpenXRInterface.OpenXRInterface;
      Level : Godot.OpenXRInterface.PerfSettingsLevel);

   --  Sets the GPU performance level of the OpenXR device.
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
        (Extended, Name, "OpenXRInterface", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.OpenXRInterface;
