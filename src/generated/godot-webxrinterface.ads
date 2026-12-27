--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.XRInterface;
limited with Godot.XRControllerTracker;

package Godot.WebXRInterface is

   --  XR interface using WebXR.
   --
   --  WebXR is an open standard that allows creating VR and AR applications that run in the web browser.
   --  As such, this interface is only available when running in Web exports.
   --  WebXR supports a wide range of devices, from the very capable (like Valve Index, HTC Vive, Oculus Rift and
   --  Quest) down to the much less capable (like Google Cardboard, Oculus Go, GearVR, or plain smartphones).
   --  Since WebXR is based on JavaScript, it makes extensive use of callbacks, which means that WebXRInterface
   --  is forced to use signals, where other XR interfaces would instead use functions that return a result
   --  immediately. This makes WebXRInterface quite a bit more complicated to initialize than other XR
   --  interfaces.
   --  Here's the minimum code required to start an immersive VR session:
   --
   --    extends Node3D
   --
   --    var webxr_interface
   --    var vr_supported = false
   --
   --    func _ready():
   --        # We assume this node has a button as a child.
   --        # This button is for the user to consent to entering immersive VR mode.
   --        $Button.pressed.connect(self._on_button_pressed)
   --
   --        webxr_interface = XRServer.find_interface("WebXR")
   --        if webxr_interface:
   --            # WebXR uses a lot of asynchronous callbacks, so we connect to various
   --            # signals in order to receive them.
   --            webxr_interface.session_supported.connect(self._webxr_session_supported)
   --            webxr_interface.session_started.connect(self._webxr_session_started)
   --            webxr_interface.session_ended.connect(self._webxr_session_ended)
   --            webxr_interface.session_failed.connect(self._webxr_session_failed)
   --
   --            # This returns immediately - our _webxr_session_supported() method
   --            # (which we connected to the "session_supported" signal above) will
   --            # be called sometime later to let us know if it's supported or not.
   --            webxr_interface.is_session_supported("immersive-vr")
   --
   --    func _webxr_session_supported(session_mode, supported):
   --        if session_mode == 'immersive-vr':
   --            vr_supported = supported
   --
   --    func _on_button_pressed():
   --        if not vr_supported:
   --            OS.alert("Your browser doesn't support VR")
   --            return
   --
   --        # We want an immersive VR session, as opposed to AR ('immersive-ar') or a
   --        # simple 3DoF viewer ('viewer').
   --        webxr_interface.session_mode = 'immersive-vr'
   --        # 'bounded-floor' is room scale, 'local-floor' is a standing or sitting
   --        # experience (it puts you 1.6m above the ground if you have 3DoF headset),
   --        # whereas as 'local' puts you down at the XROrigin.
   --        # This list means it'll first try to request 'bounded-floor', then
   --        # fallback on 'local-floor' and ultimately 'local', if nothing else is
   --        # supported.
   --        webxr_interface.requested_reference_space_types = 'bounded-floor, local-floor, local'
   --        # In order to use 'local-floor' or 'bounded-floor' we must also
   --        # mark the features as required or optional. By including 'hand-tracking'
   --        # as an optional feature, it will be enabled if supported.
   --        webxr_interface.required_features = 'local-floor'
   --        webxr_interface.optional_features = 'bounded-floor, hand-tracking'
   --
   --        # This will return false if we're unable to even request the session,
   --        # however, it can still fail asynchronously later in the process, so we
   --        # only know if it's really succeeded or failed when our
   --        # _webxr_session_started() or _webxr_session_failed() methods are called.
   --        if not webxr_interface.initialize():
   --            OS.alert("Failed to initialize")
   --            return
   --
   --    func _webxr_session_started():
   --        $Button.visible = false
   --        # This tells Godot to start rendering to the headset.
   --        get_viewport().use_xr = true
   --        # This will be the reference space type you ultimately got, out of the
   --        # types that you requested above. This is useful if you want the game to
   --        # work a little differently in 'bounded-floor' versus 'local-floor'.
   --        print("Reference space type: ", webxr_interface.reference_space_type)
   --        # This will be the list of features that were successfully enabled
   --        # (except on browsers that don't support this property).
   --        print("Enabled features: ", webxr_interface.enabled_features)
   --
   --    func _webxr_session_ended():
   --        $Button.visible = true
   --        # If the user exits immersive mode, then we tell Godot to render to the web
   --        # page again.
   --        get_viewport().use_xr = false
   --
   --    func _webxr_session_failed(message):
   --        OS.alert("Failed to initialize: " + message)
   --
   --  There are a couple ways to handle "controller" input:
   --  - Using XRController3D nodes and their XRController3D.button_pressed and XRController3D.button_released
   --  signals. This is how controllers are typically handled in XR apps in Godot, however, this will only work
   --  with advanced VR controllers like the Oculus Touch or Index controllers, for example.
   --  - Using the select, squeeze and related signals. This method will work for both advanced VR controllers,
   --  and non-traditional input sources like a tap on the screen, a spoken voice command or a button press on
   --  the device itself.
   --  You can use both methods to allow your game or app to support a wider or narrower set of devices and input
   --  methods, or to allow more advanced interactions with more advanced devices.
   type WebXRInterface is new Godot.XRInterface.XRInterface with null record;

   type TargetRayMode is
      --  We don't know the target ray mode.
     (TARGET_RAY_MODE_UNKNOWN,
      --  Target ray originates at the viewer's eyes and points in the direction they are looking.
      TARGET_RAY_MODE_GAZE,
      --  Target ray from a handheld pointer, most likely a VR touch controller.
      TARGET_RAY_MODE_TRACKED_POINTER,
      --  Target ray from touch screen, mouse or other tactile input device.
      TARGET_RAY_MODE_SCREEN);
   for TargetRayMode use
     (TARGET_RAY_MODE_UNKNOWN => 0,
      TARGET_RAY_MODE_GAZE => 1,
      TARGET_RAY_MODE_TRACKED_POINTER => 2,
      TARGET_RAY_MODE_SCREEN => 3);
   for TargetRayMode'Size use 64;

   --  Checks if the given Session_Mode is supported by the user's browser.
   --  Possible values come from WebXR's XRSessionMode
   --  (https://developer.mozilla.org/en-US/docs/Web/API/XRSessionMode), including: "immersive-vr",
   --  "immersive-ar", and "inline".
   --  This method returns nothing, instead it emits the session_supported signal with the result.
   procedure Is_Session_Supported (Self : Godot.WebXRInterface.WebXRInterface; Session_Mode : Godot.GString);

   --  The session mode used by XRInterface.Initialize when setting up the WebXR session.
   --  This doesn't have any effect on the interface when already initialized.
   --  Possible values come from WebXR's XRSessionMode
   --  (https://developer.mozilla.org/en-US/docs/Web/API/XRSessionMode), including: "immersive-vr",
   --  "immersive-ar", and "inline".
   procedure Set_Session_Mode (Self : Godot.WebXRInterface.WebXRInterface; Session_Mode : Godot.GString);

   --  The session mode used by XRInterface.Initialize when setting up the WebXR session.
   --  This doesn't have any effect on the interface when already initialized.
   --  Possible values come from WebXR's XRSessionMode
   --  (https://developer.mozilla.org/en-US/docs/Web/API/XRSessionMode), including: "immersive-vr",
   --  "immersive-ar", and "inline".
   function Get_Session_Mode (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   --  A comma-separated list of required features used by XRInterface.Initialize when setting up the WebXR
   --  session.
   --  If a user's browser or device doesn't support one of the given features, initialization will fail and
   --  session_failed will be emitted.
   --  This doesn't have any effect on the interface when already initialized.
   --  See the MDN documentation on WebXR's session features
   --  (https://developer.mozilla.org/en-US/docs/Web/API/XRSystem/requestSession#session_features) for a list of
   --  possible values.
   procedure Set_Required_Features (Self : Godot.WebXRInterface.WebXRInterface; Required_Features : Godot.GString);

   --  A comma-separated list of required features used by XRInterface.Initialize when setting up the WebXR
   --  session.
   --  If a user's browser or device doesn't support one of the given features, initialization will fail and
   --  session_failed will be emitted.
   --  This doesn't have any effect on the interface when already initialized.
   --  See the MDN documentation on WebXR's session features
   --  (https://developer.mozilla.org/en-US/docs/Web/API/XRSystem/requestSession#session_features) for a list of
   --  possible values.
   function Get_Required_Features (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   --  A comma-separated list of optional features used by XRInterface.Initialize when setting up the WebXR
   --  session.
   --  If a user's browser or device doesn't support one of the given features, initialization will continue, but
   --  you won't be able to use the requested feature.
   --  This doesn't have any effect on the interface when already initialized.
   --  See the MDN documentation on WebXR's session features
   --  (https://developer.mozilla.org/en-US/docs/Web/API/XRSystem/requestSession#session_features) for a list of
   --  possible values.
   procedure Set_Optional_Features (Self : Godot.WebXRInterface.WebXRInterface; Optional_Features : Godot.GString);

   --  A comma-separated list of optional features used by XRInterface.Initialize when setting up the WebXR
   --  session.
   --  If a user's browser or device doesn't support one of the given features, initialization will continue, but
   --  you won't be able to use the requested feature.
   --  This doesn't have any effect on the interface when already initialized.
   --  See the MDN documentation on WebXR's session features
   --  (https://developer.mozilla.org/en-US/docs/Web/API/XRSystem/requestSession#session_features) for a list of
   --  possible values.
   function Get_Optional_Features (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   --  The reference space type (from the list of requested types set in the requested_reference_space_types
   --  property), that was ultimately used by XRInterface.Initialize when setting up the WebXR session.
   --  Possible values come from WebXR's XRReferenceSpaceType
   --  (https://developer.mozilla.org/en-US/docs/Web/API/XRReferenceSpaceType). If you want to use a particular
   --  reference space type, it must be listed in either required_features or optional_features.
   function Get_Reference_Space_Type (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   --  A comma-separated list of features that were successfully enabled by XRInterface.Initialize when setting
   --  up the WebXR session.
   --  This may include features requested by setting required_features and optional_features, and will only be
   --  available after session_started has been emitted.
   --  Note: This may not be supported by all web browsers, in which case it will be an empty string.
   function Get_Enabled_Features (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   --  A comma-separated list of reference space types used by XRInterface.Initialize when setting up the WebXR
   --  session.
   --  The reference space types are requested in order, and the first one supported by the user's device or
   --  browser will be used. The reference_space_type property contains the reference space type that was
   --  ultimately selected.
   --  This doesn't have any effect on the interface when already initialized.
   --  Possible values come from WebXR's XRReferenceSpaceType
   --  (https://developer.mozilla.org/en-US/docs/Web/API/XRReferenceSpaceType). If you want to use a particular
   --  reference space type, it must be listed in either required_features or optional_features.
   procedure Set_Requested_Reference_Space_Types
     (Self                            : Godot.WebXRInterface.WebXRInterface;
      Requested_Reference_Space_Types : Godot.GString);

   --  A comma-separated list of reference space types used by XRInterface.Initialize when setting up the WebXR
   --  session.
   --  The reference space types are requested in order, and the first one supported by the user's device or
   --  browser will be used. The reference_space_type property contains the reference space type that was
   --  ultimately selected.
   --  This doesn't have any effect on the interface when already initialized.
   --  Possible values come from WebXR's XRReferenceSpaceType
   --  (https://developer.mozilla.org/en-US/docs/Web/API/XRReferenceSpaceType). If you want to use a particular
   --  reference space type, it must be listed in either required_features or optional_features.
   function Get_Requested_Reference_Space_Types (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   --  If true, the WebXR Layers API won't be used even when the browser supports it.
   --  Godot falls back to this mode automatically when the browser doesn't support WebXR Layers and the polyfill
   --  isn't in use.
   --  This doesn't have any effect on the interface when already initialized.
   procedure Set_Disable_Webxr_Layers (Self : Godot.WebXRInterface.WebXRInterface; Disable : Boolean);

   --  If true, the WebXR Layers API won't be used even when the browser supports it.
   --  Godot falls back to this mode automatically when the browser doesn't support WebXR Layers and the polyfill
   --  isn't in use.
   --  This doesn't have any effect on the interface when already initialized.
   function Get_Disable_Webxr_Layers (Self : Godot.WebXRInterface.WebXRInterface) return Boolean;

   --  Returns true if there is an active input source with the given Input_Source_Id.
   function Is_Input_Source_Active
     (Self            : Godot.WebXRInterface.WebXRInterface;
      Input_Source_Id : Integer) return Boolean;

   --  Gets an XRControllerTracker for the given Input_Source_Id.
   --  In the context of WebXR, an input source can be an advanced VR controller like the Oculus Touch or Index
   --  controllers, or even a tap on the screen, a spoken voice command or a button press on the device itself.
   --  When a non-traditional input source is used, interpret the position and orientation of the
   --  XRPositionalTracker as a ray pointing at the object the user wishes to interact with.
   --  Use this method to get information about the input source that triggered one of these signals:
   --  - selectstart
   --  - select
   --  - selectend
   --  - squeezestart
   --  - squeeze
   --  - squeezestart
   function Get_Input_Source_Tracker
     (Self            : Godot.WebXRInterface.WebXRInterface;
      Input_Source_Id : Integer) return Godot.XRControllerTracker.XRControllerTracker'Class;

   --  Returns the target ray mode for the given Input_Source_Id.
   --  This can help interpret the input coming from that input source. See XRInputSource.targetRayMode
   --  (https://developer.mozilla.org/en-US/docs/Web/API/XRInputSource/targetRayMode) for more information.
   function Get_Input_Source_Target_Ray_Mode
     (Self            : Godot.WebXRInterface.WebXRInterface;
      Input_Source_Id : Integer) return Godot.WebXRInterface.TargetRayMode;

   --  Indicates if the WebXR session's imagery is visible to the user.
   --  Possible values come from WebXR's XRVisibilityState
   --  (https://developer.mozilla.org/en-US/docs/Web/API/XRVisibilityState), including "hidden", "visible", and
   --  "visible-blurred".
   function Get_Visibility_State (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   --  Returns the display refresh rate for the current HMD. Not supported on all HMDs and browsers. It may not
   --  report an accurate value until after using Set_Display_Refresh_Rate.
   function Get_Display_Refresh_Rate (Self : Godot.WebXRInterface.WebXRInterface) return Float;

   --  Sets the display refresh rate for the current HMD. Not supported on all HMDs and browsers. It won't take
   --  effect right away until after display_refresh_rate_changed is emitted.
   procedure Set_Display_Refresh_Rate (Self : Godot.WebXRInterface.WebXRInterface; Refresh_Rate : Float);

   --  Returns display refresh rates supported by the current HMD. Only returned if this feature is supported by
   --  the web browser and after the interface has been initialized.
   function Get_Available_Display_Refresh_Rates (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GArray;

   --  Make Extended, an Ada type derived from WebXRInterface, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebXRInterface.WebXRInterface with private;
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
        (Extended, Name, "WebXRInterface", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.WebXRInterface;
