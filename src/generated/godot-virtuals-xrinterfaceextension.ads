--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.XRInterface;
with Godot.XRInterfaceExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of XRInterfaceExtension.
package Godot.Virtuals.XRInterfaceExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.StringName;
   procedure Get_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32;
   procedure Get_Capabilities (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Initialized (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Initialize (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Uninitialize (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary;
   procedure Get_System_Info (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Mode : Godot.XRInterface.PlayAreaMode)
          return Boolean;
   procedure Supports_Play_Area_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.PlayAreaMode;
   procedure Get_Play_Area_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended;
           Mode : Godot.XRInterface.PlayAreaMode)
          return Boolean;
   procedure Set_Play_Area_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedVector3Array;
   procedure Get_Play_Area (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2;
   procedure Get_Render_Target_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32;
   procedure Get_View_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Transform3D;
   procedure Get_Camera_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName;
           Aspect       : Long_Float;
           Z_Near       : Long_Float;
           Z_Far        : Long_Float)
          return Godot.GArray;
   procedure Get_Camera_Projections (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.GArray;
   procedure Get_Camera_Offsets (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           View          : Interfaces.Unsigned_32;
           Cam_Transform : Godot.Transform3D)
          return Godot.Transform3D;
   procedure Get_Transform_For_View (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           View   : Interfaces.Unsigned_32;
           Aspect : Long_Float;
           Z_Near : Long_Float;
           Z_Far  : Long_Float)
          return Godot.PackedFloat64Array;
   procedure Get_Projection_For_View (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Get_Vrs_Texture (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.VRSTextureFormat;
   procedure Get_Vrs_Texture_Format (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Process (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Pre_Render (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           Render_Target : Godot.RID)
          return Boolean;
   procedure Pre_Draw_Viewport (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Render_Target : Godot.RID;
           Screen_Rect   : Godot.Rect2);
   procedure Post_Draw_Viewport (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure End_Frame (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Suggested_Tracker_Names (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.PackedStringArray;
   procedure Get_Suggested_Pose_Names (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.TrackingStatus;
   procedure Get_Tracking_Status (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Action_Name  : Godot.GString;
           Tracker_Name : Godot.StringName;
           Frequency    : Long_Float;
           Amplitude    : Long_Float;
           Duration_Sec : Long_Float;
           Delay_Sec    : Long_Float);
   procedure Trigger_Haptic_Pulse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Get_Anchor_Detection_Is_Enabled (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Enabled : Boolean);
   procedure Set_Anchor_Detection_Is_Enabled (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Camera_Feed_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Get_Color_Texture (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Get_Depth_Texture (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.RID;
   procedure Get_Velocity_Texture (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.XRInterfaceExtension;
