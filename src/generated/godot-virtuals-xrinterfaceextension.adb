--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.XRInterfaceExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Name;

   procedure Get_Capabilities (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_32 := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Capabilities;

   procedure Is_Initialized (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Initialized;

   procedure Initialize (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Initialize;

   procedure Uninitialize (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Uninitialize;

   procedure Get_System_Info (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_System_Info;

   procedure Supports_Play_Area_Mode (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Mode_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.XRInterface.PlayAreaMode'Enum_Val (Mode_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Supports_Play_Area_Mode;

   procedure Get_Play_Area_Mode (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.XRInterface.PlayAreaMode := Callback (Self);
      begin
         Stored := Godot.XRInterface.PlayAreaMode'Enum_Rep (Value);
      end;
   end Get_Play_Area_Mode;

   procedure Set_Play_Area_Mode (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Mode_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.XRInterface.PlayAreaMode'Enum_Val (Mode_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Set_Play_Area_Mode;

   procedure Get_Play_Area (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Play_Area;

   procedure Get_Render_Target_Size (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2 with Import, Address => Result;
         Value  : constant Godot.Vector2 := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Render_Target_Size;

   procedure Get_View_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_32 := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_View_Count;

   procedure Get_Camera_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Transform3D with Import, Address => Result;
         Value  : constant Godot.Transform3D := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Camera_Transform;

   procedure Get_Camera_Projections (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Aspect_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
      Z_Near_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
      Z_Far_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.StringName_At (Registry.Argument (Arguments, 1)), Aspect_Value,
        Z_Near_Value, Z_Far_Value));
   end Get_Camera_Projections;

   procedure Get_Camera_Offsets (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.StringName_At (Registry.Argument (Arguments, 1))));
   end Get_Camera_Offsets;

   procedure Get_Transform_For_View (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      View_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Cam_Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Transform3D with Import, Address => Result;
         Value  : constant Godot.Transform3D := Callback (Self, Interfaces.Unsigned_32 (View_Value),
           Cam_Transform_Value);
      begin
         Stored := Value;
      end;
   end Get_Transform_For_View;

   procedure Get_Projection_For_View (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      View_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Aspect_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
      Z_Near_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
      Z_Far_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Interfaces.Unsigned_32 (View_Value), Aspect_Value, Z_Near_Value,
        Z_Far_Value));
   end Get_Projection_For_View;

   procedure Get_Vrs_Texture (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Vrs_Texture;

   procedure Get_Vrs_Texture_Format (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.XRInterface.VRSTextureFormat := Callback (Self);
      begin
         Stored := Godot.XRInterface.VRSTextureFormat'Enum_Rep (Value);
      end;
   end Get_Vrs_Texture_Format;

   procedure Process (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Process;

   procedure Pre_Render (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Pre_Render;

   procedure Pre_Draw_Viewport (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Render_Target_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Render_Target_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Pre_Draw_Viewport;

   procedure Post_Draw_Viewport (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Render_Target_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Screen_Rect_Value : Godot.Rect2 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Render_Target_Value, Screen_Rect_Value);
   end Post_Draw_Viewport;

   procedure End_Frame (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end End_Frame;

   procedure Get_Suggested_Tracker_Names (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Suggested_Tracker_Names;

   procedure Get_Suggested_Pose_Names (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.StringName_At (Registry.Argument (Arguments, 1))));
   end Get_Suggested_Pose_Names;

   procedure Get_Tracking_Status (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.XRInterface.TrackingStatus := Callback (Self);
      begin
         Stored := Godot.XRInterface.TrackingStatus'Enum_Rep (Value);
      end;
   end Get_Tracking_Status;

   procedure Trigger_Haptic_Pulse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Frequency_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
      Amplitude_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
      Duration_Sec_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 5);
      Delay_Sec_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 6);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.StringName_At (Registry.Argument (Arguments, 2)), Frequency_Value, Amplitude_Value, Duration_Sec_Value,
        Delay_Sec_Value);
   end Trigger_Haptic_Pulse;

   procedure Get_Anchor_Detection_Is_Enabled (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Get_Anchor_Detection_Is_Enabled;

   procedure Set_Anchor_Detection_Is_Enabled (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Enabled_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Enabled_Value /= 0);
   end Set_Anchor_Detection_Is_Enabled;

   procedure Get_Camera_Feed_Id (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Camera_Feed_Id;

   procedure Get_Color_Texture (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Color_Texture;

   procedure Get_Depth_Texture (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Depth_Texture;

   procedure Get_Velocity_Texture (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Velocity_Texture;

end Godot.Virtuals.XRInterfaceExtension;
