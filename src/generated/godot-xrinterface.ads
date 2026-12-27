--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.XRInterface is

   --  Base class for an XR interface implementation.
   --
   --  This class needs to be implemented to make an AR or VR platform available to Godot and these should be
   --  implemented as C++ modules or GDExtension modules. Part of the interface is exposed to GDScript so you can
   --  detect, enable and configure an AR or VR platform.
   --  Interfaces should be written in such a way that simply enabling them will give us a working setup. You can
   --  query the available interfaces through XRServer.
   type XRInterface is new Godot.RefCounted.RefCounted with null record;

   type Capabilities is
      --  No XR capabilities.
     (XR_NONE,
      --  This interface can work with normal rendering output (non-HMD based AR).
      XR_MONO,
      --  This interface supports stereoscopic rendering.
      XR_STEREO,
      --  This interface supports quad rendering (not yet supported by Godot).
      XR_QUAD,
      --  This interface supports VR.
      XR_VR,
      --  This interface supports AR (video background and real world tracking).
      XR_AR,
      --  This interface outputs to an external device. If the main viewport is used, the on screen output is
      --  an unmodified buffer of either the left or right eye (stretched if the viewport size is not changed
      --  to the same aspect ratio of Get_Render_Target_Size). Using a separate viewport node frees up the
      --  main viewport for other purposes.
      XR_EXTERNAL);
   for Capabilities use
     (XR_NONE => 0,
      XR_MONO => 1,
      XR_STEREO => 2,
      XR_QUAD => 4,
      XR_VR => 8,
      XR_AR => 16,
      XR_EXTERNAL => 32);
   for Capabilities'Size use 64;

   type TrackingStatus is
      --  Tracking is behaving as expected.
     (XR_NORMAL_TRACKING,
      --  Tracking is hindered by excessive motion (the player is moving faster than tracking can keep up).
      XR_EXCESSIVE_MOTION,
      --  Tracking is hindered by insufficient features, it's too dark (for camera-based tracking), player is
      --  blocked, etc.
      XR_INSUFFICIENT_FEATURES,
      --  We don't know the status of the tracking or this interface does not provide feedback.
      XR_UNKNOWN_TRACKING,
      --  Tracking is not functional (camera not plugged in or obscured, lighthouses turned off, etc.).
      XR_NOT_TRACKING);
   for TrackingStatus use
     (XR_NORMAL_TRACKING => 0,
      XR_EXCESSIVE_MOTION => 1,
      XR_INSUFFICIENT_FEATURES => 2,
      XR_UNKNOWN_TRACKING => 3,
      XR_NOT_TRACKING => 4);
   for TrackingStatus'Size use 64;

   type PlayAreaMode is
      --  Play area mode not set or not available.
     (XR_PLAY_AREA_UNKNOWN,
      --  Play area only supports orientation tracking, no positional tracking, area will center around
      --  player.
      XR_PLAY_AREA_3DOF,
      --  Player is in seated position, limited positional tracking, fixed guardian around player.
      XR_PLAY_AREA_SITTING,
      --  Player is free to move around, full positional tracking.
      XR_PLAY_AREA_ROOMSCALE,
      --  Same as XR_PLAY_AREA_ROOMSCALE but origin point is fixed to the center of the physical space. In
      --  this mode, system-level recentering may be disabled, requiring the use of XRServer.Center_On_Hmd.
      XR_PLAY_AREA_STAGE,
      --  Custom play area set by a GDExtension.
      XR_PLAY_AREA_CUSTOM);
   for PlayAreaMode use
     (XR_PLAY_AREA_UNKNOWN => 0,
      XR_PLAY_AREA_3DOF => 1,
      XR_PLAY_AREA_SITTING => 2,
      XR_PLAY_AREA_ROOMSCALE => 3,
      XR_PLAY_AREA_STAGE => 4,
      XR_PLAY_AREA_CUSTOM => 2147483647);
   for PlayAreaMode'Size use 64;

   type EnvironmentBlendMode is
      --  Opaque blend mode. This is typically used for VR devices.
     (XR_ENV_BLEND_MODE_OPAQUE,
      --  Additive blend mode. This is typically used for AR devices or VR devices with passthrough.
      XR_ENV_BLEND_MODE_ADDITIVE,
      --  Alpha blend mode. This is typically used for AR or VR devices with passthrough capabilities. The
      --  alpha channel controls how much of the passthrough is visible. Alpha of 0.0 means the passthrough is
      --  visible and this pixel works in ADDITIVE mode. Alpha of 1.0 means that the passthrough is not
      --  visible and this pixel works in OPAQUE mode.
      XR_ENV_BLEND_MODE_ALPHA_BLEND);
   for EnvironmentBlendMode use
     (XR_ENV_BLEND_MODE_OPAQUE => 0,
      XR_ENV_BLEND_MODE_ADDITIVE => 1,
      XR_ENV_BLEND_MODE_ALPHA_BLEND => 2);
   for EnvironmentBlendMode'Size use 64;

   type VRSTextureFormat is
      --  The texture format is the same as returned by XRVRS.Make_Vrs_Texture.
     (XR_VRS_TEXTURE_FORMAT_UNIFIED,
      --  The texture format is the same as expected by the Vulkan VK_KHR_fragment_shading_rate extension.
      XR_VRS_TEXTURE_FORMAT_FRAGMENT_SHADING_RATE,
      --  The texture format is the same as expected by the Vulkan VK_EXT_fragment_density_map extension.
      XR_VRS_TEXTURE_FORMAT_FRAGMENT_DENSITY_MAP,
      --  The texture contains a Metal rasterizationRateMap, used for foveated rendering on Apple platforms.
      --  It's not a real texture, but instead an opaque wrapper for an MTLRasterizationRateMap object.
      XR_VRS_TEXTURE_FORMAT_RASTERIZATION_RATE_MAP);
   for VRSTextureFormat use
     (XR_VRS_TEXTURE_FORMAT_UNIFIED => 0,
      XR_VRS_TEXTURE_FORMAT_FRAGMENT_SHADING_RATE => 1,
      XR_VRS_TEXTURE_FORMAT_FRAGMENT_DENSITY_MAP => 2,
      XR_VRS_TEXTURE_FORMAT_RASTERIZATION_RATE_MAP => 3);
   for VRSTextureFormat'Size use 64;

   --  Returns the name of this interface ("OpenXR", "OpenVR", "OpenHMD", "ARKit", etc.).
   function Get_Name (Self : Godot.XRInterface.XRInterface) return Godot.StringName;

   --  Returns a combination of Capabilities flags providing information about the capabilities of this
   --  interface.
   function Get_Capabilities (Self : Godot.XRInterface.XRInterface) return Interfaces.Unsigned_32;

   --  true if this is the primary interface.
   function Is_Primary (Self : Godot.XRInterface.XRInterface) return Boolean;

   --  true if this is the primary interface.
   procedure Set_Primary (Self : Godot.XRInterface.XRInterface; Primary : Boolean);

   --  Returns true if this interface has been initialized.
   function Is_Initialized (Self : Godot.XRInterface.XRInterface) return Boolean;

   --  Call this to initialize this interface. The first interface that is initialized is identified as the
   --  primary interface and it will be used for rendering output.
   --  After initializing the interface you want to use you then need to enable the AR/VR mode of a viewport and
   --  rendering should commence.
   --  Note: You must enable the XR mode on the main viewport for any device that uses the main output of Godot,
   --  such as for mobile VR.
   --  If you do this for a platform that handles its own output (such as OpenVR) Godot will show just one eye
   --  without distortion on screen. Alternatively, you can add a separate viewport node to your scene and enable
   --  AR/VR on that viewport. It will be used to output to the HMD, leaving you free to do anything you like in
   --  the main window, such as using a separate camera as a spectator camera or rendering something completely
   --  different.
   --  While currently not used, you can activate additional interfaces. You may wish to do this if you want to
   --  track controllers from other platforms. However, at this point in time only one interface can render to an
   --  HMD.
   function Initialize (Self : Godot.XRInterface.XRInterface) return Boolean;

   --  Turns the interface off.
   procedure Uninitialize (Self : Godot.XRInterface.XRInterface);

   --  Returns a Dictionary with extra system info. Interfaces are expected to return XRRuntimeName and
   --  XRRuntimeVersion providing info about the used XR runtime. Additional entries may be provided specific to
   --  an interface.
   --  Note:This information may only be available after Initialize was successfully called.
   function Get_System_Info (Self : Godot.XRInterface.XRInterface) return Godot.Dictionary;

   --  If supported, returns the status of our tracking. This will allow you to provide feedback to the user
   --  whether there are issues with positional tracking.
   function Get_Tracking_Status (Self : Godot.XRInterface.XRInterface) return Godot.XRInterface.TrackingStatus;

   --  Returns the resolution at which we should render our intermediate results before things like lens
   --  distortion are applied by the VR platform.
   function Get_Render_Target_Size (Self : Godot.XRInterface.XRInterface) return Godot.Vector2;

   --  Returns the number of views that need to be rendered for this device. 1 for Monoscopic, 2 for
   --  Stereoscopic.
   function Get_View_Count (Self : Godot.XRInterface.XRInterface) return Interfaces.Unsigned_32;

   --  Triggers a haptic pulse on a device associated with this interface.
   --  Action_Name is the name of the action for this pulse.
   --  Tracker_Name is optional and can be used to direct the pulse to a specific device provided that device is
   --  bound to this haptic.
   --  Frequency is the frequency of the pulse, set to 0.0 to have the system use a default frequency.
   --  Amplitude is the amplitude of the pulse between 0.0 and 1.0.
   --  Duration_Sec is the duration of the pulse in seconds.
   --  Delay_Sec is a delay in seconds before the pulse is given.
   procedure Trigger_Haptic_Pulse
     (Self         : Godot.XRInterface.XRInterface;
      Action_Name  : Godot.GString;
      Tracker_Name : Godot.StringName;
      Frequency    : Long_Float;
      Amplitude    : Long_Float;
      Duration_Sec : Long_Float;
      Delay_Sec    : Long_Float);

   --  Call this to find out if a given play area mode is supported by this interface.
   function Supports_Play_Area_Mode
     (Self : Godot.XRInterface.XRInterface;
      Mode : Godot.XRInterface.PlayAreaMode) return Boolean;

   --  The play area mode for this interface.
   function Get_Play_Area_Mode (Self : Godot.XRInterface.XRInterface) return Godot.XRInterface.PlayAreaMode;

   --  Sets the active play area mode, will return false if the mode can't be used with this interface.
   --  Note: Changing this after the interface has already been initialized can be jarring for the player, so
   --  it's recommended to recenter on the HMD with XRServer.Center_On_Hmd (if switching to
   --  XRInterface.XR_PLAY_AREA_STAGE) or make the switch during a scene change.
   function Set_Play_Area_Mode
     (Self : Godot.XRInterface.XRInterface;
      Mode : Godot.XRInterface.PlayAreaMode) return Boolean;

   --  Returns an array of vectors that represent the physical play area mapped to the virtual space around the
   --  XROrigin3D point. The points form a convex polygon that can be used to react to or visualize the play
   --  area. This returns an empty array if this feature is not supported or if the information is not yet
   --  available.
   function Get_Play_Area (Self : Godot.XRInterface.XRInterface) return Godot.PackedVector3Array;

   --  On an AR interface, true if anchor detection is enabled.
   function Get_Anchor_Detection_Is_Enabled (Self : Godot.XRInterface.XRInterface) return Boolean;

   --  On an AR interface, true if anchor detection is enabled.
   procedure Set_Anchor_Detection_Is_Enabled (Self : Godot.XRInterface.XRInterface; Enable : Boolean);

   --  If this is an AR interface that requires displaying a camera feed as the background, this method returns
   --  the feed ID in the CameraServer for this interface.
   function Get_Camera_Feed_Id (Self : Godot.XRInterface.XRInterface) return Integer;

   --  Returns true if this interface supports passthrough.
   function Is_Passthrough_Supported (Self : Godot.XRInterface.XRInterface) return Boolean;

   --  Returns true if passthrough is enabled.
   function Is_Passthrough_Enabled (Self : Godot.XRInterface.XRInterface) return Boolean;

   --  Starts passthrough, will return false if passthrough couldn't be started.
   --  Note: The viewport used for XR must have a transparent background, otherwise passthrough may not properly
   --  render.
   function Start_Passthrough (Self : Godot.XRInterface.XRInterface) return Boolean;

   --  Stops passthrough.
   procedure Stop_Passthrough (Self : Godot.XRInterface.XRInterface);

   --  Gets an array of projection matrices for each view for tracker Tracker_Name. Tracker_Name must refer to an
   --  XRPositionalTracker used as a camera. Returns an empty array if this interface is not responsible for this
   --  tracker.
   --  Godot types: the result is Array[Projection].
   function Get_Camera_Projections
     (Self         : Godot.XRInterface.XRInterface;
      Tracker_Name : Godot.StringName;
      Aspect       : Long_Float;
      Near         : Long_Float;
      Far          : Long_Float) return Godot.GArray;

   --  Gets an array of offset transforms for each view for tracker Tracker_Name. Tracker_Name must refer to an
   --  XRPositionalTracker used as a camera. Returns an empty array if this interface is not responsible for this
   --  tracker.
   --  Godot types: the result is Array[Transform3D].
   function Get_Camera_Offsets
     (Self         : Godot.XRInterface.XRInterface;
      Tracker_Name : Godot.StringName) return Godot.GArray;

   --  Returns the transform for a view/eye.
   --  View is the view/eye index.
   --  Cam_Transform is the transform that maps device coordinates to scene coordinates, typically the
   --  Node3D.global_transform of the current XROrigin3D.
   function Get_Transform_For_View
     (Self          : Godot.XRInterface.XRInterface;
      View          : Interfaces.Unsigned_32;
      Cam_Transform : Godot.Transform3D) return Godot.Transform3D;

   --  Returns the projection matrix for a view/eye.
   function Get_Projection_For_View
     (Self   : Godot.XRInterface.XRInterface;
      View   : Interfaces.Unsigned_32;
      Aspect : Long_Float;
      Near   : Long_Float;
      Far    : Long_Float) return Godot.Projection;

   --  Returns the an array of supported environment blend modes, see XRInterface.EnvironmentBlendMode.
   function Get_Supported_Environment_Blend_Modes (Self : Godot.XRInterface.XRInterface) return Godot.GArray;

   --  Sets the active environment blend mode.
   --  Mode is the environment blend mode starting with the next frame.
   --  Note: Not all runtimes support all environment blend modes, so it is important to check this at startup.
   --  For example:
   --
   --    func _ready():
   --        var xr_interface = XRServer.find_interface("OpenXR")
   --        if xr_interface and xr_interface.is_initialized():
   --            var vp = get_viewport()
   --            vp.use_xr = true
   --            var acceptable_modes = [XRInterface.XR_ENV_BLEND_MODE_OPAQUE, XRInterface.XR_ENV_BLEND_MODE_ADDITIVE]
   --            var modes = xr_interface.get_supported_environment_blend_modes()
   --            for mode in acceptable_modes:
   --                if mode in modes:
   --                    xr_interface.set_environment_blend_mode(mode)
   --                    break
   function Set_Environment_Blend_Mode
     (Self : Godot.XRInterface.XRInterface;
      Mode : Godot.XRInterface.EnvironmentBlendMode) return Boolean;

   --  Specify how XR should blend in the environment. This is specific to certain AR and passthrough devices
   --  where camera images are blended in by the XR compositor.
   function Get_Environment_Blend_Mode
     (Self : Godot.XRInterface.XRInterface) return Godot.XRInterface.EnvironmentBlendMode;

   --  Make Extended, an Ada type derived from XRInterface, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRInterface.XRInterface with private;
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
        (Extended, Name, "XRInterface", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.XRInterface;
