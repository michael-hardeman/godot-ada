--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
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

   function Get_Camera_Projections
     (Self         : Godot.XRInterface.XRInterface;
      Tracker_Name : Godot.StringName;
      Aspect       : Long_Float;
      Near         : Long_Float;
      Far          : Long_Float) return Godot.GArray;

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
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRInterface.XRInterface with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.XRInterface;
