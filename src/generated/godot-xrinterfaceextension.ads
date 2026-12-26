--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.XRInterface;
with Interfaces;

package Godot.XRInterfaceExtension is

   type XRInterfaceExtension is new Godot.XRInterface.XRInterface with null record;

   --  A new XRInterfaceExtension, like XRInterfaceExtension.new () in GDScript.
   function Create return XRInterfaceExtension'Class;

   function Get_Color_Texture (Self : Godot.XRInterfaceExtension.XRInterfaceExtension) return Godot.RID;

   function Get_Depth_Texture (Self : Godot.XRInterfaceExtension.XRInterfaceExtension) return Godot.RID;

   function Get_Velocity_Texture (Self : Godot.XRInterfaceExtension.XRInterfaceExtension) return Godot.RID;

   procedure Add_Blit
     (Self                  : Godot.XRInterfaceExtension.XRInterfaceExtension;
      Render_Target         : Godot.RID;
      Src_Rect              : Godot.Rect2;
      Dst_Rect              : Godot.Rect2i;
      Use_Layer             : Boolean;
      Layer                 : Interfaces.Unsigned_32;
      Apply_Lens_Distortion : Boolean;
      Eye_Center            : Godot.Vector2;
      K_1                   : Long_Float;
      K_2                   : Long_Float;
      Upscale               : Long_Float;
      Aspect_Ratio          : Long_Float);

   function Get_Render_Target_Texture
     (Self          : Godot.XRInterfaceExtension.XRInterfaceExtension;
      Render_Target : Godot.RID) return Godot.RID;

   --  Make Extended, an Ada type derived from XRInterfaceExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.StringName := null;
      Get_Capabilities :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      Is_Initialized :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Initialize :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Uninitialize :
        access procedure
          (Self : in out Extended) := null;
      Get_System_Info :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Supports_Play_Area_Mode :
        access function
          (Self : in out Extended;
           Mode : Godot.XRInterface.PlayAreaMode)
          return Boolean := null;
      Get_Play_Area_Mode :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.PlayAreaMode := null;
      Set_Play_Area_Mode :
        access function
          (Self : in out Extended;
           Mode : Godot.XRInterface.PlayAreaMode)
          return Boolean := null;
      Get_Play_Area :
        access function
          (Self : in out Extended)
          return Godot.PackedVector3Array := null;
      Get_Render_Target_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_View_Count :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      Get_Camera_Transform :
        access function
          (Self : in out Extended)
          return Godot.Transform3D := null;
      Get_Camera_Projections :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName;
           Aspect       : Long_Float;
           Z_Near       : Long_Float;
           Z_Far        : Long_Float)
          return Godot.GArray := null;
      Get_Camera_Offsets :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.GArray := null;
      Get_Transform_For_View :
        access function
          (Self          : in out Extended;
           View          : Interfaces.Unsigned_32;
           Cam_Transform : Godot.Transform3D)
          return Godot.Transform3D := null;
      Get_Projection_For_View :
        access function
          (Self   : in out Extended;
           View   : Interfaces.Unsigned_32;
           Aspect : Long_Float;
           Z_Near : Long_Float;
           Z_Far  : Long_Float)
          return Godot.PackedFloat64Array := null;
      Get_Vrs_Texture :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Get_Vrs_Texture_Format :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.VRSTextureFormat := null;
      Process :
        access procedure
          (Self : in out Extended) := null;
      Pre_Render :
        access procedure
          (Self : in out Extended) := null;
      Pre_Draw_Viewport :
        access function
          (Self          : in out Extended;
           Render_Target : Godot.RID)
          return Boolean := null;
      Post_Draw_Viewport :
        access procedure
          (Self          : in out Extended;
           Render_Target : Godot.RID;
           Screen_Rect   : Godot.Rect2) := null;
      End_Frame :
        access procedure
          (Self : in out Extended) := null;
      Get_Suggested_Tracker_Names :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Suggested_Pose_Names :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.PackedStringArray := null;
      Get_Tracking_Status :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.TrackingStatus := null;
      Trigger_Haptic_Pulse :
        access procedure
          (Self         : in out Extended;
           Action_Name  : Godot.GString;
           Tracker_Name : Godot.StringName;
           Frequency    : Long_Float;
           Amplitude    : Long_Float;
           Duration_Sec : Long_Float;
           Delay_Sec    : Long_Float) := null;
      Get_Anchor_Detection_Is_Enabled :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Set_Anchor_Detection_Is_Enabled :
        access procedure
          (Self    : in out Extended;
           Enabled : Boolean) := null;
      Get_Camera_Feed_Id :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Color_Texture :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Get_Depth_Texture :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Get_Velocity_Texture :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.XRInterfaceExtension;
