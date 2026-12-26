--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CameraAttributes;
with Godot.Compositor;
with Godot.Environment;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.Camera3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Camera3D.Camera3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Camera3D'Class is
   begin
      return Camera3D'Class (Runtime.Construct_Object ("Camera3D", Camera3D'Tag));
   end Create;

   Project_Ray_Normal_Bind : Runtime.Method_Cache;

   function Project_Ray_Normal (Self : Godot.Camera3D.Camera3D; Screen_Point : Godot.Vector2) return Godot.Vector3 is
      Screen_Point_Argument : aliased constant Godot.Vector2 := Screen_Point;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Project_Ray_Normal_Bind, "Camera3D", "project_ray_normal", 1718073306,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Point_Argument'Address], Result'Address);
      return Result;
   end Project_Ray_Normal;

   Project_Local_Ray_Normal_Bind : Runtime.Method_Cache;

   function Project_Local_Ray_Normal
     (Self         : Godot.Camera3D.Camera3D;
      Screen_Point : Godot.Vector2) return Godot.Vector3 is
      Screen_Point_Argument : aliased constant Godot.Vector2 := Screen_Point;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Project_Local_Ray_Normal_Bind, "Camera3D", "project_local_ray_normal", 1718073306,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Point_Argument'Address], Result'Address);
      return Result;
   end Project_Local_Ray_Normal;

   Project_Ray_Origin_Bind : Runtime.Method_Cache;

   function Project_Ray_Origin (Self : Godot.Camera3D.Camera3D; Screen_Point : Godot.Vector2) return Godot.Vector3 is
      Screen_Point_Argument : aliased constant Godot.Vector2 := Screen_Point;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Project_Ray_Origin_Bind, "Camera3D", "project_ray_origin", 1718073306,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Point_Argument'Address], Result'Address);
      return Result;
   end Project_Ray_Origin;

   Unproject_Position_Bind : Runtime.Method_Cache;

   function Unproject_Position (Self : Godot.Camera3D.Camera3D; World_Point : Godot.Vector3) return Godot.Vector2 is
      World_Point_Argument : aliased constant Godot.Vector3 := World_Point;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Unproject_Position_Bind, "Camera3D", "unproject_position", 3758901831,
         Runtime.Not_Null (Godot.Handle (Self)), [World_Point_Argument'Address], Result'Address);
      return Result;
   end Unproject_Position;

   Is_Position_Behind_Bind : Runtime.Method_Cache;

   function Is_Position_Behind (Self : Godot.Camera3D.Camera3D; World_Point : Godot.Vector3) return Boolean is
      World_Point_Argument : aliased constant Godot.Vector3 := World_Point;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Position_Behind_Bind, "Camera3D", "is_position_behind", 3108956480,
         Runtime.Not_Null (Godot.Handle (Self)), [World_Point_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Position_Behind;

   Project_Position_Bind : Runtime.Method_Cache;

   function Project_Position
     (Self         : Godot.Camera3D.Camera3D;
      Screen_Point : Godot.Vector2;
      Z_Depth      : Float) return Godot.Vector3 is
      Screen_Point_Argument : aliased constant Godot.Vector2 := Screen_Point;
      Z_Depth_Argument : aliased constant Long_Float := Long_Float (Z_Depth);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Project_Position_Bind, "Camera3D", "project_position", 2171975744,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Point_Argument'Address, Z_Depth_Argument'Address],
         Result'Address);
      return Result;
   end Project_Position;

   Set_Perspective_Bind : Runtime.Method_Cache;

   procedure Set_Perspective
     (Self   : Godot.Camera3D.Camera3D;
      Fov    : Float;
      Z_Near : Float;
      Z_Far  : Float) is
      Fov_Argument : aliased constant Long_Float := Long_Float (Fov);
      Z_Near_Argument : aliased constant Long_Float := Long_Float (Z_Near);
      Z_Far_Argument : aliased constant Long_Float := Long_Float (Z_Far);
   begin
      Runtime.Call (Set_Perspective_Bind, "Camera3D", "set_perspective", 2385087082,
         Runtime.Not_Null (Godot.Handle (Self)), [Fov_Argument'Address, Z_Near_Argument'Address,
         Z_Far_Argument'Address], System.Null_Address);
   end Set_Perspective;

   Set_Orthogonal_Bind : Runtime.Method_Cache;

   procedure Set_Orthogonal
     (Self   : Godot.Camera3D.Camera3D;
      Size   : Float;
      Z_Near : Float;
      Z_Far  : Float) is
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
      Z_Near_Argument : aliased constant Long_Float := Long_Float (Z_Near);
      Z_Far_Argument : aliased constant Long_Float := Long_Float (Z_Far);
   begin
      Runtime.Call (Set_Orthogonal_Bind, "Camera3D", "set_orthogonal", 2385087082,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address, Z_Near_Argument'Address,
         Z_Far_Argument'Address], System.Null_Address);
   end Set_Orthogonal;

   Set_Frustum_Bind : Runtime.Method_Cache;

   procedure Set_Frustum
     (Self   : Godot.Camera3D.Camera3D;
      Size   : Float;
      Offset : Godot.Vector2;
      Z_Near : Float;
      Z_Far  : Float) is
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
      Z_Near_Argument : aliased constant Long_Float := Long_Float (Z_Near);
      Z_Far_Argument : aliased constant Long_Float := Long_Float (Z_Far);
   begin
      Runtime.Call (Set_Frustum_Bind, "Camera3D", "set_frustum", 354890663, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address, Offset_Argument'Address, Z_Near_Argument'Address, Z_Far_Argument'Address],
         System.Null_Address);
   end Set_Frustum;

   Make_Current_Bind : Runtime.Method_Cache;

   procedure Make_Current (Self : Godot.Camera3D.Camera3D) is
   begin
      Runtime.Call (Make_Current_Bind, "Camera3D", "make_current", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Make_Current;

   Clear_Current_Bind : Runtime.Method_Cache;

   procedure Clear_Current (Self : Godot.Camera3D.Camera3D; Enable_Next : Boolean := True) is
      Enable_Next_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable_Next);
   begin
      Runtime.Call (Clear_Current_Bind, "Camera3D", "clear_current", 3216645846,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Next_Argument'Address], System.Null_Address);
   end Clear_Current;

   Set_Current_Bind : Runtime.Method_Cache;

   procedure Set_Current (Self : Godot.Camera3D.Camera3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Current_Bind, "Camera3D", "set_current", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Current;

   Is_Current_Bind : Runtime.Method_Cache;

   function Is_Current (Self : Godot.Camera3D.Camera3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Current_Bind, "Camera3D", "is_current", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Current;

   Get_Camera_Transform_Bind : Runtime.Method_Cache;

   function Get_Camera_Transform (Self : Godot.Camera3D.Camera3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Camera_Transform_Bind, "Camera3D", "get_camera_transform", 3229777777,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Camera_Transform;

   Get_Camera_Projection_Bind : Runtime.Method_Cache;

   function Get_Camera_Projection (Self : Godot.Camera3D.Camera3D) return Godot.Projection is
      Result : aliased Godot.Projection;
   begin
      Runtime.Call (Get_Camera_Projection_Bind, "Camera3D", "get_camera_projection", 2910717950,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Camera_Projection;

   Get_Fov_Bind : Runtime.Method_Cache;

   function Get_Fov (Self : Godot.Camera3D.Camera3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fov_Bind, "Camera3D", "get_fov", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fov;

   Get_Frustum_Offset_Bind : Runtime.Method_Cache;

   function Get_Frustum_Offset (Self : Godot.Camera3D.Camera3D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Frustum_Offset_Bind, "Camera3D", "get_frustum_offset", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Frustum_Offset;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.Camera3D.Camera3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Size_Bind, "Camera3D", "get_size", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Size;

   Get_Far_Bind : Runtime.Method_Cache;

   function Get_Far (Self : Godot.Camera3D.Camera3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Far_Bind, "Camera3D", "get_far", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Far;

   Get_Near_Bind : Runtime.Method_Cache;

   function Get_Near (Self : Godot.Camera3D.Camera3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Near_Bind, "Camera3D", "get_near", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Near;

   Set_Fov_Bind : Runtime.Method_Cache;

   procedure Set_Fov (Self : Godot.Camera3D.Camera3D; Fov : Float) is
      Fov_Argument : aliased constant Long_Float := Long_Float (Fov);
   begin
      Runtime.Call (Set_Fov_Bind, "Camera3D", "set_fov", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Fov_Argument'Address], System.Null_Address);
   end Set_Fov;

   Set_Frustum_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Frustum_Offset (Self : Godot.Camera3D.Camera3D; Offset : Godot.Vector2) is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Frustum_Offset_Bind, "Camera3D", "set_frustum_offset", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Frustum_Offset;

   Set_Size_Bind : Runtime.Method_Cache;

   procedure Set_Size (Self : Godot.Camera3D.Camera3D; Size : Float) is
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Set_Size_Bind, "Camera3D", "set_size", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address], System.Null_Address);
   end Set_Size;

   Set_Far_Bind : Runtime.Method_Cache;

   procedure Set_Far (Self : Godot.Camera3D.Camera3D; Far : Float) is
      Far_Argument : aliased constant Long_Float := Long_Float (Far);
   begin
      Runtime.Call (Set_Far_Bind, "Camera3D", "set_far", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Far_Argument'Address], System.Null_Address);
   end Set_Far;

   Set_Near_Bind : Runtime.Method_Cache;

   procedure Set_Near (Self : Godot.Camera3D.Camera3D; Near : Float) is
      Near_Argument : aliased constant Long_Float := Long_Float (Near);
   begin
      Runtime.Call (Set_Near_Bind, "Camera3D", "set_near", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Near_Argument'Address], System.Null_Address);
   end Set_Near;

   Get_Projection_Bind : Runtime.Method_Cache;

   function Get_Projection (Self : Godot.Camera3D.Camera3D) return Godot.Camera3D.ProjectionType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Projection_Bind, "Camera3D", "get_projection", 2624185235,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Camera3D.ProjectionType'Enum_Val (Result);
   end Get_Projection;

   Set_Projection_Bind : Runtime.Method_Cache;

   procedure Set_Projection (Self : Godot.Camera3D.Camera3D; Mode : Godot.Camera3D.ProjectionType) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Camera3D.ProjectionType'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Projection_Bind, "Camera3D", "set_projection", 4218540108,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Projection;

   Set_H_Offset_Bind : Runtime.Method_Cache;

   procedure Set_H_Offset (Self : Godot.Camera3D.Camera3D; Offset : Float) is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Set_H_Offset_Bind, "Camera3D", "set_h_offset", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address], System.Null_Address);
   end Set_H_Offset;

   Get_H_Offset_Bind : Runtime.Method_Cache;

   function Get_H_Offset (Self : Godot.Camera3D.Camera3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_H_Offset_Bind, "Camera3D", "get_h_offset", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_H_Offset;

   Set_V_Offset_Bind : Runtime.Method_Cache;

   procedure Set_V_Offset (Self : Godot.Camera3D.Camera3D; Offset : Float) is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Set_V_Offset_Bind, "Camera3D", "set_v_offset", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address], System.Null_Address);
   end Set_V_Offset;

   Get_V_Offset_Bind : Runtime.Method_Cache;

   function Get_V_Offset (Self : Godot.Camera3D.Camera3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_V_Offset_Bind, "Camera3D", "get_v_offset", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_V_Offset;

   Set_Cull_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Cull_Mask (Self : Godot.Camera3D.Camera3D; Mask : Interfaces.Unsigned_32) is
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Set_Cull_Mask_Bind, "Camera3D", "set_cull_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Mask_Argument'Address], System.Null_Address);
   end Set_Cull_Mask;

   Get_Cull_Mask_Bind : Runtime.Method_Cache;

   function Get_Cull_Mask (Self : Godot.Camera3D.Camera3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cull_Mask_Bind, "Camera3D", "get_cull_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Cull_Mask;

   Set_Environment_Bind : Runtime.Method_Cache;

   procedure Set_Environment (Self : Godot.Camera3D.Camera3D; Env : Godot.Environment.Environment'Class) is
      Env_Argument : aliased constant System.Address := Godot.Handle (Env);
   begin
      Runtime.Call (Set_Environment_Bind, "Camera3D", "set_environment", 4143518816,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address], System.Null_Address);
   end Set_Environment;

   Get_Environment_Bind : Runtime.Method_Cache;

   function Get_Environment (Self : Godot.Camera3D.Camera3D) return Godot.Environment.Environment'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Environment_Bind, "Camera3D", "get_environment", 3082064660,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Environment.Environment'Class (Runtime.Wrap (Result, Godot.Environment.Environment'Tag,
         Owned => True));
   end Get_Environment;

   Set_Attributes_Bind : Runtime.Method_Cache;

   procedure Set_Attributes (Self : Godot.Camera3D.Camera3D; Env : Godot.CameraAttributes.CameraAttributes'Class) is
      Env_Argument : aliased constant System.Address := Godot.Handle (Env);
   begin
      Runtime.Call (Set_Attributes_Bind, "Camera3D", "set_attributes", 2817810567,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address], System.Null_Address);
   end Set_Attributes;

   Get_Attributes_Bind : Runtime.Method_Cache;

   function Get_Attributes (Self : Godot.Camera3D.Camera3D) return Godot.CameraAttributes.CameraAttributes'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Attributes_Bind, "Camera3D", "get_attributes", 3921283215,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CameraAttributes.CameraAttributes'Class (Runtime.Wrap (Result,
         Godot.CameraAttributes.CameraAttributes'Tag, Owned => True));
   end Get_Attributes;

   Set_Compositor_Bind : Runtime.Method_Cache;

   procedure Set_Compositor (Self : Godot.Camera3D.Camera3D; Compositor_Value : Godot.Compositor.Compositor'Class) is
      Compositor_Value_Argument : aliased constant System.Address := Godot.Handle (Compositor_Value);
   begin
      Runtime.Call (Set_Compositor_Bind, "Camera3D", "set_compositor", 1586754307,
         Runtime.Not_Null (Godot.Handle (Self)), [Compositor_Value_Argument'Address], System.Null_Address);
   end Set_Compositor;

   Get_Compositor_Bind : Runtime.Method_Cache;

   function Get_Compositor (Self : Godot.Camera3D.Camera3D) return Godot.Compositor.Compositor'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Compositor_Bind, "Camera3D", "get_compositor", 3647707413,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Compositor.Compositor'Class (Runtime.Wrap (Result, Godot.Compositor.Compositor'Tag, Owned => True));
   end Get_Compositor;

   Set_Keep_Aspect_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Keep_Aspect_Mode (Self : Godot.Camera3D.Camera3D; Mode : Godot.Camera3D.KeepAspect) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Camera3D.KeepAspect'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Keep_Aspect_Mode_Bind, "Camera3D", "set_keep_aspect_mode", 1740651252,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Keep_Aspect_Mode;

   Get_Keep_Aspect_Mode_Bind : Runtime.Method_Cache;

   function Get_Keep_Aspect_Mode (Self : Godot.Camera3D.Camera3D) return Godot.Camera3D.KeepAspect is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Keep_Aspect_Mode_Bind, "Camera3D", "get_keep_aspect_mode", 2790278316,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Camera3D.KeepAspect'Enum_Val (Result);
   end Get_Keep_Aspect_Mode;

   Set_Doppler_Tracking_Bind : Runtime.Method_Cache;

   procedure Set_Doppler_Tracking (Self : Godot.Camera3D.Camera3D; Mode : Godot.Camera3D.DopplerTracking) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Camera3D.DopplerTracking'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Doppler_Tracking_Bind, "Camera3D", "set_doppler_tracking", 3109431270,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Doppler_Tracking;

   Get_Doppler_Tracking_Bind : Runtime.Method_Cache;

   function Get_Doppler_Tracking (Self : Godot.Camera3D.Camera3D) return Godot.Camera3D.DopplerTracking is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Doppler_Tracking_Bind, "Camera3D", "get_doppler_tracking", 1584483649,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Camera3D.DopplerTracking'Enum_Val (Result);
   end Get_Doppler_Tracking;

   Get_Frustum_Bind : Runtime.Method_Cache;

   function Get_Frustum (Self : Godot.Camera3D.Camera3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Frustum_Bind, "Camera3D", "get_frustum", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Frustum;

   Is_Position_In_Frustum_Bind : Runtime.Method_Cache;

   function Is_Position_In_Frustum (Self : Godot.Camera3D.Camera3D; World_Point : Godot.Vector3) return Boolean is
      World_Point_Argument : aliased constant Godot.Vector3 := World_Point;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Position_In_Frustum_Bind, "Camera3D", "is_position_in_frustum", 3108956480,
         Runtime.Not_Null (Godot.Handle (Self)), [World_Point_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Position_In_Frustum;

   Get_Camera_Rid_Bind : Runtime.Method_Cache;

   function Get_Camera_Rid (Self : Godot.Camera3D.Camera3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Camera_Rid_Bind, "Camera3D", "get_camera_rid", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Camera_Rid;

   Get_Pyramid_Shape_Rid_Bind : Runtime.Method_Cache;

   function Get_Pyramid_Shape_Rid (Self : Godot.Camera3D.Camera3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Pyramid_Shape_Rid_Bind, "Camera3D", "get_pyramid_shape_rid", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Pyramid_Shape_Rid;

   Set_Cull_Mask_Value_Bind : Runtime.Method_Cache;

   procedure Set_Cull_Mask_Value
     (Self         : Godot.Camera3D.Camera3D;
      Layer_Number : Integer;
      Value        : Boolean) is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Set_Cull_Mask_Value_Bind, "Camera3D", "set_cull_mask_value", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Set_Cull_Mask_Value;

   Get_Cull_Mask_Value_Bind : Runtime.Method_Cache;

   function Get_Cull_Mask_Value (Self : Godot.Camera3D.Camera3D; Layer_Number : Integer) return Boolean is
      Layer_Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Number);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Cull_Mask_Value_Bind, "Camera3D", "get_cull_mask_value", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Number_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Cull_Mask_Value;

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
         Class := Registry.New_Class (Name, "Camera3D", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Camera3D", Godot.Camera3D.Camera3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Camera3D;
