--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;

package Godot.XRInterface is

   type XRInterface is new Godot.RefCounted.RefCounted with null record;

   type Capabilities is
     (XR_NONE,
      XR_MONO,
      XR_STEREO,
      XR_QUAD,
      XR_VR,
      XR_AR,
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
     (XR_NORMAL_TRACKING,
      XR_EXCESSIVE_MOTION,
      XR_INSUFFICIENT_FEATURES,
      XR_UNKNOWN_TRACKING,
      XR_NOT_TRACKING);
   for TrackingStatus use
     (XR_NORMAL_TRACKING => 0,
      XR_EXCESSIVE_MOTION => 1,
      XR_INSUFFICIENT_FEATURES => 2,
      XR_UNKNOWN_TRACKING => 3,
      XR_NOT_TRACKING => 4);
   for TrackingStatus'Size use 64;

   type PlayAreaMode is
     (XR_PLAY_AREA_UNKNOWN,
      XR_PLAY_AREA_3DOF,
      XR_PLAY_AREA_SITTING,
      XR_PLAY_AREA_ROOMSCALE,
      XR_PLAY_AREA_STAGE,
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
     (XR_ENV_BLEND_MODE_OPAQUE,
      XR_ENV_BLEND_MODE_ADDITIVE,
      XR_ENV_BLEND_MODE_ALPHA_BLEND);
   for EnvironmentBlendMode use
     (XR_ENV_BLEND_MODE_OPAQUE => 0,
      XR_ENV_BLEND_MODE_ADDITIVE => 1,
      XR_ENV_BLEND_MODE_ALPHA_BLEND => 2);
   for EnvironmentBlendMode'Size use 64;

   type VRSTextureFormat is
     (XR_VRS_TEXTURE_FORMAT_UNIFIED,
      XR_VRS_TEXTURE_FORMAT_FRAGMENT_SHADING_RATE,
      XR_VRS_TEXTURE_FORMAT_FRAGMENT_DENSITY_MAP,
      XR_VRS_TEXTURE_FORMAT_RASTERIZATION_RATE_MAP);
   for VRSTextureFormat use
     (XR_VRS_TEXTURE_FORMAT_UNIFIED => 0,
      XR_VRS_TEXTURE_FORMAT_FRAGMENT_SHADING_RATE => 1,
      XR_VRS_TEXTURE_FORMAT_FRAGMENT_DENSITY_MAP => 2,
      XR_VRS_TEXTURE_FORMAT_RASTERIZATION_RATE_MAP => 3);
   for VRSTextureFormat'Size use 64;

   function Get_Name (Self : Godot.XRInterface.XRInterface) return Godot.StringName;

   function Get_Capabilities (Self : Godot.XRInterface.XRInterface) return Interfaces.Unsigned_32;

   function Is_Primary (Self : Godot.XRInterface.XRInterface) return Boolean;

   procedure Set_Primary (Self : Godot.XRInterface.XRInterface; Primary : Boolean);

   function Is_Initialized (Self : Godot.XRInterface.XRInterface) return Boolean;

   function Initialize (Self : Godot.XRInterface.XRInterface) return Boolean;

   procedure Uninitialize (Self : Godot.XRInterface.XRInterface);

   function Get_System_Info (Self : Godot.XRInterface.XRInterface) return Godot.Dictionary;

   function Get_Tracking_Status (Self : Godot.XRInterface.XRInterface) return Godot.XRInterface.TrackingStatus;

   function Get_Render_Target_Size (Self : Godot.XRInterface.XRInterface) return Godot.Vector2;

   function Get_View_Count (Self : Godot.XRInterface.XRInterface) return Interfaces.Unsigned_32;

   procedure Trigger_Haptic_Pulse
     (Self         : Godot.XRInterface.XRInterface;
      Action_Name  : Godot.GString;
      Tracker_Name : Godot.StringName;
      Frequency    : Long_Float;
      Amplitude    : Long_Float;
      Duration_Sec : Long_Float;
      Delay_Sec    : Long_Float);

   function Supports_Play_Area_Mode
     (Self : Godot.XRInterface.XRInterface;
      Mode : Godot.XRInterface.PlayAreaMode) return Boolean;

   function Get_Play_Area_Mode (Self : Godot.XRInterface.XRInterface) return Godot.XRInterface.PlayAreaMode;

   function Set_Play_Area_Mode
     (Self : Godot.XRInterface.XRInterface;
      Mode : Godot.XRInterface.PlayAreaMode) return Boolean;

   function Get_Play_Area (Self : Godot.XRInterface.XRInterface) return Godot.PackedVector3Array;

   function Get_Anchor_Detection_Is_Enabled (Self : Godot.XRInterface.XRInterface) return Boolean;

   procedure Set_Anchor_Detection_Is_Enabled (Self : Godot.XRInterface.XRInterface; Enable : Boolean);

   function Get_Camera_Feed_Id (Self : Godot.XRInterface.XRInterface) return Integer;

   function Is_Passthrough_Supported (Self : Godot.XRInterface.XRInterface) return Boolean;

   function Is_Passthrough_Enabled (Self : Godot.XRInterface.XRInterface) return Boolean;

   function Start_Passthrough (Self : Godot.XRInterface.XRInterface) return Boolean;

   procedure Stop_Passthrough (Self : Godot.XRInterface.XRInterface);

   --  Godot types: the result is Array[Projection].
   function Get_Camera_Projections
     (Self         : Godot.XRInterface.XRInterface;
      Tracker_Name : Godot.StringName;
      Aspect       : Long_Float;
      Near         : Long_Float;
      Far          : Long_Float) return Godot.GArray;

   --  Godot types: the result is Array[Transform3D].
   function Get_Camera_Offsets
     (Self         : Godot.XRInterface.XRInterface;
      Tracker_Name : Godot.StringName) return Godot.GArray;

   function Get_Transform_For_View
     (Self          : Godot.XRInterface.XRInterface;
      View          : Interfaces.Unsigned_32;
      Cam_Transform : Godot.Transform3D) return Godot.Transform3D;

   function Get_Projection_For_View
     (Self   : Godot.XRInterface.XRInterface;
      View   : Interfaces.Unsigned_32;
      Aspect : Long_Float;
      Near   : Long_Float;
      Far    : Long_Float) return Godot.Projection;

   function Get_Supported_Environment_Blend_Modes (Self : Godot.XRInterface.XRInterface) return Godot.GArray;

   function Set_Environment_Blend_Mode
     (Self : Godot.XRInterface.XRInterface;
      Mode : Godot.XRInterface.EnvironmentBlendMode) return Boolean;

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
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.XRInterface;
