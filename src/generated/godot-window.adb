--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
with Godot.DisplayServer;
with Godot.Font;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.StyleBox;
with Godot.Texture2D;
with Godot.Theme;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.Window;

package body Godot.Window is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Window.Window do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Window'Class is
   begin
      return Window'Class (Runtime.Construct_Object ("Window", Window'Tag));
   end Create;

   Set_Title_Bind : Runtime.Method_Cache;

   procedure Set_Title (Self : Godot.Window.Window; Title : Godot.GString) is
   begin
      Runtime.Call (Set_Title_Bind, "Window", "set_title", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Title.Value.Native'Address], System.Null_Address);
   end Set_Title;

   Get_Title_Bind : Runtime.Method_Cache;

   function Get_Title (Self : Godot.Window.Window) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Title_Bind, "Window", "get_title", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Title;

   Set_Initial_Position_Bind : Runtime.Method_Cache;

   procedure Set_Initial_Position (Self : Godot.Window.Window; Initial_Position : Godot.Window.WindowInitialPosition) is
      Initial_Position_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Window.WindowInitialPosition'Enum_Rep (Initial_Position);
   begin
      Runtime.Call (Set_Initial_Position_Bind, "Window", "set_initial_position", 4084468099,
         Runtime.Not_Null (Godot.Handle (Self)), [Initial_Position_Argument'Address], System.Null_Address);
   end Set_Initial_Position;

   Get_Initial_Position_Bind : Runtime.Method_Cache;

   function Get_Initial_Position (Self : Godot.Window.Window) return Godot.Window.WindowInitialPosition is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Initial_Position_Bind, "Window", "get_initial_position", 4294066647,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Window.WindowInitialPosition'Enum_Val (Result);
   end Get_Initial_Position;

   Set_Current_Screen_Bind : Runtime.Method_Cache;

   procedure Set_Current_Screen (Self : Godot.Window.Window; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Current_Screen_Bind, "Window", "set_current_screen", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Set_Current_Screen;

   Get_Current_Screen_Bind : Runtime.Method_Cache;

   function Get_Current_Screen (Self : Godot.Window.Window) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Current_Screen_Bind, "Window", "get_current_screen", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Current_Screen;

   Set_Position_Bind : Runtime.Method_Cache;

   procedure Set_Position (Self : Godot.Window.Window; Position : Godot.Vector2i) is
      Position_Argument : aliased constant Godot.Vector2i := Position;
   begin
      Runtime.Call (Set_Position_Bind, "Window", "set_position", 1130785943, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address], System.Null_Address);
   end Set_Position;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position (Self : Godot.Window.Window) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Position_Bind, "Window", "get_position", 3690982128, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Position;

   Move_To_Center_Bind : Runtime.Method_Cache;

   procedure Move_To_Center (Self : Godot.Window.Window) is
   begin
      Runtime.Call (Move_To_Center_Bind, "Window", "move_to_center", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Move_To_Center;

   Set_Size_Bind : Runtime.Method_Cache;

   procedure Set_Size (Self : Godot.Window.Window; Size : Godot.Vector2i) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Set_Size_Bind, "Window", "set_size", 1130785943, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address], System.Null_Address);
   end Set_Size;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.Window.Window) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Size_Bind, "Window", "get_size", 3690982128, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Size;

   Reset_Size_Bind : Runtime.Method_Cache;

   procedure Reset_Size (Self : Godot.Window.Window) is
   begin
      Runtime.Call (Reset_Size_Bind, "Window", "reset_size", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reset_Size;

   Get_Position_With_Decorations_Bind : Runtime.Method_Cache;

   function Get_Position_With_Decorations (Self : Godot.Window.Window) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Position_With_Decorations_Bind, "Window", "get_position_with_decorations", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Position_With_Decorations;

   Get_Size_With_Decorations_Bind : Runtime.Method_Cache;

   function Get_Size_With_Decorations (Self : Godot.Window.Window) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Size_With_Decorations_Bind, "Window", "get_size_with_decorations", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Size_With_Decorations;

   Set_Max_Size_Bind : Runtime.Method_Cache;

   procedure Set_Max_Size (Self : Godot.Window.Window; Max_Size : Godot.Vector2i) is
      Max_Size_Argument : aliased constant Godot.Vector2i := Max_Size;
   begin
      Runtime.Call (Set_Max_Size_Bind, "Window", "set_max_size", 1130785943, Runtime.Not_Null (Godot.Handle (Self)),
         [Max_Size_Argument'Address], System.Null_Address);
   end Set_Max_Size;

   Get_Max_Size_Bind : Runtime.Method_Cache;

   function Get_Max_Size (Self : Godot.Window.Window) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Max_Size_Bind, "Window", "get_max_size", 3690982128, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Max_Size;

   Set_Min_Size_Bind : Runtime.Method_Cache;

   procedure Set_Min_Size (Self : Godot.Window.Window; Min_Size : Godot.Vector2i) is
      Min_Size_Argument : aliased constant Godot.Vector2i := Min_Size;
   begin
      Runtime.Call (Set_Min_Size_Bind, "Window", "set_min_size", 1130785943, Runtime.Not_Null (Godot.Handle (Self)),
         [Min_Size_Argument'Address], System.Null_Address);
   end Set_Min_Size;

   Get_Min_Size_Bind : Runtime.Method_Cache;

   function Get_Min_Size (Self : Godot.Window.Window) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Min_Size_Bind, "Window", "get_min_size", 3690982128, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Min_Size;

   Set_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Mode (Self : Godot.Window.Window; Mode_Value : Godot.Window.Mode) is
      Mode_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Window.Mode'Enum_Rep (Mode_Value);
   begin
      Runtime.Call (Set_Mode_Bind, "Window", "set_mode", 3095236531, Runtime.Not_Null (Godot.Handle (Self)),
         [Mode_Value_Argument'Address], System.Null_Address);
   end Set_Mode;

   Get_Mode_Bind : Runtime.Method_Cache;

   function Get_Mode (Self : Godot.Window.Window) return Godot.Window.Mode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mode_Bind, "Window", "get_mode", 2566346114, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Window.Mode'Enum_Val (Result);
   end Get_Mode;

   Set_Flag_Bind : Runtime.Method_Cache;

   procedure Set_Flag
     (Self    : Godot.Window.Window;
      Flag    : Godot.Window.Flags;
      Enabled : Boolean) is
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.Window.Flags'Enum_Rep (Flag);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Flag_Bind, "Window", "set_flag", 3426449779, Runtime.Not_Null (Godot.Handle (Self)),
         [Flag_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Set_Flag;

   Get_Flag_Bind : Runtime.Method_Cache;

   function Get_Flag (Self : Godot.Window.Window; Flag : Godot.Window.Flags) return Boolean is
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.Window.Flags'Enum_Rep (Flag);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Flag_Bind, "Window", "get_flag", 3062752289, Runtime.Not_Null (Godot.Handle (Self)),
         [Flag_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Flag;

   Set_Hdr_Output_Requested_Bind : Runtime.Method_Cache;

   procedure Set_Hdr_Output_Requested (Self : Godot.Window.Window; Requested : Boolean) is
      Requested_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Requested);
   begin
      Runtime.Call (Set_Hdr_Output_Requested_Bind, "Window", "set_hdr_output_requested", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Requested_Argument'Address], System.Null_Address);
   end Set_Hdr_Output_Requested;

   Is_Hdr_Output_Requested_Bind : Runtime.Method_Cache;

   function Is_Hdr_Output_Requested (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Hdr_Output_Requested_Bind, "Window", "is_hdr_output_requested", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Hdr_Output_Requested;

   Get_Output_Max_Linear_Value_Bind : Runtime.Method_Cache;

   function Get_Output_Max_Linear_Value (Self : Godot.Window.Window) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Output_Max_Linear_Value_Bind, "Window", "get_output_max_linear_value", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Output_Max_Linear_Value;

   Set_Fullscreen_Shortcut_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Fullscreen_Shortcut_Enabled (Self : Godot.Window.Window; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Fullscreen_Shortcut_Enabled_Bind, "Window", "set_fullscreen_shortcut_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Fullscreen_Shortcut_Enabled;

   Is_Fullscreen_Shortcut_Enabled_Bind : Runtime.Method_Cache;

   function Is_Fullscreen_Shortcut_Enabled (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Fullscreen_Shortcut_Enabled_Bind, "Window", "is_fullscreen_shortcut_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Fullscreen_Shortcut_Enabled;

   Is_Maximize_Allowed_Bind : Runtime.Method_Cache;

   function Is_Maximize_Allowed (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Maximize_Allowed_Bind, "Window", "is_maximize_allowed", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Maximize_Allowed;

   Request_Attention_Bind : Runtime.Method_Cache;

   procedure Request_Attention (Self : Godot.Window.Window) is
   begin
      Runtime.Call (Request_Attention_Bind, "Window", "request_attention", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Request_Attention;

   Set_Taskbar_Progress_Value_Bind : Runtime.Method_Cache;

   procedure Set_Taskbar_Progress_Value (Self : Godot.Window.Window; Value : Float) is
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Set_Taskbar_Progress_Value_Bind, "Window", "set_taskbar_progress_value", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Value_Argument'Address], System.Null_Address);
   end Set_Taskbar_Progress_Value;

   Set_Taskbar_Progress_State_Bind : Runtime.Method_Cache;

   procedure Set_Taskbar_Progress_State (Self : Godot.Window.Window; State : Godot.DisplayServer.ProgressState) is
      State_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.ProgressState'Enum_Rep (State);
   begin
      Runtime.Call (Set_Taskbar_Progress_State_Bind, "Window", "set_taskbar_progress_state", 824071031,
         Runtime.Not_Null (Godot.Handle (Self)), [State_Argument'Address], System.Null_Address);
   end Set_Taskbar_Progress_State;

   Move_To_Foreground_Bind : Runtime.Method_Cache;

   procedure Move_To_Foreground (Self : Godot.Window.Window) is
   begin
      Runtime.Call (Move_To_Foreground_Bind, "Window", "move_to_foreground", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Move_To_Foreground;

   Set_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Visible (Self : Godot.Window.Window; Visible : Boolean) is
      Visible_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Visible);
   begin
      Runtime.Call (Set_Visible_Bind, "Window", "set_visible", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Visible_Argument'Address], System.Null_Address);
   end Set_Visible;

   Is_Visible_Bind : Runtime.Method_Cache;

   function Is_Visible (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Visible_Bind, "Window", "is_visible", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Visible;

   Hide_Bind : Runtime.Method_Cache;

   procedure Hide (Self : Godot.Window.Window) is
   begin
      Runtime.Call (Hide_Bind, "Window", "hide", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Hide;

   Show_Bind : Runtime.Method_Cache;

   procedure Show (Self : Godot.Window.Window) is
   begin
      Runtime.Call (Show_Bind, "Window", "show", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Show;

   Set_Transient_Bind : Runtime.Method_Cache;

   procedure Set_Transient (Self : Godot.Window.Window; Transient : Boolean) is
      Transient_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transient);
   begin
      Runtime.Call (Set_Transient_Bind, "Window", "set_transient", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Transient_Argument'Address], System.Null_Address);
   end Set_Transient;

   Is_Transient_Bind : Runtime.Method_Cache;

   function Is_Transient (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Transient_Bind, "Window", "is_transient", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Transient;

   Set_Transient_To_Focused_Bind : Runtime.Method_Cache;

   procedure Set_Transient_To_Focused (Self : Godot.Window.Window; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Transient_To_Focused_Bind, "Window", "set_transient_to_focused", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Transient_To_Focused;

   Is_Transient_To_Focused_Bind : Runtime.Method_Cache;

   function Is_Transient_To_Focused (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Transient_To_Focused_Bind, "Window", "is_transient_to_focused", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Transient_To_Focused;

   Set_Exclusive_Bind : Runtime.Method_Cache;

   procedure Set_Exclusive (Self : Godot.Window.Window; Exclusive : Boolean) is
      Exclusive_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exclusive);
   begin
      Runtime.Call (Set_Exclusive_Bind, "Window", "set_exclusive", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Exclusive_Argument'Address], System.Null_Address);
   end Set_Exclusive;

   Is_Exclusive_Bind : Runtime.Method_Cache;

   function Is_Exclusive (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Exclusive_Bind, "Window", "is_exclusive", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Exclusive;

   Set_Unparent_When_Invisible_Bind : Runtime.Method_Cache;

   procedure Set_Unparent_When_Invisible (Self : Godot.Window.Window; Unparent : Boolean) is
      Unparent_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Unparent);
   begin
      Runtime.Call (Set_Unparent_When_Invisible_Bind, "Window", "set_unparent_when_invisible", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Unparent_Argument'Address], System.Null_Address);
   end Set_Unparent_When_Invisible;

   Can_Draw_Bind : Runtime.Method_Cache;

   function Can_Draw (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Draw_Bind, "Window", "can_draw", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Can_Draw;

   Has_Focus_Bind : Runtime.Method_Cache;

   function Has_Focus (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Focus_Bind, "Window", "has_focus", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Focus;

   Grab_Focus_Bind : Runtime.Method_Cache;

   procedure Grab_Focus (Self : Godot.Window.Window) is
   begin
      Runtime.Call (Grab_Focus_Bind, "Window", "grab_focus", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Grab_Focus;

   Start_Drag_Bind : Runtime.Method_Cache;

   procedure Start_Drag (Self : Godot.Window.Window) is
   begin
      Runtime.Call (Start_Drag_Bind, "Window", "start_drag", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Start_Drag;

   Start_Resize_Bind : Runtime.Method_Cache;

   procedure Start_Resize (Self : Godot.Window.Window; Edge : Godot.DisplayServer.WindowResizeEdge) is
      Edge_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.WindowResizeEdge'Enum_Rep (Edge);
   begin
      Runtime.Call (Start_Resize_Bind, "Window", "start_resize", 122288853, Runtime.Not_Null (Godot.Handle (Self)),
         [Edge_Argument'Address], System.Null_Address);
   end Start_Resize;

   Set_Ime_Active_Bind : Runtime.Method_Cache;

   procedure Set_Ime_Active (Self : Godot.Window.Window; Active : Boolean) is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Set_Ime_Active_Bind, "Window", "set_ime_active", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Active_Argument'Address], System.Null_Address);
   end Set_Ime_Active;

   Set_Ime_Position_Bind : Runtime.Method_Cache;

   procedure Set_Ime_Position (Self : Godot.Window.Window; Position : Godot.Vector2i) is
      Position_Argument : aliased constant Godot.Vector2i := Position;
   begin
      Runtime.Call (Set_Ime_Position_Bind, "Window", "set_ime_position", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], System.Null_Address);
   end Set_Ime_Position;

   Set_Ime_Rect_Bind : Runtime.Method_Cache;

   procedure Set_Ime_Rect (Self : Godot.Window.Window; Rect : Godot.Rect2i) is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
   begin
      Runtime.Call (Set_Ime_Rect_Bind, "Window", "set_ime_rect", 1763793166, Runtime.Not_Null (Godot.Handle (Self)),
         [Rect_Argument'Address], System.Null_Address);
   end Set_Ime_Rect;

   Is_Embedded_Bind : Runtime.Method_Cache;

   function Is_Embedded (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Embedded_Bind, "Window", "is_embedded", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Embedded;

   Get_Contents_Minimum_Size_Bind : Runtime.Method_Cache;

   function Get_Contents_Minimum_Size (Self : Godot.Window.Window) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Contents_Minimum_Size_Bind, "Window", "get_contents_minimum_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Contents_Minimum_Size;

   Set_Force_Native_Bind : Runtime.Method_Cache;

   procedure Set_Force_Native (Self : Godot.Window.Window; Force_Native : Boolean) is
      Force_Native_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Force_Native);
   begin
      Runtime.Call (Set_Force_Native_Bind, "Window", "set_force_native", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Native_Argument'Address], System.Null_Address);
   end Set_Force_Native;

   Get_Force_Native_Bind : Runtime.Method_Cache;

   function Get_Force_Native (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Force_Native_Bind, "Window", "get_force_native", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Force_Native;

   Set_Content_Scale_Size_Bind : Runtime.Method_Cache;

   procedure Set_Content_Scale_Size (Self : Godot.Window.Window; Size : Godot.Vector2i) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Set_Content_Scale_Size_Bind, "Window", "set_content_scale_size", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Content_Scale_Size;

   Get_Content_Scale_Size_Bind : Runtime.Method_Cache;

   function Get_Content_Scale_Size (Self : Godot.Window.Window) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Content_Scale_Size_Bind, "Window", "get_content_scale_size", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Content_Scale_Size;

   Set_Content_Scale_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Content_Scale_Mode (Self : Godot.Window.Window; Mode : Godot.Window.ContentScaleMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Window.ContentScaleMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Content_Scale_Mode_Bind, "Window", "set_content_scale_mode", 2937716473,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Content_Scale_Mode;

   Get_Content_Scale_Mode_Bind : Runtime.Method_Cache;

   function Get_Content_Scale_Mode (Self : Godot.Window.Window) return Godot.Window.ContentScaleMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Content_Scale_Mode_Bind, "Window", "get_content_scale_mode", 161585230,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Window.ContentScaleMode'Enum_Val (Result);
   end Get_Content_Scale_Mode;

   Set_Content_Scale_Aspect_Bind : Runtime.Method_Cache;

   procedure Set_Content_Scale_Aspect (Self : Godot.Window.Window; Aspect : Godot.Window.ContentScaleAspect) is
      Aspect_Argument : aliased constant Interfaces.Integer_64 := Godot.Window.ContentScaleAspect'Enum_Rep (Aspect);
   begin
      Runtime.Call (Set_Content_Scale_Aspect_Bind, "Window", "set_content_scale_aspect", 2370399418,
         Runtime.Not_Null (Godot.Handle (Self)), [Aspect_Argument'Address], System.Null_Address);
   end Set_Content_Scale_Aspect;

   Get_Content_Scale_Aspect_Bind : Runtime.Method_Cache;

   function Get_Content_Scale_Aspect (Self : Godot.Window.Window) return Godot.Window.ContentScaleAspect is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Content_Scale_Aspect_Bind, "Window", "get_content_scale_aspect", 4158790715,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Window.ContentScaleAspect'Enum_Val (Result);
   end Get_Content_Scale_Aspect;

   Set_Content_Scale_Stretch_Bind : Runtime.Method_Cache;

   procedure Set_Content_Scale_Stretch (Self : Godot.Window.Window; Stretch : Godot.Window.ContentScaleStretch) is
      Stretch_Argument : aliased constant Interfaces.Integer_64 := Godot.Window.ContentScaleStretch'Enum_Rep (Stretch);
   begin
      Runtime.Call (Set_Content_Scale_Stretch_Bind, "Window", "set_content_scale_stretch", 349355940,
         Runtime.Not_Null (Godot.Handle (Self)), [Stretch_Argument'Address], System.Null_Address);
   end Set_Content_Scale_Stretch;

   Get_Content_Scale_Stretch_Bind : Runtime.Method_Cache;

   function Get_Content_Scale_Stretch (Self : Godot.Window.Window) return Godot.Window.ContentScaleStretch is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Content_Scale_Stretch_Bind, "Window", "get_content_scale_stretch", 536857316,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Window.ContentScaleStretch'Enum_Val (Result);
   end Get_Content_Scale_Stretch;

   Set_Nonclient_Area_Bind : Runtime.Method_Cache;

   procedure Set_Nonclient_Area (Self : Godot.Window.Window; Area : Godot.Rect2i) is
      Area_Argument : aliased constant Godot.Rect2i := Area;
   begin
      Runtime.Call (Set_Nonclient_Area_Bind, "Window", "set_nonclient_area", 1763793166,
         Runtime.Not_Null (Godot.Handle (Self)), [Area_Argument'Address], System.Null_Address);
   end Set_Nonclient_Area;

   Get_Nonclient_Area_Bind : Runtime.Method_Cache;

   function Get_Nonclient_Area (Self : Godot.Window.Window) return Godot.Rect2i is
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Get_Nonclient_Area_Bind, "Window", "get_nonclient_area", 410525958,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Nonclient_Area;

   Set_Keep_Title_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Keep_Title_Visible (Self : Godot.Window.Window; Title_Visible : Boolean) is
      Title_Visible_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Title_Visible);
   begin
      Runtime.Call (Set_Keep_Title_Visible_Bind, "Window", "set_keep_title_visible", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Title_Visible_Argument'Address], System.Null_Address);
   end Set_Keep_Title_Visible;

   Get_Keep_Title_Visible_Bind : Runtime.Method_Cache;

   function Get_Keep_Title_Visible (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Keep_Title_Visible_Bind, "Window", "get_keep_title_visible", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Keep_Title_Visible;

   Set_Content_Scale_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Content_Scale_Factor (Self : Godot.Window.Window; Factor : Float) is
      Factor_Argument : aliased constant Long_Float := Long_Float (Factor);
   begin
      Runtime.Call (Set_Content_Scale_Factor_Bind, "Window", "set_content_scale_factor", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Factor_Argument'Address], System.Null_Address);
   end Set_Content_Scale_Factor;

   Get_Content_Scale_Factor_Bind : Runtime.Method_Cache;

   function Get_Content_Scale_Factor (Self : Godot.Window.Window) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Content_Scale_Factor_Bind, "Window", "get_content_scale_factor", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Content_Scale_Factor;

   Set_Mouse_Passthrough_Polygon_Bind : Runtime.Method_Cache;

   procedure Set_Mouse_Passthrough_Polygon (Self : Godot.Window.Window; Polygon : Godot.PackedVector2Array) is
   begin
      Runtime.Call (Set_Mouse_Passthrough_Polygon_Bind, "Window", "set_mouse_passthrough_polygon", 1509147220,
         Runtime.Not_Null (Godot.Handle (Self)), [Polygon.Value.Native'Address], System.Null_Address);
   end Set_Mouse_Passthrough_Polygon;

   Get_Mouse_Passthrough_Polygon_Bind : Runtime.Method_Cache;

   function Get_Mouse_Passthrough_Polygon (Self : Godot.Window.Window) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Mouse_Passthrough_Polygon_Bind, "Window", "get_mouse_passthrough_polygon", 2961356807,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Mouse_Passthrough_Polygon;

   Set_Wrap_Controls_Bind : Runtime.Method_Cache;

   procedure Set_Wrap_Controls (Self : Godot.Window.Window; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Wrap_Controls_Bind, "Window", "set_wrap_controls", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Wrap_Controls;

   Is_Wrapping_Controls_Bind : Runtime.Method_Cache;

   function Is_Wrapping_Controls (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Wrapping_Controls_Bind, "Window", "is_wrapping_controls", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Wrapping_Controls;

   Child_Controls_Changed_Bind : Runtime.Method_Cache;

   procedure Child_Controls_Changed (Self : Godot.Window.Window) is
   begin
      Runtime.Call (Child_Controls_Changed_Bind, "Window", "child_controls_changed", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Child_Controls_Changed;

   Set_Theme_Bind : Runtime.Method_Cache;

   procedure Set_Theme (Self : Godot.Window.Window; Theme_Value : Godot.Theme.Theme'Class) is
      Theme_Value_Argument : aliased constant System.Address := Godot.Handle (Theme_Value);
   begin
      Runtime.Call (Set_Theme_Bind, "Window", "set_theme", 2326690814, Runtime.Not_Null (Godot.Handle (Self)),
         [Theme_Value_Argument'Address], System.Null_Address);
   end Set_Theme;

   Get_Theme_Bind : Runtime.Method_Cache;

   function Get_Theme (Self : Godot.Window.Window) return Godot.Theme.Theme'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Theme_Bind, "Window", "get_theme", 3846893731, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Theme.Theme'Class (Runtime.Wrap (Result, Godot.Theme.Theme'Tag, Owned => True));
   end Get_Theme;

   Set_Theme_Type_Variation_Bind : Runtime.Method_Cache;

   procedure Set_Theme_Type_Variation (Self : Godot.Window.Window; Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Set_Theme_Type_Variation_Bind, "Window", "set_theme_type_variation", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Theme_Type.Value.Native'Address], System.Null_Address);
   end Set_Theme_Type_Variation;

   Get_Theme_Type_Variation_Bind : Runtime.Method_Cache;

   function Get_Theme_Type_Variation (Self : Godot.Window.Window) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Theme_Type_Variation_Bind, "Window", "get_theme_type_variation", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Theme_Type_Variation;

   Begin_Bulk_Theme_Override_Bind : Runtime.Method_Cache;

   procedure Begin_Bulk_Theme_Override (Self : Godot.Window.Window) is
   begin
      Runtime.Call (Begin_Bulk_Theme_Override_Bind, "Window", "begin_bulk_theme_override", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Begin_Bulk_Theme_Override;

   End_Bulk_Theme_Override_Bind : Runtime.Method_Cache;

   procedure End_Bulk_Theme_Override (Self : Godot.Window.Window) is
   begin
      Runtime.Call (End_Bulk_Theme_Override_Bind, "Window", "end_bulk_theme_override", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end End_Bulk_Theme_Override;

   Add_Theme_Icon_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Icon_Override
     (Self    : Godot.Window.Window;
      Name    : Godot.StringName;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Add_Theme_Icon_Override_Bind, "Window", "add_theme_icon_override", 1373065600,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Texture_Argument'Address],
         System.Null_Address);
   end Add_Theme_Icon_Override;

   Add_Theme_Stylebox_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Stylebox_Override
     (Self           : Godot.Window.Window;
      Name           : Godot.StringName;
      Stylebox_Value : Godot.StyleBox.StyleBox'Class) is
      Stylebox_Value_Argument : aliased constant System.Address := Godot.Handle (Stylebox_Value);
   begin
      Runtime.Call (Add_Theme_Stylebox_Override_Bind, "Window", "add_theme_stylebox_override", 4188838905,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Stylebox_Value_Argument'Address],
         System.Null_Address);
   end Add_Theme_Stylebox_Override;

   Add_Theme_Font_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Font_Override
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Font_Value : Godot.Font.Font'Class) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
   begin
      Runtime.Call (Add_Theme_Font_Override_Bind, "Window", "add_theme_font_override", 3518018674,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Font_Value_Argument'Address],
         System.Null_Address);
   end Add_Theme_Font_Override;

   Add_Theme_Font_Size_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Font_Size_Override
     (Self      : Godot.Window.Window;
      Name      : Godot.StringName;
      Font_Size : Integer) is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
   begin
      Runtime.Call (Add_Theme_Font_Size_Override_Bind, "Window", "add_theme_font_size_override", 2415702435,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Font_Size_Argument'Address],
         System.Null_Address);
   end Add_Theme_Font_Size_Override;

   Add_Theme_Color_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Color_Override
     (Self        : Godot.Window.Window;
      Name        : Godot.StringName;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Add_Theme_Color_Override_Bind, "Window", "add_theme_color_override", 4260178595,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Add_Theme_Color_Override;

   Add_Theme_Constant_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Constant_Override
     (Self           : Godot.Window.Window;
      Name           : Godot.StringName;
      Constant_Value : Integer) is
      Constant_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Constant_Value);
   begin
      Runtime.Call (Add_Theme_Constant_Override_Bind, "Window", "add_theme_constant_override", 2415702435,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Constant_Value_Argument'Address],
         System.Null_Address);
   end Add_Theme_Constant_Override;

   Add_Theme_Sound_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Sound_Override
     (Self  : Godot.Window.Window;
      Name  : Godot.StringName;
      Sound : Godot.AudioStream.AudioStream'Class) is
      Sound_Argument : aliased constant System.Address := Godot.Handle (Sound);
   begin
      Runtime.Call (Add_Theme_Sound_Override_Bind, "Window", "add_theme_sound_override", 3407455952,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Sound_Argument'Address],
         System.Null_Address);
   end Add_Theme_Sound_Override;

   Remove_Theme_Icon_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Icon_Override (Self : Godot.Window.Window; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Icon_Override_Bind, "Window", "remove_theme_icon_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Icon_Override;

   Remove_Theme_Stylebox_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Stylebox_Override (Self : Godot.Window.Window; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Stylebox_Override_Bind, "Window", "remove_theme_stylebox_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Stylebox_Override;

   Remove_Theme_Font_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Font_Override (Self : Godot.Window.Window; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Font_Override_Bind, "Window", "remove_theme_font_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Font_Override;

   Remove_Theme_Font_Size_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Font_Size_Override (Self : Godot.Window.Window; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Font_Size_Override_Bind, "Window", "remove_theme_font_size_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Font_Size_Override;

   Remove_Theme_Color_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Color_Override (Self : Godot.Window.Window; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Color_Override_Bind, "Window", "remove_theme_color_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Color_Override;

   Remove_Theme_Constant_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Constant_Override (Self : Godot.Window.Window; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Constant_Override_Bind, "Window", "remove_theme_constant_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Constant_Override;

   Remove_Theme_Sound_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Sound_Override (Self : Godot.Window.Window; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Sound_Override_Bind, "Window", "remove_theme_sound_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Sound_Override;

   Get_Theme_Icon_Bind : Runtime.Method_Cache;

   function Get_Theme_Icon
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Theme_Icon_Bind, "Window", "get_theme_icon", 3163973443,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Theme_Icon;

   Get_Theme_Stylebox_Bind : Runtime.Method_Cache;

   function Get_Theme_Stylebox
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.StyleBox.StyleBox'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Theme_Stylebox_Bind, "Window", "get_theme_stylebox", 604739069,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Godot.StyleBox.StyleBox'Class (Runtime.Wrap (Result, Godot.StyleBox.StyleBox'Tag, Owned => True));
   end Get_Theme_Stylebox;

   Get_Theme_Font_Bind : Runtime.Method_Cache;

   function Get_Theme_Font
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Font.Font'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Theme_Font_Bind, "Window", "get_theme_font", 2826986490,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Godot.Font.Font'Class (Runtime.Wrap (Result, Godot.Font.Font'Tag, Owned => True));
   end Get_Theme_Font;

   Get_Theme_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Theme_Font_Size
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Theme_Font_Size_Bind, "Window", "get_theme_font_size", 1327056374,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Integer (Result);
   end Get_Theme_Font_Size;

   Get_Theme_Color_Bind : Runtime.Method_Cache;

   function Get_Theme_Color
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Theme_Color_Bind, "Window", "get_theme_color", 2798751242,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result;
   end Get_Theme_Color;

   Get_Theme_Constant_Bind : Runtime.Method_Cache;

   function Get_Theme_Constant
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Theme_Constant_Bind, "Window", "get_theme_constant", 1327056374,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Integer (Result);
   end Get_Theme_Constant;

   Get_Theme_Sound_Bind : Runtime.Method_Cache;

   function Get_Theme_Sound
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.AudioStream.AudioStream'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Theme_Sound_Bind, "Window", "get_theme_sound", 1579966710,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Godot.AudioStream.AudioStream'Class (Runtime.Wrap (Result, Godot.AudioStream.AudioStream'Tag,
         Owned => True));
   end Get_Theme_Sound;

   Has_Theme_Icon_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Icon_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Icon_Override_Bind, "Window", "has_theme_icon_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Icon_Override;

   Has_Theme_Stylebox_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Stylebox_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Stylebox_Override_Bind, "Window", "has_theme_stylebox_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Stylebox_Override;

   Has_Theme_Font_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Font_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Font_Override_Bind, "Window", "has_theme_font_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Font_Override;

   Has_Theme_Font_Size_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Font_Size_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Font_Size_Override_Bind, "Window", "has_theme_font_size_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Font_Size_Override;

   Has_Theme_Color_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Color_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Color_Override_Bind, "Window", "has_theme_color_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Color_Override;

   Has_Theme_Constant_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Constant_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Constant_Override_Bind, "Window", "has_theme_constant_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Constant_Override;

   Has_Theme_Sound_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Sound_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Sound_Override_Bind, "Window", "has_theme_sound_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Sound_Override;

   Has_Theme_Icon_Bind : Runtime.Method_Cache;

   function Has_Theme_Icon
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Icon_Bind, "Window", "has_theme_icon", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Icon;

   Has_Theme_Stylebox_Bind : Runtime.Method_Cache;

   function Has_Theme_Stylebox
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Stylebox_Bind, "Window", "has_theme_stylebox", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Stylebox;

   Has_Theme_Font_Bind : Runtime.Method_Cache;

   function Has_Theme_Font
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Font_Bind, "Window", "has_theme_font", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Font;

   Has_Theme_Font_Size_Bind : Runtime.Method_Cache;

   function Has_Theme_Font_Size
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Font_Size_Bind, "Window", "has_theme_font_size", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Font_Size;

   Has_Theme_Color_Bind : Runtime.Method_Cache;

   function Has_Theme_Color
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Color_Bind, "Window", "has_theme_color", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Color;

   Has_Theme_Constant_Bind : Runtime.Method_Cache;

   function Has_Theme_Constant
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Constant_Bind, "Window", "has_theme_constant", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Constant;

   Has_Theme_Sound_Bind : Runtime.Method_Cache;

   function Has_Theme_Sound
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Sound_Bind, "Window", "has_theme_sound", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Sound;

   Get_Theme_Default_Base_Scale_Bind : Runtime.Method_Cache;

   function Get_Theme_Default_Base_Scale (Self : Godot.Window.Window) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Theme_Default_Base_Scale_Bind, "Window", "get_theme_default_base_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Theme_Default_Base_Scale;

   Get_Theme_Default_Font_Bind : Runtime.Method_Cache;

   function Get_Theme_Default_Font (Self : Godot.Window.Window) return Godot.Font.Font'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Theme_Default_Font_Bind, "Window", "get_theme_default_font", 3229501585,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Font.Font'Class (Runtime.Wrap (Result, Godot.Font.Font'Tag, Owned => True));
   end Get_Theme_Default_Font;

   Get_Theme_Default_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Theme_Default_Font_Size (Self : Godot.Window.Window) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Theme_Default_Font_Size_Bind, "Window", "get_theme_default_font_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Theme_Default_Font_Size;

   Get_Window_Id_Bind : Runtime.Method_Cache;

   function Get_Window_Id (Self : Godot.Window.Window) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Window_Id_Bind, "Window", "get_window_id", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Window_Id;

   Set_Accessibility_Name_Bind : Runtime.Method_Cache;

   procedure Set_Accessibility_Name (Self : Godot.Window.Window; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Accessibility_Name_Bind, "Window", "set_accessibility_name", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Accessibility_Name;

   Get_Accessibility_Name_Bind : Runtime.Method_Cache;

   function Get_Accessibility_Name (Self : Godot.Window.Window) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Accessibility_Name_Bind, "Window", "get_accessibility_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Accessibility_Name;

   Set_Accessibility_Description_Bind : Runtime.Method_Cache;

   procedure Set_Accessibility_Description (Self : Godot.Window.Window; Description : Godot.GString) is
   begin
      Runtime.Call (Set_Accessibility_Description_Bind, "Window", "set_accessibility_description", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Description.Value.Native'Address], System.Null_Address);
   end Set_Accessibility_Description;

   Get_Accessibility_Description_Bind : Runtime.Method_Cache;

   function Get_Accessibility_Description (Self : Godot.Window.Window) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Accessibility_Description_Bind, "Window", "get_accessibility_description", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Accessibility_Description;

   Get_Focused_Window_Bind : Runtime.Method_Cache;

   function Get_Focused_Window return Godot.Window.Window'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Focused_Window_Bind, "Window", "get_focused_window", 1835468782, System.Null_Address,
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Window.Window'Class (Runtime.Wrap (Result, Godot.Window.Window'Tag, Owned => False));
   end Get_Focused_Window;

   Set_Layout_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Layout_Direction (Self : Godot.Window.Window; Direction : Godot.Window.LayoutDirection) is
      Direction_Argument : aliased constant Interfaces.Integer_64 := Godot.Window.LayoutDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_Layout_Direction_Bind, "Window", "set_layout_direction", 3094704184,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Argument'Address], System.Null_Address);
   end Set_Layout_Direction;

   Get_Layout_Direction_Bind : Runtime.Method_Cache;

   function Get_Layout_Direction (Self : Godot.Window.Window) return Godot.Window.LayoutDirection is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Layout_Direction_Bind, "Window", "get_layout_direction", 3909617982,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Window.LayoutDirection'Enum_Val (Result);
   end Get_Layout_Direction;

   Is_Layout_Rtl_Bind : Runtime.Method_Cache;

   function Is_Layout_Rtl (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Layout_Rtl_Bind, "Window", "is_layout_rtl", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Layout_Rtl;

   Set_Auto_Translate_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Translate (Self : Godot.Window.Window; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Auto_Translate_Bind, "Window", "set_auto_translate", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Auto_Translate;

   Is_Auto_Translating_Bind : Runtime.Method_Cache;

   function Is_Auto_Translating (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Auto_Translating_Bind, "Window", "is_auto_translating", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Auto_Translating;

   Set_Use_Font_Oversampling_Bind : Runtime.Method_Cache;

   procedure Set_Use_Font_Oversampling (Self : Godot.Window.Window; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Font_Oversampling_Bind, "Window", "set_use_font_oversampling", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Font_Oversampling;

   Is_Using_Font_Oversampling_Bind : Runtime.Method_Cache;

   function Is_Using_Font_Oversampling (Self : Godot.Window.Window) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Font_Oversampling_Bind, "Window", "is_using_font_oversampling", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Font_Oversampling;

   Popup_Bind : Runtime.Method_Cache;

   procedure Popup (Self : Godot.Window.Window; Rect : Godot.Rect2i := Godot.Rect2i'((0, 0), (0, 0))) is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
   begin
      Runtime.Call (Popup_Bind, "Window", "popup", 1680304321, Runtime.Not_Null (Godot.Handle (Self)),
         [Rect_Argument'Address], System.Null_Address);
   end Popup;

   Popup_On_Parent_Bind : Runtime.Method_Cache;

   procedure Popup_On_Parent (Self : Godot.Window.Window; Parent_Rect : Godot.Rect2i) is
      Parent_Rect_Argument : aliased constant Godot.Rect2i := Parent_Rect;
   begin
      Runtime.Call (Popup_On_Parent_Bind, "Window", "popup_on_parent", 1763793166,
         Runtime.Not_Null (Godot.Handle (Self)), [Parent_Rect_Argument'Address], System.Null_Address);
   end Popup_On_Parent;

   Popup_Centered_Bind : Runtime.Method_Cache;

   procedure Popup_Centered (Self : Godot.Window.Window; Minsize : Godot.Vector2i := Godot.Vector2i'(0, 0)) is
      Minsize_Argument : aliased constant Godot.Vector2i := Minsize;
   begin
      Runtime.Call (Popup_Centered_Bind, "Window", "popup_centered", 3447975422,
         Runtime.Not_Null (Godot.Handle (Self)), [Minsize_Argument'Address], System.Null_Address);
   end Popup_Centered;

   Popup_Centered_Ratio_Bind : Runtime.Method_Cache;

   procedure Popup_Centered_Ratio (Self : Godot.Window.Window; Ratio : Float := 0.8) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Popup_Centered_Ratio_Bind, "Window", "popup_centered_ratio", 1014814997,
         Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Popup_Centered_Ratio;

   Popup_Centered_Clamped_Bind : Runtime.Method_Cache;

   procedure Popup_Centered_Clamped
     (Self           : Godot.Window.Window;
      Minsize        : Godot.Vector2i := Godot.Vector2i'(0, 0);
      Fallback_Ratio : Float := 0.75) is
      Minsize_Argument : aliased constant Godot.Vector2i := Minsize;
      Fallback_Ratio_Argument : aliased constant Long_Float := Long_Float (Fallback_Ratio);
   begin
      Runtime.Call (Popup_Centered_Clamped_Bind, "Window", "popup_centered_clamped", 2613752477,
         Runtime.Not_Null (Godot.Handle (Self)), [Minsize_Argument'Address, Fallback_Ratio_Argument'Address],
         System.Null_Address);
   end Popup_Centered_Clamped;

   Popup_Exclusive_Bind : Runtime.Method_Cache;

   procedure Popup_Exclusive
     (Self      : Godot.Window.Window;
      From_Node : Godot.Node.Node'Class;
      Rect      : Godot.Rect2i := Godot.Rect2i'((0, 0), (0, 0))) is
      From_Node_Argument : aliased constant System.Address := Godot.Handle (From_Node);
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
   begin
      Runtime.Call (Popup_Exclusive_Bind, "Window", "popup_exclusive", 2134721627,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node_Argument'Address, Rect_Argument'Address],
         System.Null_Address);
   end Popup_Exclusive;

   Popup_Exclusive_On_Parent_Bind : Runtime.Method_Cache;

   procedure Popup_Exclusive_On_Parent
     (Self        : Godot.Window.Window;
      From_Node   : Godot.Node.Node'Class;
      Parent_Rect : Godot.Rect2i) is
      From_Node_Argument : aliased constant System.Address := Godot.Handle (From_Node);
      Parent_Rect_Argument : aliased constant Godot.Rect2i := Parent_Rect;
   begin
      Runtime.Call (Popup_Exclusive_On_Parent_Bind, "Window", "popup_exclusive_on_parent", 2344671043,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node_Argument'Address, Parent_Rect_Argument'Address],
         System.Null_Address);
   end Popup_Exclusive_On_Parent;

   Popup_Exclusive_Centered_Bind : Runtime.Method_Cache;

   procedure Popup_Exclusive_Centered
     (Self      : Godot.Window.Window;
      From_Node : Godot.Node.Node'Class;
      Minsize   : Godot.Vector2i := Godot.Vector2i'(0, 0)) is
      From_Node_Argument : aliased constant System.Address := Godot.Handle (From_Node);
      Minsize_Argument : aliased constant Godot.Vector2i := Minsize;
   begin
      Runtime.Call (Popup_Exclusive_Centered_Bind, "Window", "popup_exclusive_centered", 3357594017,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node_Argument'Address, Minsize_Argument'Address],
         System.Null_Address);
   end Popup_Exclusive_Centered;

   Popup_Exclusive_Centered_Ratio_Bind : Runtime.Method_Cache;

   procedure Popup_Exclusive_Centered_Ratio
     (Self      : Godot.Window.Window;
      From_Node : Godot.Node.Node'Class;
      Ratio     : Float := 0.8) is
      From_Node_Argument : aliased constant System.Address := Godot.Handle (From_Node);
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Popup_Exclusive_Centered_Ratio_Bind, "Window", "popup_exclusive_centered_ratio", 2284776287,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node_Argument'Address, Ratio_Argument'Address],
         System.Null_Address);
   end Popup_Exclusive_Centered_Ratio;

   Popup_Exclusive_Centered_Clamped_Bind : Runtime.Method_Cache;

   procedure Popup_Exclusive_Centered_Clamped
     (Self           : Godot.Window.Window;
      From_Node      : Godot.Node.Node'Class;
      Minsize        : Godot.Vector2i := Godot.Vector2i'(0, 0);
      Fallback_Ratio : Float := 0.75) is
      From_Node_Argument : aliased constant System.Address := Godot.Handle (From_Node);
      Minsize_Argument : aliased constant Godot.Vector2i := Minsize;
      Fallback_Ratio_Argument : aliased constant Long_Float := Long_Float (Fallback_Ratio);
   begin
      Runtime.Call (Popup_Exclusive_Centered_Clamped_Bind, "Window", "popup_exclusive_centered_clamped", 2612708785,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node_Argument'Address, Minsize_Argument'Address,
         Fallback_Ratio_Argument'Address], System.Null_Address);
   end Popup_Exclusive_Centered_Clamped;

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
      Get_Contents_Minimum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Contents_Minimum_Size;
      procedure Get_Contents_Minimum_Size_Thunk
        is new Godot.Virtuals.Window.Get_Contents_Minimum_Size
          (Extended, Get_Contents_Minimum_Size_Callback);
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
         Class := Registry.New_Class (Name, "Window", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Contents_Minimum_Size /= null then
            Registry.Add_Virtual (Class, "_get_contents_minimum_size",
              Get_Contents_Minimum_Size_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("Window", Godot.Window.Window'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Window;
