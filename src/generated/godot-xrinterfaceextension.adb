--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.XRInterfaceExtension;

package body Godot.XRInterfaceExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRInterfaceExtension.XRInterfaceExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return XRInterfaceExtension'Class is
   begin
      return XRInterfaceExtension'Class (Runtime.Construct_Object ("XRInterfaceExtension", XRInterfaceExtension'Tag));
   end Create;

   Get_Color_Texture_Bind : Runtime.Method_Cache;

   function Get_Color_Texture (Self : Godot.XRInterfaceExtension.XRInterfaceExtension) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Color_Texture_Bind, "XRInterfaceExtension", "get_color_texture", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Color_Texture;

   Get_Depth_Texture_Bind : Runtime.Method_Cache;

   function Get_Depth_Texture (Self : Godot.XRInterfaceExtension.XRInterfaceExtension) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Depth_Texture_Bind, "XRInterfaceExtension", "get_depth_texture", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Depth_Texture;

   Get_Velocity_Texture_Bind : Runtime.Method_Cache;

   function Get_Velocity_Texture (Self : Godot.XRInterfaceExtension.XRInterfaceExtension) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Velocity_Texture_Bind, "XRInterfaceExtension", "get_velocity_texture", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Velocity_Texture;

   Add_Blit_Bind : Runtime.Method_Cache;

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
      Aspect_Ratio          : Long_Float) is
      Render_Target_Argument : aliased constant Godot.RID := Render_Target;
      Src_Rect_Argument : aliased constant Godot.Rect2 := Src_Rect;
      Dst_Rect_Argument : aliased constant Godot.Rect2i := Dst_Rect;
      Use_Layer_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Layer);
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Apply_Lens_Distortion_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Apply_Lens_Distortion);
      Eye_Center_Argument : aliased constant Godot.Vector2 := Eye_Center;
      K_1_Argument : aliased constant Long_Float := K_1;
      K_2_Argument : aliased constant Long_Float := K_2;
      Upscale_Argument : aliased constant Long_Float := Upscale;
      Aspect_Ratio_Argument : aliased constant Long_Float := Aspect_Ratio;
   begin
      Runtime.Call (Add_Blit_Bind, "XRInterfaceExtension", "add_blit", 258596971,
         Runtime.Not_Null (Godot.Handle (Self)), [Render_Target_Argument'Address, Src_Rect_Argument'Address,
         Dst_Rect_Argument'Address, Use_Layer_Argument'Address, Layer_Argument'Address,
         Apply_Lens_Distortion_Argument'Address, Eye_Center_Argument'Address, K_1_Argument'Address,
         K_2_Argument'Address, Upscale_Argument'Address, Aspect_Ratio_Argument'Address], System.Null_Address);
   end Add_Blit;

   Get_Render_Target_Texture_Bind : Runtime.Method_Cache;

   function Get_Render_Target_Texture
     (Self          : Godot.XRInterfaceExtension.XRInterfaceExtension;
      Render_Target : Godot.RID) return Godot.RID is
      Render_Target_Argument : aliased constant Godot.RID := Render_Target;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Render_Target_Texture_Bind, "XRInterfaceExtension", "get_render_target_texture", 41030802,
         Runtime.Not_Null (Godot.Handle (Self)), [Render_Target_Argument'Address], Result'Address);
      return Result;
   end Get_Render_Target_Texture;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.StringName := Get_Name;
      procedure Get_Name_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Name
          (Extended, Get_Name_Callback);
      Get_Capabilities_Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := Get_Capabilities;
      procedure Get_Capabilities_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Capabilities
          (Extended, Get_Capabilities_Callback);
      Is_Initialized_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Initialized;
      procedure Is_Initialized_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Is_Initialized
          (Extended, Is_Initialized_Callback);
      Initialize_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Initialize;
      procedure Initialize_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Initialize
          (Extended, Initialize_Callback);
      Uninitialize_Callback :
        access procedure
          (Self : in out Extended) := Uninitialize;
      procedure Uninitialize_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Uninitialize
          (Extended, Uninitialize_Callback);
      Get_System_Info_Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := Get_System_Info;
      procedure Get_System_Info_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_System_Info
          (Extended, Get_System_Info_Callback);
      Supports_Play_Area_Mode_Callback :
        access function
          (Self : in out Extended;
           Mode : Godot.XRInterface.PlayAreaMode)
          return Boolean := Supports_Play_Area_Mode;
      procedure Supports_Play_Area_Mode_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Supports_Play_Area_Mode
          (Extended, Supports_Play_Area_Mode_Callback);
      Get_Play_Area_Mode_Callback :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.PlayAreaMode := Get_Play_Area_Mode;
      procedure Get_Play_Area_Mode_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Play_Area_Mode
          (Extended, Get_Play_Area_Mode_Callback);
      Set_Play_Area_Mode_Callback :
        access function
          (Self : in out Extended;
           Mode : Godot.XRInterface.PlayAreaMode)
          return Boolean := Set_Play_Area_Mode;
      procedure Set_Play_Area_Mode_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Set_Play_Area_Mode
          (Extended, Set_Play_Area_Mode_Callback);
      Get_Play_Area_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedVector3Array := Get_Play_Area;
      procedure Get_Play_Area_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Play_Area
          (Extended, Get_Play_Area_Callback);
      Get_Render_Target_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Render_Target_Size;
      procedure Get_Render_Target_Size_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Render_Target_Size
          (Extended, Get_Render_Target_Size_Callback);
      Get_View_Count_Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := Get_View_Count;
      procedure Get_View_Count_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_View_Count
          (Extended, Get_View_Count_Callback);
      Get_Camera_Transform_Callback :
        access function
          (Self : in out Extended)
          return Godot.Transform3D := Get_Camera_Transform;
      procedure Get_Camera_Transform_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Camera_Transform
          (Extended, Get_Camera_Transform_Callback);
      Get_Camera_Projections_Callback :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName;
           Aspect       : Long_Float;
           Z_Near       : Long_Float;
           Z_Far        : Long_Float)
          return Godot.GArray := Get_Camera_Projections;
      procedure Get_Camera_Projections_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Camera_Projections
          (Extended, Get_Camera_Projections_Callback);
      Get_Camera_Offsets_Callback :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.GArray := Get_Camera_Offsets;
      procedure Get_Camera_Offsets_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Camera_Offsets
          (Extended, Get_Camera_Offsets_Callback);
      Get_Transform_For_View_Callback :
        access function
          (Self          : in out Extended;
           View          : Interfaces.Unsigned_32;
           Cam_Transform : Godot.Transform3D)
          return Godot.Transform3D := Get_Transform_For_View;
      procedure Get_Transform_For_View_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Transform_For_View
          (Extended, Get_Transform_For_View_Callback);
      Get_Projection_For_View_Callback :
        access function
          (Self   : in out Extended;
           View   : Interfaces.Unsigned_32;
           Aspect : Long_Float;
           Z_Near : Long_Float;
           Z_Far  : Long_Float)
          return Godot.PackedFloat64Array := Get_Projection_For_View;
      procedure Get_Projection_For_View_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Projection_For_View
          (Extended, Get_Projection_For_View_Callback);
      Get_Vrs_Texture_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Vrs_Texture;
      procedure Get_Vrs_Texture_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Vrs_Texture
          (Extended, Get_Vrs_Texture_Callback);
      Get_Vrs_Texture_Format_Callback :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.VRSTextureFormat := Get_Vrs_Texture_Format;
      procedure Get_Vrs_Texture_Format_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Vrs_Texture_Format
          (Extended, Get_Vrs_Texture_Format_Callback);
      Process_Callback :
        access procedure
          (Self : in out Extended) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Process
          (Extended, Process_Callback);
      Pre_Render_Callback :
        access procedure
          (Self : in out Extended) := Pre_Render;
      procedure Pre_Render_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Pre_Render
          (Extended, Pre_Render_Callback);
      Pre_Draw_Viewport_Callback :
        access function
          (Self          : in out Extended;
           Render_Target : Godot.RID)
          return Boolean := Pre_Draw_Viewport;
      procedure Pre_Draw_Viewport_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Pre_Draw_Viewport
          (Extended, Pre_Draw_Viewport_Callback);
      Post_Draw_Viewport_Callback :
        access procedure
          (Self          : in out Extended;
           Render_Target : Godot.RID;
           Screen_Rect   : Godot.Rect2) := Post_Draw_Viewport;
      procedure Post_Draw_Viewport_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Post_Draw_Viewport
          (Extended, Post_Draw_Viewport_Callback);
      End_Frame_Callback :
        access procedure
          (Self : in out Extended) := End_Frame;
      procedure End_Frame_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.End_Frame
          (Extended, End_Frame_Callback);
      Get_Suggested_Tracker_Names_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Suggested_Tracker_Names;
      procedure Get_Suggested_Tracker_Names_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Suggested_Tracker_Names
          (Extended, Get_Suggested_Tracker_Names_Callback);
      Get_Suggested_Pose_Names_Callback :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.PackedStringArray := Get_Suggested_Pose_Names;
      procedure Get_Suggested_Pose_Names_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Suggested_Pose_Names
          (Extended, Get_Suggested_Pose_Names_Callback);
      Get_Tracking_Status_Callback :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.TrackingStatus := Get_Tracking_Status;
      procedure Get_Tracking_Status_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Tracking_Status
          (Extended, Get_Tracking_Status_Callback);
      Trigger_Haptic_Pulse_Callback :
        access procedure
          (Self         : in out Extended;
           Action_Name  : Godot.GString;
           Tracker_Name : Godot.StringName;
           Frequency    : Long_Float;
           Amplitude    : Long_Float;
           Duration_Sec : Long_Float;
           Delay_Sec    : Long_Float) := Trigger_Haptic_Pulse;
      procedure Trigger_Haptic_Pulse_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Trigger_Haptic_Pulse
          (Extended, Trigger_Haptic_Pulse_Callback);
      Get_Anchor_Detection_Is_Enabled_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Get_Anchor_Detection_Is_Enabled;
      procedure Get_Anchor_Detection_Is_Enabled_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Anchor_Detection_Is_Enabled
          (Extended, Get_Anchor_Detection_Is_Enabled_Callback);
      Set_Anchor_Detection_Is_Enabled_Callback :
        access procedure
          (Self    : in out Extended;
           Enabled : Boolean) := Set_Anchor_Detection_Is_Enabled;
      procedure Set_Anchor_Detection_Is_Enabled_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Set_Anchor_Detection_Is_Enabled
          (Extended, Set_Anchor_Detection_Is_Enabled_Callback);
      Get_Camera_Feed_Id_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Camera_Feed_Id;
      procedure Get_Camera_Feed_Id_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Camera_Feed_Id
          (Extended, Get_Camera_Feed_Id_Callback);
      Get_Color_Texture_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Color_Texture;
      procedure Get_Color_Texture_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Color_Texture
          (Extended, Get_Color_Texture_Callback);
      Get_Depth_Texture_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Depth_Texture;
      procedure Get_Depth_Texture_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Depth_Texture
          (Extended, Get_Depth_Texture_Callback);
      Get_Velocity_Texture_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Velocity_Texture;
      procedure Get_Velocity_Texture_Thunk
        is new Godot.Virtuals.XRInterfaceExtension.Get_Velocity_Texture
          (Extended, Get_Velocity_Texture_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "XRInterfaceExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Name /= null then
            Registry.Add_Virtual (Class, "_get_name", Get_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Capabilities /= null then
            Registry.Add_Virtual (Class, "_get_capabilities", Get_Capabilities_Thunk'Unrestricted_Access);
         end if;
         if Is_Initialized /= null then
            Registry.Add_Virtual (Class, "_is_initialized", Is_Initialized_Thunk'Unrestricted_Access);
         end if;
         if Initialize /= null then
            Registry.Add_Virtual (Class, "_initialize", Initialize_Thunk'Unrestricted_Access);
         end if;
         if Uninitialize /= null then
            Registry.Add_Virtual (Class, "_uninitialize", Uninitialize_Thunk'Unrestricted_Access);
         end if;
         if Get_System_Info /= null then
            Registry.Add_Virtual (Class, "_get_system_info", Get_System_Info_Thunk'Unrestricted_Access);
         end if;
         if Supports_Play_Area_Mode /= null then
            Registry.Add_Virtual (Class, "_supports_play_area_mode", Supports_Play_Area_Mode_Thunk'Unrestricted_Access);
         end if;
         if Get_Play_Area_Mode /= null then
            Registry.Add_Virtual (Class, "_get_play_area_mode", Get_Play_Area_Mode_Thunk'Unrestricted_Access);
         end if;
         if Set_Play_Area_Mode /= null then
            Registry.Add_Virtual (Class, "_set_play_area_mode", Set_Play_Area_Mode_Thunk'Unrestricted_Access);
         end if;
         if Get_Play_Area /= null then
            Registry.Add_Virtual (Class, "_get_play_area", Get_Play_Area_Thunk'Unrestricted_Access);
         end if;
         if Get_Render_Target_Size /= null then
            Registry.Add_Virtual (Class, "_get_render_target_size", Get_Render_Target_Size_Thunk'Unrestricted_Access);
         end if;
         if Get_View_Count /= null then
            Registry.Add_Virtual (Class, "_get_view_count", Get_View_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Camera_Transform /= null then
            Registry.Add_Virtual (Class, "_get_camera_transform", Get_Camera_Transform_Thunk'Unrestricted_Access);
         end if;
         if Get_Camera_Projections /= null then
            Registry.Add_Virtual (Class, "_get_camera_projections", Get_Camera_Projections_Thunk'Unrestricted_Access);
         end if;
         if Get_Camera_Offsets /= null then
            Registry.Add_Virtual (Class, "_get_camera_offsets", Get_Camera_Offsets_Thunk'Unrestricted_Access);
         end if;
         if Get_Transform_For_View /= null then
            Registry.Add_Virtual (Class, "_get_transform_for_view", Get_Transform_For_View_Thunk'Unrestricted_Access);
         end if;
         if Get_Projection_For_View /= null then
            Registry.Add_Virtual (Class, "_get_projection_for_view", Get_Projection_For_View_Thunk'Unrestricted_Access);
         end if;
         if Get_Vrs_Texture /= null then
            Registry.Add_Virtual (Class, "_get_vrs_texture", Get_Vrs_Texture_Thunk'Unrestricted_Access);
         end if;
         if Get_Vrs_Texture_Format /= null then
            Registry.Add_Virtual (Class, "_get_vrs_texture_format", Get_Vrs_Texture_Format_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Pre_Render /= null then
            Registry.Add_Virtual (Class, "_pre_render", Pre_Render_Thunk'Unrestricted_Access);
         end if;
         if Pre_Draw_Viewport /= null then
            Registry.Add_Virtual (Class, "_pre_draw_viewport", Pre_Draw_Viewport_Thunk'Unrestricted_Access);
         end if;
         if Post_Draw_Viewport /= null then
            Registry.Add_Virtual (Class, "_post_draw_viewport", Post_Draw_Viewport_Thunk'Unrestricted_Access);
         end if;
         if End_Frame /= null then
            Registry.Add_Virtual (Class, "_end_frame", End_Frame_Thunk'Unrestricted_Access);
         end if;
         if Get_Suggested_Tracker_Names /= null then
            Registry.Add_Virtual (Class, "_get_suggested_tracker_names",
              Get_Suggested_Tracker_Names_Thunk'Unrestricted_Access);
         end if;
         if Get_Suggested_Pose_Names /= null then
            Registry.Add_Virtual (Class, "_get_suggested_pose_names",
              Get_Suggested_Pose_Names_Thunk'Unrestricted_Access);
         end if;
         if Get_Tracking_Status /= null then
            Registry.Add_Virtual (Class, "_get_tracking_status", Get_Tracking_Status_Thunk'Unrestricted_Access);
         end if;
         if Trigger_Haptic_Pulse /= null then
            Registry.Add_Virtual (Class, "_trigger_haptic_pulse", Trigger_Haptic_Pulse_Thunk'Unrestricted_Access);
         end if;
         if Get_Anchor_Detection_Is_Enabled /= null then
            Registry.Add_Virtual (Class, "_get_anchor_detection_is_enabled",
              Get_Anchor_Detection_Is_Enabled_Thunk'Unrestricted_Access);
         end if;
         if Set_Anchor_Detection_Is_Enabled /= null then
            Registry.Add_Virtual (Class, "_set_anchor_detection_is_enabled",
              Set_Anchor_Detection_Is_Enabled_Thunk'Unrestricted_Access);
         end if;
         if Get_Camera_Feed_Id /= null then
            Registry.Add_Virtual (Class, "_get_camera_feed_id", Get_Camera_Feed_Id_Thunk'Unrestricted_Access);
         end if;
         if Get_Color_Texture /= null then
            Registry.Add_Virtual (Class, "_get_color_texture", Get_Color_Texture_Thunk'Unrestricted_Access);
         end if;
         if Get_Depth_Texture /= null then
            Registry.Add_Virtual (Class, "_get_depth_texture", Get_Depth_Texture_Thunk'Unrestricted_Access);
         end if;
         if Get_Velocity_Texture /= null then
            Registry.Add_Virtual (Class, "_get_velocity_texture", Get_Velocity_Texture_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRInterfaceExtension", Godot.XRInterfaceExtension.XRInterfaceExtension'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.XRInterfaceExtension;
