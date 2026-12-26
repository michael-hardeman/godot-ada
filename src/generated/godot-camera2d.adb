--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Node;

package body Godot.Camera2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Camera2D.Camera2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Camera2D'Class is
   begin
      return Camera2D'Class (Runtime.Construct_Object ("Camera2D", Camera2D'Tag));
   end Create;

   Set_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Offset (Self : Godot.Camera2D.Camera2D; Offset : Godot.Vector2) is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Offset_Bind, "Camera2D", "set_offset", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address], System.Null_Address);
   end Set_Offset;

   Get_Offset_Bind : Runtime.Method_Cache;

   function Get_Offset (Self : Godot.Camera2D.Camera2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Offset_Bind, "Camera2D", "get_offset", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Offset;

   Set_Anchor_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Anchor_Mode (Self : Godot.Camera2D.Camera2D; Anchor_Mode : Godot.Camera2D.AnchorMode) is
      Anchor_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Camera2D.AnchorMode'Enum_Rep (Anchor_Mode);
   begin
      Runtime.Call (Set_Anchor_Mode_Bind, "Camera2D", "set_anchor_mode", 2050398218,
         Runtime.Not_Null (Godot.Handle (Self)), [Anchor_Mode_Argument'Address], System.Null_Address);
   end Set_Anchor_Mode;

   Get_Anchor_Mode_Bind : Runtime.Method_Cache;

   function Get_Anchor_Mode (Self : Godot.Camera2D.Camera2D) return Godot.Camera2D.AnchorMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Anchor_Mode_Bind, "Camera2D", "get_anchor_mode", 155978067,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Camera2D.AnchorMode'Enum_Val (Result);
   end Get_Anchor_Mode;

   Set_Ignore_Rotation_Bind : Runtime.Method_Cache;

   procedure Set_Ignore_Rotation (Self : Godot.Camera2D.Camera2D; Ignore : Boolean) is
      Ignore_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Ignore);
   begin
      Runtime.Call (Set_Ignore_Rotation_Bind, "Camera2D", "set_ignore_rotation", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Ignore_Argument'Address], System.Null_Address);
   end Set_Ignore_Rotation;

   Is_Ignoring_Rotation_Bind : Runtime.Method_Cache;

   function Is_Ignoring_Rotation (Self : Godot.Camera2D.Camera2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Ignoring_Rotation_Bind, "Camera2D", "is_ignoring_rotation", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Ignoring_Rotation;

   Set_Process_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Process_Callback (Self : Godot.Camera2D.Camera2D; Mode : Godot.Camera2D.Camera2DProcessCallback) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Camera2D.Camera2DProcessCallback'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Process_Callback_Bind, "Camera2D", "set_process_callback", 4201947462,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Process_Callback;

   Get_Process_Callback_Bind : Runtime.Method_Cache;

   function Get_Process_Callback (Self : Godot.Camera2D.Camera2D) return Godot.Camera2D.Camera2DProcessCallback is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Callback_Bind, "Camera2D", "get_process_callback", 2325344499,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Camera2D.Camera2DProcessCallback'Enum_Val (Result);
   end Get_Process_Callback;

   Set_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Enabled_Bind, "Camera2D", "set_enabled", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Enabled;

   Is_Enabled_Bind : Runtime.Method_Cache;

   function Is_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Enabled_Bind, "Camera2D", "is_enabled", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Enabled;

   Make_Current_Bind : Runtime.Method_Cache;

   procedure Make_Current (Self : Godot.Camera2D.Camera2D) is
   begin
      Runtime.Call (Make_Current_Bind, "Camera2D", "make_current", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Make_Current;

   Is_Current_Bind : Runtime.Method_Cache;

   function Is_Current (Self : Godot.Camera2D.Camera2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Current_Bind, "Camera2D", "is_current", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Current;

   Set_Limit_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Limit_Enabled (Self : Godot.Camera2D.Camera2D; Limit_Enabled : Boolean) is
      Limit_Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Limit_Enabled);
   begin
      Runtime.Call (Set_Limit_Enabled_Bind, "Camera2D", "set_limit_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Limit_Enabled_Argument'Address], System.Null_Address);
   end Set_Limit_Enabled;

   Is_Limit_Enabled_Bind : Runtime.Method_Cache;

   function Is_Limit_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Limit_Enabled_Bind, "Camera2D", "is_limit_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Limit_Enabled;

   Set_Limit_Bind : Runtime.Method_Cache;

   procedure Set_Limit
     (Self   : Godot.Camera2D.Camera2D;
      Margin : Godot.Global_Scope.Side;
      Limit  : Integer) is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Limit_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Limit);
   begin
      Runtime.Call (Set_Limit_Bind, "Camera2D", "set_limit", 437707142, Runtime.Not_Null (Godot.Handle (Self)),
         [Margin_Argument'Address, Limit_Argument'Address], System.Null_Address);
   end Set_Limit;

   Get_Limit_Bind : Runtime.Method_Cache;

   function Get_Limit (Self : Godot.Camera2D.Camera2D; Margin : Godot.Global_Scope.Side) return Integer is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Limit_Bind, "Camera2D", "get_limit", 1983885014, Runtime.Not_Null (Godot.Handle (Self)),
         [Margin_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Limit;

   Set_Limit_Smoothing_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Limit_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D; Limit_Smoothing_Enabled : Boolean) is
      Limit_Smoothing_Enabled_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Limit_Smoothing_Enabled);
   begin
      Runtime.Call (Set_Limit_Smoothing_Enabled_Bind, "Camera2D", "set_limit_smoothing_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Limit_Smoothing_Enabled_Argument'Address], System.Null_Address);
   end Set_Limit_Smoothing_Enabled;

   Is_Limit_Smoothing_Enabled_Bind : Runtime.Method_Cache;

   function Is_Limit_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Limit_Smoothing_Enabled_Bind, "Camera2D", "is_limit_smoothing_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Limit_Smoothing_Enabled;

   Set_Drag_Vertical_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Drag_Vertical_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Drag_Vertical_Enabled_Bind, "Camera2D", "set_drag_vertical_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Drag_Vertical_Enabled;

   Is_Drag_Vertical_Enabled_Bind : Runtime.Method_Cache;

   function Is_Drag_Vertical_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drag_Vertical_Enabled_Bind, "Camera2D", "is_drag_vertical_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drag_Vertical_Enabled;

   Set_Drag_Horizontal_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Drag_Horizontal_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Drag_Horizontal_Enabled_Bind, "Camera2D", "set_drag_horizontal_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Drag_Horizontal_Enabled;

   Is_Drag_Horizontal_Enabled_Bind : Runtime.Method_Cache;

   function Is_Drag_Horizontal_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drag_Horizontal_Enabled_Bind, "Camera2D", "is_drag_horizontal_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drag_Horizontal_Enabled;

   Set_Drag_Vertical_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Drag_Vertical_Offset (Self : Godot.Camera2D.Camera2D; Offset : Float) is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Set_Drag_Vertical_Offset_Bind, "Camera2D", "set_drag_vertical_offset", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Drag_Vertical_Offset;

   Get_Drag_Vertical_Offset_Bind : Runtime.Method_Cache;

   function Get_Drag_Vertical_Offset (Self : Godot.Camera2D.Camera2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Drag_Vertical_Offset_Bind, "Camera2D", "get_drag_vertical_offset", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Drag_Vertical_Offset;

   Set_Drag_Horizontal_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Drag_Horizontal_Offset (Self : Godot.Camera2D.Camera2D; Offset : Float) is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Set_Drag_Horizontal_Offset_Bind, "Camera2D", "set_drag_horizontal_offset", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Drag_Horizontal_Offset;

   Get_Drag_Horizontal_Offset_Bind : Runtime.Method_Cache;

   function Get_Drag_Horizontal_Offset (Self : Godot.Camera2D.Camera2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Drag_Horizontal_Offset_Bind, "Camera2D", "get_drag_horizontal_offset", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Drag_Horizontal_Offset;

   Set_Drag_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Drag_Margin
     (Self        : Godot.Camera2D.Camera2D;
      Margin      : Godot.Global_Scope.Side;
      Drag_Margin : Float) is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Drag_Margin_Argument : aliased constant Long_Float := Long_Float (Drag_Margin);
   begin
      Runtime.Call (Set_Drag_Margin_Bind, "Camera2D", "set_drag_margin", 4290182280,
         Runtime.Not_Null (Godot.Handle (Self)), [Margin_Argument'Address, Drag_Margin_Argument'Address],
         System.Null_Address);
   end Set_Drag_Margin;

   Get_Drag_Margin_Bind : Runtime.Method_Cache;

   function Get_Drag_Margin (Self : Godot.Camera2D.Camera2D; Margin : Godot.Global_Scope.Side) return Float is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Drag_Margin_Bind, "Camera2D", "get_drag_margin", 2869120046,
         Runtime.Not_Null (Godot.Handle (Self)), [Margin_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Drag_Margin;

   Get_Target_Position_Bind : Runtime.Method_Cache;

   function Get_Target_Position (Self : Godot.Camera2D.Camera2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Target_Position_Bind, "Camera2D", "get_target_position", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Target_Position;

   Get_Screen_Center_Position_Bind : Runtime.Method_Cache;

   function Get_Screen_Center_Position (Self : Godot.Camera2D.Camera2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Screen_Center_Position_Bind, "Camera2D", "get_screen_center_position", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Screen_Center_Position;

   Get_Screen_Rotation_Bind : Runtime.Method_Cache;

   function Get_Screen_Rotation (Self : Godot.Camera2D.Camera2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Screen_Rotation_Bind, "Camera2D", "get_screen_rotation", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Screen_Rotation;

   Set_Zoom_Bind : Runtime.Method_Cache;

   procedure Set_Zoom (Self : Godot.Camera2D.Camera2D; Zoom : Godot.Vector2) is
      Zoom_Argument : aliased constant Godot.Vector2 := Zoom;
   begin
      Runtime.Call (Set_Zoom_Bind, "Camera2D", "set_zoom", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Zoom_Argument'Address], System.Null_Address);
   end Set_Zoom;

   Get_Zoom_Bind : Runtime.Method_Cache;

   function Get_Zoom (Self : Godot.Camera2D.Camera2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Zoom_Bind, "Camera2D", "get_zoom", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Zoom;

   Set_Custom_Viewport_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Viewport (Self : Godot.Camera2D.Camera2D; Viewport : Godot.Node.Node'Class) is
      Viewport_Argument : aliased constant System.Address := Godot.Handle (Viewport);
   begin
      Runtime.Call (Set_Custom_Viewport_Bind, "Camera2D", "set_custom_viewport", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address], System.Null_Address);
   end Set_Custom_Viewport;

   Get_Custom_Viewport_Bind : Runtime.Method_Cache;

   function Get_Custom_Viewport (Self : Godot.Camera2D.Camera2D) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Custom_Viewport_Bind, "Camera2D", "get_custom_viewport", 3160264692,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_Custom_Viewport;

   Set_Position_Smoothing_Speed_Bind : Runtime.Method_Cache;

   procedure Set_Position_Smoothing_Speed (Self : Godot.Camera2D.Camera2D; Position_Smoothing_Speed : Float) is
      Position_Smoothing_Speed_Argument : aliased constant Long_Float := Long_Float (Position_Smoothing_Speed);
   begin
      Runtime.Call (Set_Position_Smoothing_Speed_Bind, "Camera2D", "set_position_smoothing_speed", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Smoothing_Speed_Argument'Address], System.Null_Address);
   end Set_Position_Smoothing_Speed;

   Get_Position_Smoothing_Speed_Bind : Runtime.Method_Cache;

   function Get_Position_Smoothing_Speed (Self : Godot.Camera2D.Camera2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Position_Smoothing_Speed_Bind, "Camera2D", "get_position_smoothing_speed", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Position_Smoothing_Speed;

   Set_Position_Smoothing_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Position_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Position_Smoothing_Enabled_Bind, "Camera2D", "set_position_smoothing_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Position_Smoothing_Enabled;

   Is_Position_Smoothing_Enabled_Bind : Runtime.Method_Cache;

   function Is_Position_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Position_Smoothing_Enabled_Bind, "Camera2D", "is_position_smoothing_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Position_Smoothing_Enabled;

   Set_Rotation_Smoothing_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Rotation_Smoothing_Enabled_Bind, "Camera2D", "set_rotation_smoothing_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Rotation_Smoothing_Enabled;

   Is_Rotation_Smoothing_Enabled_Bind : Runtime.Method_Cache;

   function Is_Rotation_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Rotation_Smoothing_Enabled_Bind, "Camera2D", "is_rotation_smoothing_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Rotation_Smoothing_Enabled;

   Set_Rotation_Smoothing_Speed_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_Smoothing_Speed (Self : Godot.Camera2D.Camera2D; Speed : Float) is
      Speed_Argument : aliased constant Long_Float := Long_Float (Speed);
   begin
      Runtime.Call (Set_Rotation_Smoothing_Speed_Bind, "Camera2D", "set_rotation_smoothing_speed", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Speed_Argument'Address], System.Null_Address);
   end Set_Rotation_Smoothing_Speed;

   Get_Rotation_Smoothing_Speed_Bind : Runtime.Method_Cache;

   function Get_Rotation_Smoothing_Speed (Self : Godot.Camera2D.Camera2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Rotation_Smoothing_Speed_Bind, "Camera2D", "get_rotation_smoothing_speed", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Rotation_Smoothing_Speed;

   Force_Update_Scroll_Bind : Runtime.Method_Cache;

   procedure Force_Update_Scroll (Self : Godot.Camera2D.Camera2D) is
   begin
      Runtime.Call (Force_Update_Scroll_Bind, "Camera2D", "force_update_scroll", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Force_Update_Scroll;

   Reset_Smoothing_Bind : Runtime.Method_Cache;

   procedure Reset_Smoothing (Self : Godot.Camera2D.Camera2D) is
   begin
      Runtime.Call (Reset_Smoothing_Bind, "Camera2D", "reset_smoothing", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reset_Smoothing;

   Align_Bind : Runtime.Method_Cache;

   procedure Align (Self : Godot.Camera2D.Camera2D) is
   begin
      Runtime.Call (Align_Bind, "Camera2D", "align", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Align;

   Set_Screen_Drawing_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Screen_Drawing_Enabled (Self : Godot.Camera2D.Camera2D; Screen_Drawing_Enabled : Boolean) is
      Screen_Drawing_Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Screen_Drawing_Enabled);
   begin
      Runtime.Call (Set_Screen_Drawing_Enabled_Bind, "Camera2D", "set_screen_drawing_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Drawing_Enabled_Argument'Address], System.Null_Address);
   end Set_Screen_Drawing_Enabled;

   Is_Screen_Drawing_Enabled_Bind : Runtime.Method_Cache;

   function Is_Screen_Drawing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Screen_Drawing_Enabled_Bind, "Camera2D", "is_screen_drawing_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Screen_Drawing_Enabled;

   Set_Limit_Drawing_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Limit_Drawing_Enabled (Self : Godot.Camera2D.Camera2D; Limit_Drawing_Enabled : Boolean) is
      Limit_Drawing_Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Limit_Drawing_Enabled);
   begin
      Runtime.Call (Set_Limit_Drawing_Enabled_Bind, "Camera2D", "set_limit_drawing_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Limit_Drawing_Enabled_Argument'Address], System.Null_Address);
   end Set_Limit_Drawing_Enabled;

   Is_Limit_Drawing_Enabled_Bind : Runtime.Method_Cache;

   function Is_Limit_Drawing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Limit_Drawing_Enabled_Bind, "Camera2D", "is_limit_drawing_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Limit_Drawing_Enabled;

   Set_Margin_Drawing_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Margin_Drawing_Enabled (Self : Godot.Camera2D.Camera2D; Margin_Drawing_Enabled : Boolean) is
      Margin_Drawing_Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Margin_Drawing_Enabled);
   begin
      Runtime.Call (Set_Margin_Drawing_Enabled_Bind, "Camera2D", "set_margin_drawing_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Margin_Drawing_Enabled_Argument'Address], System.Null_Address);
   end Set_Margin_Drawing_Enabled;

   Is_Margin_Drawing_Enabled_Bind : Runtime.Method_Cache;

   function Is_Margin_Drawing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Margin_Drawing_Enabled_Bind, "Camera2D", "is_margin_drawing_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Margin_Drawing_Enabled;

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
      Draw_Callback :
        access procedure
          (Self : in out Extended) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.CanvasItem.Draw
          (Extended, Draw_Callback);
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
         Class := Registry.New_Class (Name, "Camera2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("Camera2D", Godot.Camera2D.Camera2D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Camera2D;
