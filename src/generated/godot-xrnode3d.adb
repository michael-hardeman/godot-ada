--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Virtuals;
with Godot.XRPose;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.XRNode3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRNode3D.XRNode3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return XRNode3D'Class is
   begin
      return XRNode3D'Class (Runtime.Construct_Object ("XRNode3D", XRNode3D'Tag, Counted => False));
   end Create;

   Set_Tracker_Bind : Runtime.Method_Cache;

   procedure Set_Tracker (Self : Godot.XRNode3D.XRNode3D; Tracker_Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Tracker_Bind, "XRNode3D", "set_tracker", 3304788590, Godot.Handle (Self),
         [Tracker_Name.Value.Native'Address], System.Null_Address);
   end Set_Tracker;

   Get_Tracker_Bind : Runtime.Method_Cache;

   function Get_Tracker (Self : Godot.XRNode3D.XRNode3D) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Tracker_Bind, "XRNode3D", "get_tracker", 2002593661, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tracker;

   Set_Pose_Name_Bind : Runtime.Method_Cache;

   procedure Set_Pose_Name (Self : Godot.XRNode3D.XRNode3D; Pose : Godot.StringName) is
   begin
      Runtime.Call (Set_Pose_Name_Bind, "XRNode3D", "set_pose_name", 3304788590, Godot.Handle (Self),
         [Pose.Value.Native'Address], System.Null_Address);
   end Set_Pose_Name;

   Get_Pose_Name_Bind : Runtime.Method_Cache;

   function Get_Pose_Name (Self : Godot.XRNode3D.XRNode3D) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Pose_Name_Bind, "XRNode3D", "get_pose_name", 2002593661, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Pose_Name;

   Set_Show_When_Tracked_Bind : Runtime.Method_Cache;

   procedure Set_Show_When_Tracked (Self : Godot.XRNode3D.XRNode3D; Show : Boolean) is
      Show_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Show);
   begin
      Runtime.Call (Set_Show_When_Tracked_Bind, "XRNode3D", "set_show_when_tracked", 2586408642, Godot.Handle (Self),
         [Show_Argument'Address], System.Null_Address);
   end Set_Show_When_Tracked;

   Get_Show_When_Tracked_Bind : Runtime.Method_Cache;

   function Get_Show_When_Tracked (Self : Godot.XRNode3D.XRNode3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Show_When_Tracked_Bind, "XRNode3D", "get_show_when_tracked", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Show_When_Tracked;

   Get_Is_Active_Bind : Runtime.Method_Cache;

   function Get_Is_Active (Self : Godot.XRNode3D.XRNode3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Is_Active_Bind, "XRNode3D", "get_is_active", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Is_Active;

   Get_Has_Tracking_Data_Bind : Runtime.Method_Cache;

   function Get_Has_Tracking_Data (Self : Godot.XRNode3D.XRNode3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Has_Tracking_Data_Bind, "XRNode3D", "get_has_tracking_data", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Has_Tracking_Data;

   Get_Pose_Bind : Runtime.Method_Cache;

   function Get_Pose (Self : Godot.XRNode3D.XRNode3D) return Godot.XRPose.XRPose'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Pose_Bind, "XRNode3D", "get_pose", 2806551826, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.XRPose.XRPose'Class (Runtime.Wrap (Result, Godot.XRPose.XRPose'Tag, Counted => True, Owned => True));
   end Get_Pose;

   Trigger_Haptic_Pulse_Bind : Runtime.Method_Cache;

   procedure Trigger_Haptic_Pulse
     (Self         : Godot.XRNode3D.XRNode3D;
      Action_Name  : Godot.GString;
      Frequency    : Long_Float;
      Amplitude    : Long_Float;
      Duration_Sec : Long_Float;
      Delay_Sec    : Long_Float) is
      Frequency_Argument : aliased constant Long_Float := Frequency;
      Amplitude_Argument : aliased constant Long_Float := Amplitude;
      Duration_Sec_Argument : aliased constant Long_Float := Duration_Sec;
      Delay_Sec_Argument : aliased constant Long_Float := Delay_Sec;
   begin
      Runtime.Call (Trigger_Haptic_Pulse_Bind, "XRNode3D", "trigger_haptic_pulse", 508576839, Godot.Handle (Self),
         [Action_Name.Value.Native'Address, Frequency_Argument'Address, Amplitude_Argument'Address,
         Duration_Sec_Argument'Address, Delay_Sec_Argument'Address], System.Null_Address);
   end Trigger_Haptic_Pulse;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "XRNode3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRNode3D", Godot.XRNode3D.XRNode3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.XRNode3D;
