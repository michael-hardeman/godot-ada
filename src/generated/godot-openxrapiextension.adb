--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRExtensionWrapper;
with Godot.Runtime;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.OpenXRAPIExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRAPIExtension.OpenXRAPIExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRAPIExtension'Class is
   begin
      return OpenXRAPIExtension'Class (Runtime.Construct_Object ("OpenXRAPIExtension", OpenXRAPIExtension'Tag));
   end Create;

   Get_Openxr_Version_Bind : Runtime.Method_Cache;

   function Get_Openxr_Version (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Openxr_Version_Bind, "OpenXRAPIExtension", "get_openxr_version", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Openxr_Version;

   Get_Instance_Bind : Runtime.Method_Cache;

   function Get_Instance (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Instance_Bind, "OpenXRAPIExtension", "get_instance", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Instance;

   Get_System_Id_Bind : Runtime.Method_Cache;

   function Get_System_Id (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_System_Id_Bind, "OpenXRAPIExtension", "get_system_id", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_System_Id;

   Get_Session_Bind : Runtime.Method_Cache;

   function Get_Session (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Session_Bind, "OpenXRAPIExtension", "get_session", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Session;

   Transform_From_Pose_Bind : Runtime.Method_Cache;

   function Transform_From_Pose
     (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Pose : System.Address) return Godot.Transform3D is
      Pose_Argument : aliased constant System.Address := Pose;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Transform_From_Pose_Bind, "OpenXRAPIExtension", "transform_from_pose", 2963875352,
         Runtime.Not_Null (Godot.Handle (Self)), [Pose_Argument'Address], Result'Address);
      return Result;
   end Transform_From_Pose;

   Xr_Result_Bind : Runtime.Method_Cache;

   function Xr_Result
     (Self         : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Result_Value : Interfaces.Unsigned_64;
      Format       : Godot.GString;
      Args         : Godot.GArray) return Boolean is
      Result_Value_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Xr_Result_Bind, "OpenXRAPIExtension", "xr_result", 3886436197,
         Runtime.Not_Null (Godot.Handle (Self)), [Result_Value_Argument'Address, Format.Value.Native'Address,
         Args.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Xr_Result;

   Openxr_Is_Enabled_Bind : Runtime.Method_Cache;

   function Openxr_Is_Enabled (Check_Run_In_Editor : Boolean) return Boolean is
      Check_Run_In_Editor_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Check_Run_In_Editor);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Openxr_Is_Enabled_Bind, "OpenXRAPIExtension", "openxr_is_enabled", 2703660260,
         System.Null_Address, [Check_Run_In_Editor_Argument'Address], Result'Address);
      return Result /= 0;
   end Openxr_Is_Enabled;

   Get_Instance_Proc_Addr_Bind : Runtime.Method_Cache;

   function Get_Instance_Proc_Addr
     (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Name : Godot.GString) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Instance_Proc_Addr_Bind, "OpenXRAPIExtension", "get_instance_proc_addr", 1597066294,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Instance_Proc_Addr;

   Get_Error_String_Bind : Runtime.Method_Cache;

   function Get_Error_String
     (Self         : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Result_Value : Interfaces.Unsigned_64) return Godot.GString is
      Result_Value_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Result_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Error_String_Bind, "OpenXRAPIExtension", "get_error_string", 990163283,
         Runtime.Not_Null (Godot.Handle (Self)), [Result_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Error_String;

   Get_Swapchain_Format_Name_Bind : Runtime.Method_Cache;

   function Get_Swapchain_Format_Name
     (Self             : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain_Format : Long_Long_Integer) return Godot.GString is
      Swapchain_Format_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Swapchain_Format);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Swapchain_Format_Name_Bind, "OpenXRAPIExtension", "get_swapchain_format_name", 990163283,
         Runtime.Not_Null (Godot.Handle (Self)), [Swapchain_Format_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Swapchain_Format_Name;

   Set_Object_Name_Bind : Runtime.Method_Cache;

   procedure Set_Object_Name
     (Self          : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Object_Type   : Long_Long_Integer;
      Object_Handle : Interfaces.Unsigned_64;
      Object_Name   : Godot.GString) is
      Object_Type_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Object_Type);
      Object_Handle_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Object_Handle);
   begin
      Runtime.Call (Set_Object_Name_Bind, "OpenXRAPIExtension", "set_object_name", 2285447957,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Type_Argument'Address, Object_Handle_Argument'Address,
         Object_Name.Value.Native'Address], System.Null_Address);
   end Set_Object_Name;

   Begin_Debug_Label_Region_Bind : Runtime.Method_Cache;

   procedure Begin_Debug_Label_Region
     (Self       : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Label_Name : Godot.GString) is
   begin
      Runtime.Call (Begin_Debug_Label_Region_Bind, "OpenXRAPIExtension", "begin_debug_label_region", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Label_Name.Value.Native'Address], System.Null_Address);
   end Begin_Debug_Label_Region;

   End_Debug_Label_Region_Bind : Runtime.Method_Cache;

   procedure End_Debug_Label_Region (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) is
   begin
      Runtime.Call (End_Debug_Label_Region_Bind, "OpenXRAPIExtension", "end_debug_label_region", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end End_Debug_Label_Region;

   Insert_Debug_Label_Bind : Runtime.Method_Cache;

   procedure Insert_Debug_Label (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension; Label_Name : Godot.GString) is
   begin
      Runtime.Call (Insert_Debug_Label_Bind, "OpenXRAPIExtension", "insert_debug_label", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Label_Name.Value.Native'Address], System.Null_Address);
   end Insert_Debug_Label;

   Get_View_Count_Bind : Runtime.Method_Cache;

   function Get_View_Count (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_View_Count_Bind, "OpenXRAPIExtension", "get_view_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_View_Count;

   Get_Primary_View_Count_Bind : Runtime.Method_Cache;

   function Get_Primary_View_Count (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Primary_View_Count_Bind, "OpenXRAPIExtension", "get_primary_view_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Primary_View_Count;

   Get_View_Configuration_Bind : Runtime.Method_Cache;

   function Get_View_Configuration (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_View_Configuration_Bind, "OpenXRAPIExtension", "get_view_configuration", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_View_Configuration;

   Is_Initialized_Bind : Runtime.Method_Cache;

   function Is_Initialized (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Initialized_Bind, "OpenXRAPIExtension", "is_initialized", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Initialized;

   Is_Running_Bind : Runtime.Method_Cache;

   function Is_Running (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Running_Bind, "OpenXRAPIExtension", "is_running", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Running;

   Set_Custom_Play_Space_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Play_Space (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension; Space : System.Address) is
      Space_Argument : aliased constant System.Address := Space;
   begin
      Runtime.Call (Set_Custom_Play_Space_Bind, "OpenXRAPIExtension", "set_custom_play_space", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Space_Argument'Address], System.Null_Address);
   end Set_Custom_Play_Space;

   Get_Play_Space_Bind : Runtime.Method_Cache;

   function Get_Play_Space (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Play_Space_Bind, "OpenXRAPIExtension", "get_play_space", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Play_Space;

   Get_Predicted_Display_Time_Bind : Runtime.Method_Cache;

   function Get_Predicted_Display_Time (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Predicted_Display_Time_Bind, "OpenXRAPIExtension", "get_predicted_display_time", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Predicted_Display_Time;

   Get_Next_Frame_Time_Bind : Runtime.Method_Cache;

   function Get_Next_Frame_Time (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Next_Frame_Time_Bind, "OpenXRAPIExtension", "get_next_frame_time", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Next_Frame_Time;

   Can_Render_Bind : Runtime.Method_Cache;

   function Can_Render (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Render_Bind, "OpenXRAPIExtension", "can_render", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Can_Render;

   Find_Action_Bind : Runtime.Method_Cache;

   function Find_Action
     (Self       : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Name       : Godot.GString;
      Action_Set : Godot.RID) return Godot.RID is
      Action_Set_Argument : aliased constant Godot.RID := Action_Set;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Find_Action_Bind, "OpenXRAPIExtension", "find_action", 4106179378,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Action_Set_Argument'Address],
         Result'Address);
      return Result;
   end Find_Action;

   Action_Get_Handle_Bind : Runtime.Method_Cache;

   function Action_Get_Handle
     (Self   : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Action : Godot.RID) return Interfaces.Unsigned_64 is
      Action_Argument : aliased constant Godot.RID := Action;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Action_Get_Handle_Bind, "OpenXRAPIExtension", "action_get_handle", 3917799429,
         Runtime.Not_Null (Godot.Handle (Self)), [Action_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Action_Get_Handle;

   Get_Hand_Tracker_Bind : Runtime.Method_Cache;

   function Get_Hand_Tracker
     (Self       : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Hand_Index : Integer) return Interfaces.Unsigned_64 is
      Hand_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Hand_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hand_Tracker_Bind, "OpenXRAPIExtension", "get_hand_tracker", 3744713108,
         Runtime.Not_Null (Godot.Handle (Self)), [Hand_Index_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Hand_Tracker;

   Register_Composition_Layer_Provider_Bind : Runtime.Method_Cache;

   procedure Register_Composition_Layer_Provider
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class) is
      Extension_Argument : aliased constant System.Address := Godot.Handle (Extension);
   begin
      Runtime.Call (Register_Composition_Layer_Provider_Bind, "OpenXRAPIExtension",
         "register_composition_layer_provider", 1477360496, Runtime.Not_Null (Godot.Handle (Self)),
         [Extension_Argument'Address], System.Null_Address);
   end Register_Composition_Layer_Provider;

   Unregister_Composition_Layer_Provider_Bind : Runtime.Method_Cache;

   procedure Unregister_Composition_Layer_Provider
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class) is
      Extension_Argument : aliased constant System.Address := Godot.Handle (Extension);
   begin
      Runtime.Call (Unregister_Composition_Layer_Provider_Bind, "OpenXRAPIExtension",
         "unregister_composition_layer_provider", 1477360496, Runtime.Not_Null (Godot.Handle (Self)),
         [Extension_Argument'Address], System.Null_Address);
   end Unregister_Composition_Layer_Provider;

   Register_Projection_Views_Extension_Bind : Runtime.Method_Cache;

   procedure Register_Projection_Views_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class) is
      Extension_Argument : aliased constant System.Address := Godot.Handle (Extension);
   begin
      Runtime.Call (Register_Projection_Views_Extension_Bind, "OpenXRAPIExtension",
         "register_projection_views_extension", 1477360496, Runtime.Not_Null (Godot.Handle (Self)),
         [Extension_Argument'Address], System.Null_Address);
   end Register_Projection_Views_Extension;

   Unregister_Projection_Views_Extension_Bind : Runtime.Method_Cache;

   procedure Unregister_Projection_Views_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class) is
      Extension_Argument : aliased constant System.Address := Godot.Handle (Extension);
   begin
      Runtime.Call (Unregister_Projection_Views_Extension_Bind, "OpenXRAPIExtension",
         "unregister_projection_views_extension", 1477360496, Runtime.Not_Null (Godot.Handle (Self)),
         [Extension_Argument'Address], System.Null_Address);
   end Unregister_Projection_Views_Extension;

   Register_Frame_Info_Extension_Bind : Runtime.Method_Cache;

   procedure Register_Frame_Info_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class) is
      Extension_Argument : aliased constant System.Address := Godot.Handle (Extension);
   begin
      Runtime.Call (Register_Frame_Info_Extension_Bind, "OpenXRAPIExtension", "register_frame_info_extension",
         1477360496, Runtime.Not_Null (Godot.Handle (Self)), [Extension_Argument'Address], System.Null_Address);
   end Register_Frame_Info_Extension;

   Unregister_Frame_Info_Extension_Bind : Runtime.Method_Cache;

   procedure Unregister_Frame_Info_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class) is
      Extension_Argument : aliased constant System.Address := Godot.Handle (Extension);
   begin
      Runtime.Call (Unregister_Frame_Info_Extension_Bind, "OpenXRAPIExtension", "unregister_frame_info_extension",
         1477360496, Runtime.Not_Null (Godot.Handle (Self)), [Extension_Argument'Address], System.Null_Address);
   end Unregister_Frame_Info_Extension;

   Register_Projection_Layer_Extension_Bind : Runtime.Method_Cache;

   procedure Register_Projection_Layer_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class) is
      Extension_Argument : aliased constant System.Address := Godot.Handle (Extension);
   begin
      Runtime.Call (Register_Projection_Layer_Extension_Bind, "OpenXRAPIExtension",
         "register_projection_layer_extension", 1477360496, Runtime.Not_Null (Godot.Handle (Self)),
         [Extension_Argument'Address], System.Null_Address);
   end Register_Projection_Layer_Extension;

   Unregister_Projection_Layer_Extension_Bind : Runtime.Method_Cache;

   procedure Unregister_Projection_Layer_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class) is
      Extension_Argument : aliased constant System.Address := Godot.Handle (Extension);
   begin
      Runtime.Call (Unregister_Projection_Layer_Extension_Bind, "OpenXRAPIExtension",
         "unregister_projection_layer_extension", 1477360496, Runtime.Not_Null (Godot.Handle (Self)),
         [Extension_Argument'Address], System.Null_Address);
   end Unregister_Projection_Layer_Extension;

   Get_Render_State_Z_Near_Bind : Runtime.Method_Cache;

   function Get_Render_State_Z_Near (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Render_State_Z_Near_Bind, "OpenXRAPIExtension", "get_render_state_z_near", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Render_State_Z_Near;

   Get_Render_State_Z_Far_Bind : Runtime.Method_Cache;

   function Get_Render_State_Z_Far (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Render_State_Z_Far_Bind, "OpenXRAPIExtension", "get_render_state_z_far", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Render_State_Z_Far;

   Set_Velocity_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Velocity_Texture (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension; Render_Target : Godot.RID) is
      Render_Target_Argument : aliased constant Godot.RID := Render_Target;
   begin
      Runtime.Call (Set_Velocity_Texture_Bind, "OpenXRAPIExtension", "set_velocity_texture", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Render_Target_Argument'Address], System.Null_Address);
   end Set_Velocity_Texture;

   Set_Velocity_Depth_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Velocity_Depth_Texture
     (Self          : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Render_Target : Godot.RID) is
      Render_Target_Argument : aliased constant Godot.RID := Render_Target;
   begin
      Runtime.Call (Set_Velocity_Depth_Texture_Bind, "OpenXRAPIExtension", "set_velocity_depth_texture", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Render_Target_Argument'Address], System.Null_Address);
   end Set_Velocity_Depth_Texture;

   Set_Velocity_Target_Size_Bind : Runtime.Method_Cache;

   procedure Set_Velocity_Target_Size
     (Self        : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Target_Size : Godot.Vector2i) is
      Target_Size_Argument : aliased constant Godot.Vector2i := Target_Size;
   begin
      Runtime.Call (Set_Velocity_Target_Size_Bind, "OpenXRAPIExtension", "set_velocity_target_size", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Target_Size_Argument'Address], System.Null_Address);
   end Set_Velocity_Target_Size;

   Get_Supported_Swapchain_Formats_Bind : Runtime.Method_Cache;

   function Get_Supported_Swapchain_Formats
     (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Godot.PackedInt64Array is
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call (Get_Supported_Swapchain_Formats_Bind, "OpenXRAPIExtension", "get_supported_swapchain_formats",
         3851388692, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Supported_Swapchain_Formats;

   Openxr_Swapchain_Create_Bind : Runtime.Method_Cache;

   function Openxr_Swapchain_Create
     (Self             : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Create_Flags     : Interfaces.Unsigned_64;
      Usage_Flags      : Interfaces.Unsigned_64;
      Swapchain_Format : Long_Long_Integer;
      Width            : Interfaces.Unsigned_32;
      Height           : Interfaces.Unsigned_32;
      Sample_Count     : Interfaces.Unsigned_32;
      Array_Size       : Interfaces.Unsigned_32) return Interfaces.Unsigned_64 is
      Create_Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Create_Flags);
      Usage_Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Usage_Flags);
      Swapchain_Format_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Swapchain_Format);
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Sample_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Sample_Count);
      Array_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Array_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Openxr_Swapchain_Create_Bind, "OpenXRAPIExtension", "openxr_swapchain_create", 2162228999,
         Runtime.Not_Null (Godot.Handle (Self)), [Create_Flags_Argument'Address, Usage_Flags_Argument'Address,
         Swapchain_Format_Argument'Address, Width_Argument'Address, Height_Argument'Address,
         Sample_Count_Argument'Address, Array_Size_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Openxr_Swapchain_Create;

   Openxr_Swapchain_Free_Bind : Runtime.Method_Cache;

   procedure Openxr_Swapchain_Free
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64) is
      Swapchain_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Swapchain);
   begin
      Runtime.Call (Openxr_Swapchain_Free_Bind, "OpenXRAPIExtension", "openxr_swapchain_free", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Swapchain_Argument'Address], System.Null_Address);
   end Openxr_Swapchain_Free;

   Openxr_Swapchain_Get_Swapchain_Bind : Runtime.Method_Cache;

   function Openxr_Swapchain_Get_Swapchain
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64) return Interfaces.Unsigned_64 is
      Swapchain_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Swapchain);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Openxr_Swapchain_Get_Swapchain_Bind, "OpenXRAPIExtension", "openxr_swapchain_get_swapchain",
         3744713108, Runtime.Not_Null (Godot.Handle (Self)), [Swapchain_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Openxr_Swapchain_Get_Swapchain;

   Openxr_Swapchain_Acquire_Bind : Runtime.Method_Cache;

   procedure Openxr_Swapchain_Acquire
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64) is
      Swapchain_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Swapchain);
   begin
      Runtime.Call (Openxr_Swapchain_Acquire_Bind, "OpenXRAPIExtension", "openxr_swapchain_acquire", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Swapchain_Argument'Address], System.Null_Address);
   end Openxr_Swapchain_Acquire;

   Openxr_Swapchain_Get_Image_Bind : Runtime.Method_Cache;

   function Openxr_Swapchain_Get_Image
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64) return Godot.RID is
      Swapchain_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Swapchain);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Openxr_Swapchain_Get_Image_Bind, "OpenXRAPIExtension", "openxr_swapchain_get_image", 937000113,
         Runtime.Not_Null (Godot.Handle (Self)), [Swapchain_Argument'Address], Result'Address);
      return Result;
   end Openxr_Swapchain_Get_Image;

   Openxr_Swapchain_Release_Bind : Runtime.Method_Cache;

   procedure Openxr_Swapchain_Release
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64) is
      Swapchain_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Swapchain);
   begin
      Runtime.Call (Openxr_Swapchain_Release_Bind, "OpenXRAPIExtension", "openxr_swapchain_release", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Swapchain_Argument'Address], System.Null_Address);
   end Openxr_Swapchain_Release;

   Get_Projection_Layer_Bind : Runtime.Method_Cache;

   function Get_Projection_Layer (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Projection_Layer_Bind, "OpenXRAPIExtension", "get_projection_layer", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Projection_Layer;

   Set_Render_Region_Bind : Runtime.Method_Cache;

   procedure Set_Render_Region (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension; Render_Region : Godot.Rect2i) is
      Render_Region_Argument : aliased constant Godot.Rect2i := Render_Region;
   begin
      Runtime.Call (Set_Render_Region_Bind, "OpenXRAPIExtension", "set_render_region", 1763793166,
         Runtime.Not_Null (Godot.Handle (Self)), [Render_Region_Argument'Address], System.Null_Address);
   end Set_Render_Region;

   Set_Emulate_Environment_Blend_Mode_Alpha_Blend_Bind : Runtime.Method_Cache;

   procedure Set_Emulate_Environment_Blend_Mode_Alpha_Blend
     (Self    : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Emulate_Environment_Blend_Mode_Alpha_Blend_Bind, "OpenXRAPIExtension",
         "set_emulate_environment_blend_mode_alpha_blend", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Emulate_Environment_Blend_Mode_Alpha_Blend;

   Is_Environment_Blend_Mode_Alpha_Supported_Bind : Runtime.Method_Cache;

   function Is_Environment_Blend_Mode_Alpha_Supported
     (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Godot.OpenXRAPIExtension.OpenXRAlphaBlendModeSupport is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Is_Environment_Blend_Mode_Alpha_Supported_Bind, "OpenXRAPIExtension",
         "is_environment_blend_mode_alpha_supported", 1579290861, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRAPIExtension.OpenXRAlphaBlendModeSupport'Enum_Val (Result);
   end Is_Environment_Blend_Mode_Alpha_Supported;

   Update_Main_Swapchain_Size_Bind : Runtime.Method_Cache;

   procedure Update_Main_Swapchain_Size (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) is
   begin
      Runtime.Call (Update_Main_Swapchain_Size_Bind, "OpenXRAPIExtension", "update_main_swapchain_size", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Update_Main_Swapchain_Size;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "OpenXRAPIExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("OpenXRAPIExtension", Godot.OpenXRAPIExtension.OpenXRAPIExtension'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRAPIExtension;
