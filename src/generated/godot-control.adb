--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AccessibilityServer;
with Godot.AudioStream;
with Godot.Font;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.StyleBox;
with Godot.Texture2D;
with Godot.Theme;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Control;
with Godot.Virtuals.Node;

package body Godot.Control is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Control.Control do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Control'Class is
   begin
      return Control'Class (Runtime.Construct_Object ("Control", Control'Tag));
   end Create;

   Accept_Event_Bind : Runtime.Method_Cache;

   procedure Accept_Event (Self : Godot.Control.Control) is
   begin
      Runtime.Call (Accept_Event_Bind, "Control", "accept_event", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Accept_Event;

   Get_Maximum_Size_Bind : Runtime.Method_Cache;

   function Get_Maximum_Size (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Maximum_Size_Bind, "Control", "get_maximum_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Maximum_Size;

   Get_Combined_Maximum_Size_Bind : Runtime.Method_Cache;

   function Get_Combined_Maximum_Size (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Combined_Maximum_Size_Bind, "Control", "get_combined_maximum_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Combined_Maximum_Size;

   Get_Minimum_Size_Bind : Runtime.Method_Cache;

   function Get_Minimum_Size (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Minimum_Size_Bind, "Control", "get_minimum_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Minimum_Size;

   Get_Combined_Minimum_Size_Bind : Runtime.Method_Cache;

   function Get_Combined_Minimum_Size (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Combined_Minimum_Size_Bind, "Control", "get_combined_minimum_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Combined_Minimum_Size;

   Set_Propagate_Maximum_Size_Bind : Runtime.Method_Cache;

   procedure Set_Propagate_Maximum_Size (Self : Godot.Control.Control; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Propagate_Maximum_Size_Bind, "Control", "set_propagate_maximum_size", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Propagate_Maximum_Size;

   Is_Propagating_Maximum_Size_Bind : Runtime.Method_Cache;

   function Is_Propagating_Maximum_Size (Self : Godot.Control.Control) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Propagating_Maximum_Size_Bind, "Control", "is_propagating_maximum_size", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Propagating_Maximum_Size;

   Get_Bound_Minimum_Size_Bind : Runtime.Method_Cache;

   function Get_Bound_Minimum_Size (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Bound_Minimum_Size_Bind, "Control", "get_bound_minimum_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Bound_Minimum_Size;

   Set_Anchors_Preset_Bind : Runtime.Method_Cache;

   procedure Set_Anchors_Preset
     (Self         : Godot.Control.Control;
      Preset       : Godot.Control.LayoutPreset;
      Keep_Offsets : Boolean := False) is
      Preset_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.LayoutPreset'Enum_Rep (Preset);
      Keep_Offsets_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Offsets);
   begin
      Runtime.Call (Set_Anchors_Preset_Bind, "Control", "set_anchors_preset", 509135270,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Keep_Offsets_Argument'Address],
         System.Null_Address);
   end Set_Anchors_Preset;

   Set_Offsets_Preset_Bind : Runtime.Method_Cache;

   procedure Set_Offsets_Preset
     (Self        : Godot.Control.Control;
      Preset      : Godot.Control.LayoutPreset;
      Resize_Mode : Godot.Control.LayoutPresetMode := Godot.Control.PRESET_MODE_MINSIZE;
      Margin      : Integer := 0) is
      Preset_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.LayoutPreset'Enum_Rep (Preset);
      Resize_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Control.LayoutPresetMode'Enum_Rep (Resize_Mode);
      Margin_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Margin);
   begin
      Runtime.Call (Set_Offsets_Preset_Bind, "Control", "set_offsets_preset", 3724524307,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Resize_Mode_Argument'Address,
         Margin_Argument'Address], System.Null_Address);
   end Set_Offsets_Preset;

   Set_Anchors_And_Offsets_Preset_Bind : Runtime.Method_Cache;

   procedure Set_Anchors_And_Offsets_Preset
     (Self        : Godot.Control.Control;
      Preset      : Godot.Control.LayoutPreset;
      Resize_Mode : Godot.Control.LayoutPresetMode := Godot.Control.PRESET_MODE_MINSIZE;
      Margin      : Integer := 0) is
      Preset_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.LayoutPreset'Enum_Rep (Preset);
      Resize_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Control.LayoutPresetMode'Enum_Rep (Resize_Mode);
      Margin_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Margin);
   begin
      Runtime.Call (Set_Anchors_And_Offsets_Preset_Bind, "Control", "set_anchors_and_offsets_preset", 3724524307,
         Runtime.Not_Null (Godot.Handle (Self)), [Preset_Argument'Address, Resize_Mode_Argument'Address,
         Margin_Argument'Address], System.Null_Address);
   end Set_Anchors_And_Offsets_Preset;

   Set_Anchor_Bind : Runtime.Method_Cache;

   procedure Set_Anchor
     (Self                 : Godot.Control.Control;
      Side_Value           : Godot.Global_Scope.Side;
      Anchor               : Float;
      Keep_Offset          : Boolean := False;
      Push_Opposite_Anchor : Boolean := True) is
      Side_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Side_Value);
      Anchor_Argument : aliased constant Long_Float := Long_Float (Anchor);
      Keep_Offset_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Offset);
      Push_Opposite_Anchor_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Push_Opposite_Anchor);
   begin
      Runtime.Call (Set_Anchor_Bind, "Control", "set_anchor", 2302782885, Runtime.Not_Null (Godot.Handle (Self)),
         [Side_Value_Argument'Address, Anchor_Argument'Address, Keep_Offset_Argument'Address,
         Push_Opposite_Anchor_Argument'Address], System.Null_Address);
   end Set_Anchor;

   Get_Anchor_Bind : Runtime.Method_Cache;

   function Get_Anchor (Self : Godot.Control.Control; Side_Value : Godot.Global_Scope.Side) return Float is
      Side_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Side_Value);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Anchor_Bind, "Control", "get_anchor", 2869120046, Runtime.Not_Null (Godot.Handle (Self)),
         [Side_Value_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Anchor;

   Set_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Offset
     (Self       : Godot.Control.Control;
      Side_Value : Godot.Global_Scope.Side;
      Offset     : Float) is
      Side_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Side_Value);
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Set_Offset_Bind, "Control", "set_offset", 4290182280, Runtime.Not_Null (Godot.Handle (Self)),
         [Side_Value_Argument'Address, Offset_Argument'Address], System.Null_Address);
   end Set_Offset;

   Get_Offset_Bind : Runtime.Method_Cache;

   function Get_Offset (Self : Godot.Control.Control; Offset : Godot.Global_Scope.Side) return Float is
      Offset_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Offset);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Offset_Bind, "Control", "get_offset", 2869120046, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Offset;

   Set_Anchor_And_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Anchor_And_Offset
     (Self                 : Godot.Control.Control;
      Side_Value           : Godot.Global_Scope.Side;
      Anchor               : Float;
      Offset               : Float;
      Push_Opposite_Anchor : Boolean := False) is
      Side_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Side_Value);
      Anchor_Argument : aliased constant Long_Float := Long_Float (Anchor);
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
      Push_Opposite_Anchor_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Push_Opposite_Anchor);
   begin
      Runtime.Call (Set_Anchor_And_Offset_Bind, "Control", "set_anchor_and_offset", 4031722181,
         Runtime.Not_Null (Godot.Handle (Self)), [Side_Value_Argument'Address, Anchor_Argument'Address,
         Offset_Argument'Address, Push_Opposite_Anchor_Argument'Address], System.Null_Address);
   end Set_Anchor_And_Offset;

   Set_Begin_Bind : Runtime.Method_Cache;

   procedure Set_Begin (Self : Godot.Control.Control; Position : Godot.Vector2) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Set_Begin_Bind, "Control", "set_begin", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address], System.Null_Address);
   end Set_Begin;

   Set_End_Bind : Runtime.Method_Cache;

   procedure Set_End (Self : Godot.Control.Control; Position : Godot.Vector2) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Set_End_Bind, "Control", "set_end", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address], System.Null_Address);
   end Set_End;

   Set_Position_Bind : Runtime.Method_Cache;

   procedure Set_Position
     (Self         : Godot.Control.Control;
      Position     : Godot.Vector2;
      Keep_Offsets : Boolean := False) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Keep_Offsets_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Offsets);
   begin
      Runtime.Call (Set_Position_Bind, "Control", "set_position", 2436320129, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address, Keep_Offsets_Argument'Address], System.Null_Address);
   end Set_Position;

   Set_Size_Bind : Runtime.Method_Cache;

   procedure Set_Size
     (Self         : Godot.Control.Control;
      Size         : Godot.Vector2;
      Keep_Offsets : Boolean := False) is
      Size_Argument : aliased constant Godot.Vector2 := Size;
      Keep_Offsets_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Offsets);
   begin
      Runtime.Call (Set_Size_Bind, "Control", "set_size", 2436320129, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address, Keep_Offsets_Argument'Address], System.Null_Address);
   end Set_Size;

   Reset_Size_Bind : Runtime.Method_Cache;

   procedure Reset_Size (Self : Godot.Control.Control) is
   begin
      Runtime.Call (Reset_Size_Bind, "Control", "reset_size", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reset_Size;

   Set_Custom_Maximum_Size_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Maximum_Size (Self : Godot.Control.Control; Size : Godot.Vector2) is
      Size_Argument : aliased constant Godot.Vector2 := Size;
   begin
      Runtime.Call (Set_Custom_Maximum_Size_Bind, "Control", "set_custom_maximum_size", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Custom_Maximum_Size;

   Set_Custom_Minimum_Size_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Minimum_Size (Self : Godot.Control.Control; Size : Godot.Vector2) is
      Size_Argument : aliased constant Godot.Vector2 := Size;
   begin
      Runtime.Call (Set_Custom_Minimum_Size_Bind, "Control", "set_custom_minimum_size", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Custom_Minimum_Size;

   Set_Global_Position_Bind : Runtime.Method_Cache;

   procedure Set_Global_Position
     (Self         : Godot.Control.Control;
      Position     : Godot.Vector2;
      Keep_Offsets : Boolean := False) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Keep_Offsets_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Offsets);
   begin
      Runtime.Call (Set_Global_Position_Bind, "Control", "set_global_position", 2436320129,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address, Keep_Offsets_Argument'Address],
         System.Null_Address);
   end Set_Global_Position;

   Set_Rotation_Bind : Runtime.Method_Cache;

   procedure Set_Rotation (Self : Godot.Control.Control; Radians : Float) is
      Radians_Argument : aliased constant Long_Float := Long_Float (Radians);
   begin
      Runtime.Call (Set_Rotation_Bind, "Control", "set_rotation", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Radians_Argument'Address], System.Null_Address);
   end Set_Rotation;

   Set_Rotation_Degrees_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_Degrees (Self : Godot.Control.Control; Degrees : Float) is
      Degrees_Argument : aliased constant Long_Float := Long_Float (Degrees);
   begin
      Runtime.Call (Set_Rotation_Degrees_Bind, "Control", "set_rotation_degrees", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Degrees_Argument'Address], System.Null_Address);
   end Set_Rotation_Degrees;

   Set_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Scale (Self : Godot.Control.Control; Scale : Godot.Vector2) is
      Scale_Argument : aliased constant Godot.Vector2 := Scale;
   begin
      Runtime.Call (Set_Scale_Bind, "Control", "set_scale", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Scale_Argument'Address], System.Null_Address);
   end Set_Scale;

   Set_Pivot_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Pivot_Offset (Self : Godot.Control.Control; Pivot_Offset : Godot.Vector2) is
      Pivot_Offset_Argument : aliased constant Godot.Vector2 := Pivot_Offset;
   begin
      Runtime.Call (Set_Pivot_Offset_Bind, "Control", "set_pivot_offset", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Pivot_Offset_Argument'Address], System.Null_Address);
   end Set_Pivot_Offset;

   Set_Pivot_Offset_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Pivot_Offset_Ratio (Self : Godot.Control.Control; Ratio : Godot.Vector2) is
      Ratio_Argument : aliased constant Godot.Vector2 := Ratio;
   begin
      Runtime.Call (Set_Pivot_Offset_Ratio_Bind, "Control", "set_pivot_offset_ratio", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Set_Pivot_Offset_Ratio;

   Get_Begin_Bind : Runtime.Method_Cache;

   function Get_Begin (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Begin_Bind, "Control", "get_begin", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Begin;

   Get_End_Bind : Runtime.Method_Cache;

   function Get_End (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_End_Bind, "Control", "get_end", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_End;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Position_Bind, "Control", "get_position", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Position;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Size_Bind, "Control", "get_size", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Size;

   Get_Rotation_Bind : Runtime.Method_Cache;

   function Get_Rotation (Self : Godot.Control.Control) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Rotation_Bind, "Control", "get_rotation", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Rotation;

   Get_Rotation_Degrees_Bind : Runtime.Method_Cache;

   function Get_Rotation_Degrees (Self : Godot.Control.Control) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Rotation_Degrees_Bind, "Control", "get_rotation_degrees", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Rotation_Degrees;

   Get_Scale_Bind : Runtime.Method_Cache;

   function Get_Scale (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Scale_Bind, "Control", "get_scale", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scale;

   Get_Pivot_Offset_Bind : Runtime.Method_Cache;

   function Get_Pivot_Offset (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Pivot_Offset_Bind, "Control", "get_pivot_offset", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Pivot_Offset;

   Get_Pivot_Offset_Ratio_Bind : Runtime.Method_Cache;

   function Get_Pivot_Offset_Ratio (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Pivot_Offset_Ratio_Bind, "Control", "get_pivot_offset_ratio", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Pivot_Offset_Ratio;

   Get_Combined_Pivot_Offset_Bind : Runtime.Method_Cache;

   function Get_Combined_Pivot_Offset (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Combined_Pivot_Offset_Bind, "Control", "get_combined_pivot_offset", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Combined_Pivot_Offset;

   Get_Custom_Maximum_Size_Bind : Runtime.Method_Cache;

   function Get_Custom_Maximum_Size (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Custom_Maximum_Size_Bind, "Control", "get_custom_maximum_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Custom_Maximum_Size;

   Get_Custom_Minimum_Size_Bind : Runtime.Method_Cache;

   function Get_Custom_Minimum_Size (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Custom_Minimum_Size_Bind, "Control", "get_custom_minimum_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Custom_Minimum_Size;

   Get_Parent_Area_Size_Bind : Runtime.Method_Cache;

   function Get_Parent_Area_Size (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Parent_Area_Size_Bind, "Control", "get_parent_area_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Parent_Area_Size;

   Get_Global_Position_Bind : Runtime.Method_Cache;

   function Get_Global_Position (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Global_Position_Bind, "Control", "get_global_position", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Position;

   Get_Screen_Position_Bind : Runtime.Method_Cache;

   function Get_Screen_Position (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Screen_Position_Bind, "Control", "get_screen_position", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Screen_Position;

   Get_Rect_Bind : Runtime.Method_Cache;

   function Get_Rect (Self : Godot.Control.Control) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Rect_Bind, "Control", "get_rect", 1639390495, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rect;

   Get_Global_Rect_Bind : Runtime.Method_Cache;

   function Get_Global_Rect (Self : Godot.Control.Control) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Global_Rect_Bind, "Control", "get_global_rect", 1639390495,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Rect;

   Set_Focus_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Focus_Mode (Self : Godot.Control.Control; Mode : Godot.Control.FocusMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.FocusMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Focus_Mode_Bind, "Control", "set_focus_mode", 3232914922,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Focus_Mode;

   Get_Focus_Mode_Bind : Runtime.Method_Cache;

   function Get_Focus_Mode (Self : Godot.Control.Control) return Godot.Control.FocusMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Focus_Mode_Bind, "Control", "get_focus_mode", 2132829277,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.FocusMode'Enum_Val (Result);
   end Get_Focus_Mode;

   Get_Focus_Mode_With_Override_Bind : Runtime.Method_Cache;

   function Get_Focus_Mode_With_Override (Self : Godot.Control.Control) return Godot.Control.FocusMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Focus_Mode_With_Override_Bind, "Control", "get_focus_mode_with_override", 2132829277,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.FocusMode'Enum_Val (Result);
   end Get_Focus_Mode_With_Override;

   Set_Focus_Behavior_Recursive_Bind : Runtime.Method_Cache;

   procedure Set_Focus_Behavior_Recursive
     (Self                     : Godot.Control.Control;
      Focus_Behavior_Recursive : Godot.Control.FocusBehaviorRecursive) is
      Focus_Behavior_Recursive_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Control.FocusBehaviorRecursive'Enum_Rep (Focus_Behavior_Recursive);
   begin
      Runtime.Call (Set_Focus_Behavior_Recursive_Bind, "Control", "set_focus_behavior_recursive", 4256832521,
         Runtime.Not_Null (Godot.Handle (Self)), [Focus_Behavior_Recursive_Argument'Address], System.Null_Address);
   end Set_Focus_Behavior_Recursive;

   Get_Focus_Behavior_Recursive_Bind : Runtime.Method_Cache;

   function Get_Focus_Behavior_Recursive (Self : Godot.Control.Control) return Godot.Control.FocusBehaviorRecursive is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Focus_Behavior_Recursive_Bind, "Control", "get_focus_behavior_recursive", 2435707181,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.FocusBehaviorRecursive'Enum_Val (Result);
   end Get_Focus_Behavior_Recursive;

   Has_Focus_Bind : Runtime.Method_Cache;

   function Has_Focus (Self : Godot.Control.Control; Ignore_Hidden_Focus : Boolean := False) return Boolean is
      Ignore_Hidden_Focus_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Ignore_Hidden_Focus);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Focus_Bind, "Control", "has_focus", 3302206351, Runtime.Not_Null (Godot.Handle (Self)),
         [Ignore_Hidden_Focus_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Focus;

   Grab_Focus_Bind : Runtime.Method_Cache;

   procedure Grab_Focus (Self : Godot.Control.Control; Hide_Focus : Boolean := False) is
      Hide_Focus_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hide_Focus);
   begin
      Runtime.Call (Grab_Focus_Bind, "Control", "grab_focus", 107499316, Runtime.Not_Null (Godot.Handle (Self)),
         [Hide_Focus_Argument'Address], System.Null_Address);
   end Grab_Focus;

   Release_Focus_Bind : Runtime.Method_Cache;

   procedure Release_Focus (Self : Godot.Control.Control) is
   begin
      Runtime.Call (Release_Focus_Bind, "Control", "release_focus", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Release_Focus;

   Find_Prev_Valid_Focus_Bind : Runtime.Method_Cache;

   function Find_Prev_Valid_Focus (Self : Godot.Control.Control) return Godot.Control.Control'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_Prev_Valid_Focus_Bind, "Control", "find_prev_valid_focus", 2783021301,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.Control'Class (Runtime.Wrap (Result, Godot.Control.Control'Tag, Owned => False));
   end Find_Prev_Valid_Focus;

   Find_Next_Valid_Focus_Bind : Runtime.Method_Cache;

   function Find_Next_Valid_Focus (Self : Godot.Control.Control) return Godot.Control.Control'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_Next_Valid_Focus_Bind, "Control", "find_next_valid_focus", 2783021301,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.Control'Class (Runtime.Wrap (Result, Godot.Control.Control'Tag, Owned => False));
   end Find_Next_Valid_Focus;

   Find_Valid_Focus_Neighbor_Bind : Runtime.Method_Cache;

   function Find_Valid_Focus_Neighbor
     (Self       : Godot.Control.Control;
      Side_Value : Godot.Global_Scope.Side) return Godot.Control.Control'Class is
      Side_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Side_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_Valid_Focus_Neighbor_Bind, "Control", "find_valid_focus_neighbor", 1543910170,
         Runtime.Not_Null (Godot.Handle (Self)), [Side_Value_Argument'Address], Result'Address);
      return Godot.Control.Control'Class (Runtime.Wrap (Result, Godot.Control.Control'Tag, Owned => False));
   end Find_Valid_Focus_Neighbor;

   Play_Theme_Sound_Bind : Runtime.Method_Cache;

   procedure Play_Theme_Sound (Self : Godot.Control.Control; Stream : Godot.AudioStream.AudioStream'Class) is
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
   begin
      Runtime.Call (Play_Theme_Sound_Bind, "Control", "play_theme_sound", 2210767741,
         Runtime.Not_Null (Godot.Handle (Self)), [Stream_Argument'Address], System.Null_Address);
   end Play_Theme_Sound;

   Set_H_Size_Flags_Bind : Runtime.Method_Cache;

   procedure Set_H_Size_Flags (Self : Godot.Control.Control; Flags : Godot.Control.SizeFlags) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_H_Size_Flags_Bind, "Control", "set_h_size_flags", 394851643,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags_Argument'Address], System.Null_Address);
   end Set_H_Size_Flags;

   Get_H_Size_Flags_Bind : Runtime.Method_Cache;

   function Get_H_Size_Flags (Self : Godot.Control.Control) return Godot.Control.SizeFlags is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_H_Size_Flags_Bind, "Control", "get_h_size_flags", 3781367401,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.SizeFlags (Runtime.To_Unsigned_64 (Result));
   end Get_H_Size_Flags;

   Set_Stretch_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Stretch_Ratio (Self : Godot.Control.Control; Ratio : Float) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Set_Stretch_Ratio_Bind, "Control", "set_stretch_ratio", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Set_Stretch_Ratio;

   Get_Stretch_Ratio_Bind : Runtime.Method_Cache;

   function Get_Stretch_Ratio (Self : Godot.Control.Control) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Stretch_Ratio_Bind, "Control", "get_stretch_ratio", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Stretch_Ratio;

   Set_V_Size_Flags_Bind : Runtime.Method_Cache;

   procedure Set_V_Size_Flags (Self : Godot.Control.Control; Flags : Godot.Control.SizeFlags) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_V_Size_Flags_Bind, "Control", "set_v_size_flags", 394851643,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags_Argument'Address], System.Null_Address);
   end Set_V_Size_Flags;

   Get_V_Size_Flags_Bind : Runtime.Method_Cache;

   function Get_V_Size_Flags (Self : Godot.Control.Control) return Godot.Control.SizeFlags is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_V_Size_Flags_Bind, "Control", "get_v_size_flags", 3781367401,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.SizeFlags (Runtime.To_Unsigned_64 (Result));
   end Get_V_Size_Flags;

   Set_Offset_Transform_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Offset_Transform_Enabled (Self : Godot.Control.Control; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Offset_Transform_Enabled_Bind, "Control", "set_offset_transform_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Offset_Transform_Enabled;

   Is_Offset_Transform_Enabled_Bind : Runtime.Method_Cache;

   function Is_Offset_Transform_Enabled (Self : Godot.Control.Control) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Offset_Transform_Enabled_Bind, "Control", "is_offset_transform_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Offset_Transform_Enabled;

   Set_Offset_Transform_Position_Bind : Runtime.Method_Cache;

   procedure Set_Offset_Transform_Position (Self : Godot.Control.Control; Offset : Godot.Vector2) is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Offset_Transform_Position_Bind, "Control", "set_offset_transform_position", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Offset_Transform_Position;

   Get_Offset_Transform_Position_Bind : Runtime.Method_Cache;

   function Get_Offset_Transform_Position (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Offset_Transform_Position_Bind, "Control", "get_offset_transform_position", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Offset_Transform_Position;

   Set_Offset_Transform_Position_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Offset_Transform_Position_Ratio (Self : Godot.Control.Control; Offset : Godot.Vector2) is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Offset_Transform_Position_Ratio_Bind, "Control", "set_offset_transform_position_ratio",
         743155724, Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Offset_Transform_Position_Ratio;

   Get_Offset_Transform_Position_Ratio_Bind : Runtime.Method_Cache;

   function Get_Offset_Transform_Position_Ratio (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Offset_Transform_Position_Ratio_Bind, "Control", "get_offset_transform_position_ratio",
         3341600327, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Offset_Transform_Position_Ratio;

   Set_Offset_Transform_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Offset_Transform_Scale (Self : Godot.Control.Control; Scale : Godot.Vector2) is
      Scale_Argument : aliased constant Godot.Vector2 := Scale;
   begin
      Runtime.Call (Set_Offset_Transform_Scale_Bind, "Control", "set_offset_transform_scale", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Offset_Transform_Scale;

   Get_Offset_Transform_Scale_Bind : Runtime.Method_Cache;

   function Get_Offset_Transform_Scale (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Offset_Transform_Scale_Bind, "Control", "get_offset_transform_scale", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Offset_Transform_Scale;

   Set_Offset_Transform_Rotation_Bind : Runtime.Method_Cache;

   procedure Set_Offset_Transform_Rotation (Self : Godot.Control.Control; Rotation : Float) is
      Rotation_Argument : aliased constant Long_Float := Long_Float (Rotation);
   begin
      Runtime.Call (Set_Offset_Transform_Rotation_Bind, "Control", "set_offset_transform_rotation", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Rotation_Argument'Address], System.Null_Address);
   end Set_Offset_Transform_Rotation;

   Get_Offset_Transform_Rotation_Bind : Runtime.Method_Cache;

   function Get_Offset_Transform_Rotation (Self : Godot.Control.Control) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Offset_Transform_Rotation_Bind, "Control", "get_offset_transform_rotation", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Offset_Transform_Rotation;

   Set_Offset_Transform_Pivot_Bind : Runtime.Method_Cache;

   procedure Set_Offset_Transform_Pivot (Self : Godot.Control.Control; Pivot : Godot.Vector2) is
      Pivot_Argument : aliased constant Godot.Vector2 := Pivot;
   begin
      Runtime.Call (Set_Offset_Transform_Pivot_Bind, "Control", "set_offset_transform_pivot", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Pivot_Argument'Address], System.Null_Address);
   end Set_Offset_Transform_Pivot;

   Get_Offset_Transform_Pivot_Bind : Runtime.Method_Cache;

   function Get_Offset_Transform_Pivot (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Offset_Transform_Pivot_Bind, "Control", "get_offset_transform_pivot", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Offset_Transform_Pivot;

   Set_Offset_Transform_Pivot_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Offset_Transform_Pivot_Ratio (Self : Godot.Control.Control; Pivot : Godot.Vector2) is
      Pivot_Argument : aliased constant Godot.Vector2 := Pivot;
   begin
      Runtime.Call (Set_Offset_Transform_Pivot_Ratio_Bind, "Control", "set_offset_transform_pivot_ratio", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Pivot_Argument'Address], System.Null_Address);
   end Set_Offset_Transform_Pivot_Ratio;

   Get_Offset_Transform_Pivot_Ratio_Bind : Runtime.Method_Cache;

   function Get_Offset_Transform_Pivot_Ratio (Self : Godot.Control.Control) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Offset_Transform_Pivot_Ratio_Bind, "Control", "get_offset_transform_pivot_ratio", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Offset_Transform_Pivot_Ratio;

   Set_Offset_Transform_Visual_Only_Bind : Runtime.Method_Cache;

   procedure Set_Offset_Transform_Visual_Only (Self : Godot.Control.Control; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Offset_Transform_Visual_Only_Bind, "Control", "set_offset_transform_visual_only", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Offset_Transform_Visual_Only;

   Is_Offset_Transform_Visual_Only_Bind : Runtime.Method_Cache;

   function Is_Offset_Transform_Visual_Only (Self : Godot.Control.Control) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Offset_Transform_Visual_Only_Bind, "Control", "is_offset_transform_visual_only", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Offset_Transform_Visual_Only;

   Set_Theme_Bind : Runtime.Method_Cache;

   procedure Set_Theme (Self : Godot.Control.Control; Theme_Value : Godot.Theme.Theme'Class) is
      Theme_Value_Argument : aliased constant System.Address := Godot.Handle (Theme_Value);
   begin
      Runtime.Call (Set_Theme_Bind, "Control", "set_theme", 2326690814, Runtime.Not_Null (Godot.Handle (Self)),
         [Theme_Value_Argument'Address], System.Null_Address);
   end Set_Theme;

   Get_Theme_Bind : Runtime.Method_Cache;

   function Get_Theme (Self : Godot.Control.Control) return Godot.Theme.Theme'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Theme_Bind, "Control", "get_theme", 3846893731, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Theme.Theme'Class (Runtime.Wrap (Result, Godot.Theme.Theme'Tag, Owned => True));
   end Get_Theme;

   Set_Theme_Type_Variation_Bind : Runtime.Method_Cache;

   procedure Set_Theme_Type_Variation (Self : Godot.Control.Control; Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Set_Theme_Type_Variation_Bind, "Control", "set_theme_type_variation", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Theme_Type.Value.Native'Address], System.Null_Address);
   end Set_Theme_Type_Variation;

   Get_Theme_Type_Variation_Bind : Runtime.Method_Cache;

   function Get_Theme_Type_Variation (Self : Godot.Control.Control) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Theme_Type_Variation_Bind, "Control", "get_theme_type_variation", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Theme_Type_Variation;

   Begin_Bulk_Theme_Override_Bind : Runtime.Method_Cache;

   procedure Begin_Bulk_Theme_Override (Self : Godot.Control.Control) is
   begin
      Runtime.Call (Begin_Bulk_Theme_Override_Bind, "Control", "begin_bulk_theme_override", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Begin_Bulk_Theme_Override;

   End_Bulk_Theme_Override_Bind : Runtime.Method_Cache;

   procedure End_Bulk_Theme_Override (Self : Godot.Control.Control) is
   begin
      Runtime.Call (End_Bulk_Theme_Override_Bind, "Control", "end_bulk_theme_override", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end End_Bulk_Theme_Override;

   Add_Theme_Icon_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Icon_Override
     (Self    : Godot.Control.Control;
      Name    : Godot.StringName;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Add_Theme_Icon_Override_Bind, "Control", "add_theme_icon_override", 1373065600,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Texture_Argument'Address],
         System.Null_Address);
   end Add_Theme_Icon_Override;

   Add_Theme_Stylebox_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Stylebox_Override
     (Self           : Godot.Control.Control;
      Name           : Godot.StringName;
      Stylebox_Value : Godot.StyleBox.StyleBox'Class) is
      Stylebox_Value_Argument : aliased constant System.Address := Godot.Handle (Stylebox_Value);
   begin
      Runtime.Call (Add_Theme_Stylebox_Override_Bind, "Control", "add_theme_stylebox_override", 4188838905,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Stylebox_Value_Argument'Address],
         System.Null_Address);
   end Add_Theme_Stylebox_Override;

   Add_Theme_Font_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Font_Override
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Font_Value : Godot.Font.Font'Class) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
   begin
      Runtime.Call (Add_Theme_Font_Override_Bind, "Control", "add_theme_font_override", 3518018674,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Font_Value_Argument'Address],
         System.Null_Address);
   end Add_Theme_Font_Override;

   Add_Theme_Font_Size_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Font_Size_Override
     (Self      : Godot.Control.Control;
      Name      : Godot.StringName;
      Font_Size : Integer) is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
   begin
      Runtime.Call (Add_Theme_Font_Size_Override_Bind, "Control", "add_theme_font_size_override", 2415702435,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Font_Size_Argument'Address],
         System.Null_Address);
   end Add_Theme_Font_Size_Override;

   Add_Theme_Color_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Color_Override
     (Self        : Godot.Control.Control;
      Name        : Godot.StringName;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Add_Theme_Color_Override_Bind, "Control", "add_theme_color_override", 4260178595,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Add_Theme_Color_Override;

   Add_Theme_Constant_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Constant_Override
     (Self           : Godot.Control.Control;
      Name           : Godot.StringName;
      Constant_Value : Integer) is
      Constant_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Constant_Value);
   begin
      Runtime.Call (Add_Theme_Constant_Override_Bind, "Control", "add_theme_constant_override", 2415702435,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Constant_Value_Argument'Address],
         System.Null_Address);
   end Add_Theme_Constant_Override;

   Add_Theme_Sound_Override_Bind : Runtime.Method_Cache;

   procedure Add_Theme_Sound_Override
     (Self  : Godot.Control.Control;
      Name  : Godot.StringName;
      Audio : Godot.AudioStream.AudioStream'Class) is
      Audio_Argument : aliased constant System.Address := Godot.Handle (Audio);
   begin
      Runtime.Call (Add_Theme_Sound_Override_Bind, "Control", "add_theme_sound_override", 3407455952,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Audio_Argument'Address],
         System.Null_Address);
   end Add_Theme_Sound_Override;

   Remove_Theme_Icon_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Icon_Override (Self : Godot.Control.Control; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Icon_Override_Bind, "Control", "remove_theme_icon_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Icon_Override;

   Remove_Theme_Stylebox_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Stylebox_Override (Self : Godot.Control.Control; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Stylebox_Override_Bind, "Control", "remove_theme_stylebox_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Stylebox_Override;

   Remove_Theme_Font_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Font_Override (Self : Godot.Control.Control; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Font_Override_Bind, "Control", "remove_theme_font_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Font_Override;

   Remove_Theme_Font_Size_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Font_Size_Override (Self : Godot.Control.Control; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Font_Size_Override_Bind, "Control", "remove_theme_font_size_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Font_Size_Override;

   Remove_Theme_Color_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Color_Override (Self : Godot.Control.Control; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Color_Override_Bind, "Control", "remove_theme_color_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Color_Override;

   Remove_Theme_Constant_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Constant_Override (Self : Godot.Control.Control; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Constant_Override_Bind, "Control", "remove_theme_constant_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Constant_Override;

   Remove_Theme_Sound_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Theme_Sound_Override (Self : Godot.Control.Control; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Theme_Sound_Override_Bind, "Control", "remove_theme_sound_override", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Theme_Sound_Override;

   Get_Theme_Icon_Bind : Runtime.Method_Cache;

   function Get_Theme_Icon
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Theme_Icon_Bind, "Control", "get_theme_icon", 3163973443,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Theme_Icon;

   Get_Theme_Stylebox_Bind : Runtime.Method_Cache;

   function Get_Theme_Stylebox
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.StyleBox.StyleBox'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Theme_Stylebox_Bind, "Control", "get_theme_stylebox", 604739069,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Godot.StyleBox.StyleBox'Class (Runtime.Wrap (Result, Godot.StyleBox.StyleBox'Tag, Owned => True));
   end Get_Theme_Stylebox;

   Get_Theme_Font_Bind : Runtime.Method_Cache;

   function Get_Theme_Font
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Font.Font'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Theme_Font_Bind, "Control", "get_theme_font", 2826986490,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Godot.Font.Font'Class (Runtime.Wrap (Result, Godot.Font.Font'Tag, Owned => True));
   end Get_Theme_Font;

   Get_Theme_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Theme_Font_Size
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Theme_Font_Size_Bind, "Control", "get_theme_font_size", 1327056374,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Integer (Result);
   end Get_Theme_Font_Size;

   Get_Theme_Color_Bind : Runtime.Method_Cache;

   function Get_Theme_Color
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Theme_Color_Bind, "Control", "get_theme_color", 2798751242,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result;
   end Get_Theme_Color;

   Get_Theme_Constant_Bind : Runtime.Method_Cache;

   function Get_Theme_Constant
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Theme_Constant_Bind, "Control", "get_theme_constant", 1327056374,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Integer (Result);
   end Get_Theme_Constant;

   Get_Theme_Sound_Bind : Runtime.Method_Cache;

   function Get_Theme_Sound
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.AudioStream.AudioStream'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Theme_Sound_Bind, "Control", "get_theme_sound", 1579966710,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Godot.AudioStream.AudioStream'Class (Runtime.Wrap (Result, Godot.AudioStream.AudioStream'Tag,
         Owned => True));
   end Get_Theme_Sound;

   Has_Theme_Icon_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Icon_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Icon_Override_Bind, "Control", "has_theme_icon_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Icon_Override;

   Has_Theme_Stylebox_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Stylebox_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Stylebox_Override_Bind, "Control", "has_theme_stylebox_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Stylebox_Override;

   Has_Theme_Font_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Font_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Font_Override_Bind, "Control", "has_theme_font_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Font_Override;

   Has_Theme_Font_Size_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Font_Size_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Font_Size_Override_Bind, "Control", "has_theme_font_size_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Font_Size_Override;

   Has_Theme_Color_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Color_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Color_Override_Bind, "Control", "has_theme_color_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Color_Override;

   Has_Theme_Constant_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Constant_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Constant_Override_Bind, "Control", "has_theme_constant_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Constant_Override;

   Has_Theme_Sound_Override_Bind : Runtime.Method_Cache;

   function Has_Theme_Sound_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Sound_Override_Bind, "Control", "has_theme_sound_override", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Sound_Override;

   Has_Theme_Icon_Bind : Runtime.Method_Cache;

   function Has_Theme_Icon
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Icon_Bind, "Control", "has_theme_icon", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Icon;

   Has_Theme_Stylebox_Bind : Runtime.Method_Cache;

   function Has_Theme_Stylebox
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Stylebox_Bind, "Control", "has_theme_stylebox", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Stylebox;

   Has_Theme_Font_Bind : Runtime.Method_Cache;

   function Has_Theme_Font
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Font_Bind, "Control", "has_theme_font", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Font;

   Has_Theme_Font_Size_Bind : Runtime.Method_Cache;

   function Has_Theme_Font_Size
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Font_Size_Bind, "Control", "has_theme_font_size", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Font_Size;

   Has_Theme_Color_Bind : Runtime.Method_Cache;

   function Has_Theme_Color
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Color_Bind, "Control", "has_theme_color", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Color;

   Has_Theme_Constant_Bind : Runtime.Method_Cache;

   function Has_Theme_Constant
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Constant_Bind, "Control", "has_theme_constant", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Constant;

   Has_Theme_Sound_Bind : Runtime.Method_Cache;

   function Has_Theme_Sound
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Sound_Bind, "Control", "has_theme_sound", 866386512,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Theme_Sound;

   Get_Theme_Default_Base_Scale_Bind : Runtime.Method_Cache;

   function Get_Theme_Default_Base_Scale (Self : Godot.Control.Control) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Theme_Default_Base_Scale_Bind, "Control", "get_theme_default_base_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Theme_Default_Base_Scale;

   Get_Theme_Default_Font_Bind : Runtime.Method_Cache;

   function Get_Theme_Default_Font (Self : Godot.Control.Control) return Godot.Font.Font'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Theme_Default_Font_Bind, "Control", "get_theme_default_font", 3229501585,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Font.Font'Class (Runtime.Wrap (Result, Godot.Font.Font'Tag, Owned => True));
   end Get_Theme_Default_Font;

   Get_Theme_Default_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Theme_Default_Font_Size (Self : Godot.Control.Control) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Theme_Default_Font_Size_Bind, "Control", "get_theme_default_font_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Theme_Default_Font_Size;

   Get_Parent_Control_Bind : Runtime.Method_Cache;

   function Get_Parent_Control (Self : Godot.Control.Control) return Godot.Control.Control'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Parent_Control_Bind, "Control", "get_parent_control", 2783021301,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.Control'Class (Runtime.Wrap (Result, Godot.Control.Control'Tag, Owned => False));
   end Get_Parent_Control;

   Set_H_Grow_Direction_Bind : Runtime.Method_Cache;

   procedure Set_H_Grow_Direction (Self : Godot.Control.Control; Direction : Godot.Control.GrowDirection) is
      Direction_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.GrowDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_H_Grow_Direction_Bind, "Control", "set_h_grow_direction", 2022385301,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Argument'Address], System.Null_Address);
   end Set_H_Grow_Direction;

   Get_H_Grow_Direction_Bind : Runtime.Method_Cache;

   function Get_H_Grow_Direction (Self : Godot.Control.Control) return Godot.Control.GrowDirection is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_H_Grow_Direction_Bind, "Control", "get_h_grow_direction", 3635610155,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.GrowDirection'Enum_Val (Result);
   end Get_H_Grow_Direction;

   Set_V_Grow_Direction_Bind : Runtime.Method_Cache;

   procedure Set_V_Grow_Direction (Self : Godot.Control.Control; Direction : Godot.Control.GrowDirection) is
      Direction_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.GrowDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_V_Grow_Direction_Bind, "Control", "set_v_grow_direction", 2022385301,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Argument'Address], System.Null_Address);
   end Set_V_Grow_Direction;

   Get_V_Grow_Direction_Bind : Runtime.Method_Cache;

   function Get_V_Grow_Direction (Self : Godot.Control.Control) return Godot.Control.GrowDirection is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_V_Grow_Direction_Bind, "Control", "get_v_grow_direction", 3635610155,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.GrowDirection'Enum_Val (Result);
   end Get_V_Grow_Direction;

   Set_Tooltip_Auto_Translate_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Tooltip_Auto_Translate_Mode (Self : Godot.Control.Control; Mode : Godot.Node.AutoTranslateMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Node.AutoTranslateMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Tooltip_Auto_Translate_Mode_Bind, "Control", "set_tooltip_auto_translate_mode", 776149714,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Tooltip_Auto_Translate_Mode;

   Get_Tooltip_Auto_Translate_Mode_Bind : Runtime.Method_Cache;

   function Get_Tooltip_Auto_Translate_Mode (Self : Godot.Control.Control) return Godot.Node.AutoTranslateMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tooltip_Auto_Translate_Mode_Bind, "Control", "get_tooltip_auto_translate_mode", 2498906432,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.AutoTranslateMode'Enum_Val (Result);
   end Get_Tooltip_Auto_Translate_Mode;

   Set_Tooltip_Text_Bind : Runtime.Method_Cache;

   procedure Set_Tooltip_Text (Self : Godot.Control.Control; Hint : Godot.GString) is
   begin
      Runtime.Call (Set_Tooltip_Text_Bind, "Control", "set_tooltip_text", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Hint.Value.Native'Address], System.Null_Address);
   end Set_Tooltip_Text;

   Get_Tooltip_Text_Bind : Runtime.Method_Cache;

   function Get_Tooltip_Text (Self : Godot.Control.Control) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tooltip_Text_Bind, "Control", "get_tooltip_text", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tooltip_Text;

   Get_Tooltip_Bind : Runtime.Method_Cache;

   function Get_Tooltip
     (Self        : Godot.Control.Control;
      At_Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Godot.GString is
      At_Position_Argument : aliased constant Godot.Vector2 := At_Position;
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tooltip_Bind, "Control", "get_tooltip", 2895288280, Runtime.Not_Null (Godot.Handle (Self)),
         [At_Position_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Tooltip;

   Set_Translation_Context_Bind : Runtime.Method_Cache;

   procedure Set_Translation_Context (Self : Godot.Control.Control; Context : Godot.StringName) is
   begin
      Runtime.Call (Set_Translation_Context_Bind, "Control", "set_translation_context", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Context.Value.Native'Address], System.Null_Address);
   end Set_Translation_Context;

   Get_Translation_Context_Bind : Runtime.Method_Cache;

   function Get_Translation_Context (Self : Godot.Control.Control) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Translation_Context_Bind, "Control", "get_translation_context", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Translation_Context;

   Set_Default_Cursor_Shape_Bind : Runtime.Method_Cache;

   procedure Set_Default_Cursor_Shape (Self : Godot.Control.Control; Shape : Godot.Control.CursorShape) is
      Shape_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.CursorShape'Enum_Rep (Shape);
   begin
      Runtime.Call (Set_Default_Cursor_Shape_Bind, "Control", "set_default_cursor_shape", 217062046,
         Runtime.Not_Null (Godot.Handle (Self)), [Shape_Argument'Address], System.Null_Address);
   end Set_Default_Cursor_Shape;

   Get_Default_Cursor_Shape_Bind : Runtime.Method_Cache;

   function Get_Default_Cursor_Shape (Self : Godot.Control.Control) return Godot.Control.CursorShape is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Default_Cursor_Shape_Bind, "Control", "get_default_cursor_shape", 2359535750,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.CursorShape'Enum_Val (Result);
   end Get_Default_Cursor_Shape;

   Get_Cursor_Shape_Bind : Runtime.Method_Cache;

   function Get_Cursor_Shape
     (Self        : Godot.Control.Control;
      At_Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Godot.Control.CursorShape is
      At_Position_Argument : aliased constant Godot.Vector2 := At_Position;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cursor_Shape_Bind, "Control", "get_cursor_shape", 1395773853,
         Runtime.Not_Null (Godot.Handle (Self)), [At_Position_Argument'Address], Result'Address);
      return Godot.Control.CursorShape'Enum_Val (Result);
   end Get_Cursor_Shape;

   Set_Focus_Neighbor_Bind : Runtime.Method_Cache;

   procedure Set_Focus_Neighbor
     (Self       : Godot.Control.Control;
      Side_Value : Godot.Global_Scope.Side;
      Neighbor   : Godot.NodePath) is
      Side_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Side_Value);
   begin
      Runtime.Call (Set_Focus_Neighbor_Bind, "Control", "set_focus_neighbor", 2024461774,
         Runtime.Not_Null (Godot.Handle (Self)), [Side_Value_Argument'Address, Neighbor.Value.Native'Address],
         System.Null_Address);
   end Set_Focus_Neighbor;

   Get_Focus_Neighbor_Bind : Runtime.Method_Cache;

   function Get_Focus_Neighbor
     (Self       : Godot.Control.Control;
      Side_Value : Godot.Global_Scope.Side) return Godot.NodePath is
      Side_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Side_Value);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Focus_Neighbor_Bind, "Control", "get_focus_neighbor", 2757935761,
         Runtime.Not_Null (Godot.Handle (Self)), [Side_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Focus_Neighbor;

   Set_Focus_Next_Bind : Runtime.Method_Cache;

   procedure Set_Focus_Next (Self : Godot.Control.Control; Next : Godot.NodePath) is
   begin
      Runtime.Call (Set_Focus_Next_Bind, "Control", "set_focus_next", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Next.Value.Native'Address], System.Null_Address);
   end Set_Focus_Next;

   Get_Focus_Next_Bind : Runtime.Method_Cache;

   function Get_Focus_Next (Self : Godot.Control.Control) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Focus_Next_Bind, "Control", "get_focus_next", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Focus_Next;

   Set_Focus_Previous_Bind : Runtime.Method_Cache;

   procedure Set_Focus_Previous (Self : Godot.Control.Control; Previous : Godot.NodePath) is
   begin
      Runtime.Call (Set_Focus_Previous_Bind, "Control", "set_focus_previous", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Previous.Value.Native'Address], System.Null_Address);
   end Set_Focus_Previous;

   Get_Focus_Previous_Bind : Runtime.Method_Cache;

   function Get_Focus_Previous (Self : Godot.Control.Control) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Focus_Previous_Bind, "Control", "get_focus_previous", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Focus_Previous;

   Force_Drag_Bind : Runtime.Method_Cache;

   procedure Force_Drag
     (Self    : Godot.Control.Control;
      Data    : Godot.Variant;
      Preview : Godot.Control.Control'Class) is
      Preview_Argument : aliased constant System.Address := Godot.Handle (Preview);
   begin
      Runtime.Call (Force_Drag_Bind, "Control", "force_drag", 3191844692, Runtime.Not_Null (Godot.Handle (Self)),
         [Data.Value.Native'Address, Preview_Argument'Address], System.Null_Address);
   end Force_Drag;

   Accessibility_Drag_Bind : Runtime.Method_Cache;

   procedure Accessibility_Drag (Self : Godot.Control.Control) is
   begin
      Runtime.Call (Accessibility_Drag_Bind, "Control", "accessibility_drag", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Accessibility_Drag;

   Accessibility_Drop_Bind : Runtime.Method_Cache;

   procedure Accessibility_Drop (Self : Godot.Control.Control) is
   begin
      Runtime.Call (Accessibility_Drop_Bind, "Control", "accessibility_drop", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Accessibility_Drop;

   Set_Accessibility_Name_Bind : Runtime.Method_Cache;

   procedure Set_Accessibility_Name (Self : Godot.Control.Control; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Accessibility_Name_Bind, "Control", "set_accessibility_name", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Accessibility_Name;

   Get_Accessibility_Name_Bind : Runtime.Method_Cache;

   function Get_Accessibility_Name (Self : Godot.Control.Control) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Accessibility_Name_Bind, "Control", "get_accessibility_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Accessibility_Name;

   Set_Accessibility_Description_Bind : Runtime.Method_Cache;

   procedure Set_Accessibility_Description (Self : Godot.Control.Control; Description : Godot.GString) is
   begin
      Runtime.Call (Set_Accessibility_Description_Bind, "Control", "set_accessibility_description", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Description.Value.Native'Address], System.Null_Address);
   end Set_Accessibility_Description;

   Get_Accessibility_Description_Bind : Runtime.Method_Cache;

   function Get_Accessibility_Description (Self : Godot.Control.Control) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Accessibility_Description_Bind, "Control", "get_accessibility_description", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Accessibility_Description;

   Set_Accessibility_Live_Bind : Runtime.Method_Cache;

   procedure Set_Accessibility_Live
     (Self : Godot.Control.Control;
      Mode : Godot.AccessibilityServer.AccessibilityLiveMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AccessibilityServer.AccessibilityLiveMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Accessibility_Live_Bind, "Control", "set_accessibility_live", 353443434,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Accessibility_Live;

   Get_Accessibility_Live_Bind : Runtime.Method_Cache;

   function Get_Accessibility_Live
     (Self : Godot.Control.Control) return Godot.AccessibilityServer.AccessibilityLiveMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Accessibility_Live_Bind, "Control", "get_accessibility_live", 2858591811,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AccessibilityServer.AccessibilityLiveMode'Enum_Val (Result);
   end Get_Accessibility_Live;

   Set_Accessibility_Controls_Nodes_Bind : Runtime.Method_Cache;

   procedure Set_Accessibility_Controls_Nodes (Self : Godot.Control.Control; Node_Path : Godot.GArray) is
   begin
      Runtime.Call (Set_Accessibility_Controls_Nodes_Bind, "Control", "set_accessibility_controls_nodes", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Path.Value.Native'Address], System.Null_Address);
   end Set_Accessibility_Controls_Nodes;

   Get_Accessibility_Controls_Nodes_Bind : Runtime.Method_Cache;

   function Get_Accessibility_Controls_Nodes (Self : Godot.Control.Control) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Accessibility_Controls_Nodes_Bind, "Control", "get_accessibility_controls_nodes", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Accessibility_Controls_Nodes;

   Set_Accessibility_Described_By_Nodes_Bind : Runtime.Method_Cache;

   procedure Set_Accessibility_Described_By_Nodes (Self : Godot.Control.Control; Node_Path : Godot.GArray) is
   begin
      Runtime.Call (Set_Accessibility_Described_By_Nodes_Bind, "Control", "set_accessibility_described_by_nodes",
         381264803, Runtime.Not_Null (Godot.Handle (Self)), [Node_Path.Value.Native'Address], System.Null_Address);
   end Set_Accessibility_Described_By_Nodes;

   Get_Accessibility_Described_By_Nodes_Bind : Runtime.Method_Cache;

   function Get_Accessibility_Described_By_Nodes (Self : Godot.Control.Control) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Accessibility_Described_By_Nodes_Bind, "Control", "get_accessibility_described_by_nodes",
         3995934104, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Accessibility_Described_By_Nodes;

   Set_Accessibility_Labeled_By_Nodes_Bind : Runtime.Method_Cache;

   procedure Set_Accessibility_Labeled_By_Nodes (Self : Godot.Control.Control; Node_Path : Godot.GArray) is
   begin
      Runtime.Call (Set_Accessibility_Labeled_By_Nodes_Bind, "Control", "set_accessibility_labeled_by_nodes",
         381264803, Runtime.Not_Null (Godot.Handle (Self)), [Node_Path.Value.Native'Address], System.Null_Address);
   end Set_Accessibility_Labeled_By_Nodes;

   Get_Accessibility_Labeled_By_Nodes_Bind : Runtime.Method_Cache;

   function Get_Accessibility_Labeled_By_Nodes (Self : Godot.Control.Control) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Accessibility_Labeled_By_Nodes_Bind, "Control", "get_accessibility_labeled_by_nodes",
         3995934104, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Accessibility_Labeled_By_Nodes;

   Set_Accessibility_Flow_To_Nodes_Bind : Runtime.Method_Cache;

   procedure Set_Accessibility_Flow_To_Nodes (Self : Godot.Control.Control; Node_Path : Godot.GArray) is
   begin
      Runtime.Call (Set_Accessibility_Flow_To_Nodes_Bind, "Control", "set_accessibility_flow_to_nodes", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Path.Value.Native'Address], System.Null_Address);
   end Set_Accessibility_Flow_To_Nodes;

   Get_Accessibility_Flow_To_Nodes_Bind : Runtime.Method_Cache;

   function Get_Accessibility_Flow_To_Nodes (Self : Godot.Control.Control) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Accessibility_Flow_To_Nodes_Bind, "Control", "get_accessibility_flow_to_nodes", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Accessibility_Flow_To_Nodes;

   Set_Mouse_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Mouse_Filter (Self : Godot.Control.Control; Filter : Godot.Control.MouseFilter) is
      Filter_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.MouseFilter'Enum_Rep (Filter);
   begin
      Runtime.Call (Set_Mouse_Filter_Bind, "Control", "set_mouse_filter", 3891156122,
         Runtime.Not_Null (Godot.Handle (Self)), [Filter_Argument'Address], System.Null_Address);
   end Set_Mouse_Filter;

   Get_Mouse_Filter_Bind : Runtime.Method_Cache;

   function Get_Mouse_Filter (Self : Godot.Control.Control) return Godot.Control.MouseFilter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mouse_Filter_Bind, "Control", "get_mouse_filter", 1572545674,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.MouseFilter'Enum_Val (Result);
   end Get_Mouse_Filter;

   Get_Mouse_Filter_With_Override_Bind : Runtime.Method_Cache;

   function Get_Mouse_Filter_With_Override (Self : Godot.Control.Control) return Godot.Control.MouseFilter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mouse_Filter_With_Override_Bind, "Control", "get_mouse_filter_with_override", 1572545674,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.MouseFilter'Enum_Val (Result);
   end Get_Mouse_Filter_With_Override;

   Set_Mouse_Behavior_Recursive_Bind : Runtime.Method_Cache;

   procedure Set_Mouse_Behavior_Recursive
     (Self                     : Godot.Control.Control;
      Mouse_Behavior_Recursive : Godot.Control.MouseBehaviorRecursive) is
      Mouse_Behavior_Recursive_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Control.MouseBehaviorRecursive'Enum_Rep (Mouse_Behavior_Recursive);
   begin
      Runtime.Call (Set_Mouse_Behavior_Recursive_Bind, "Control", "set_mouse_behavior_recursive", 849284636,
         Runtime.Not_Null (Godot.Handle (Self)), [Mouse_Behavior_Recursive_Argument'Address], System.Null_Address);
   end Set_Mouse_Behavior_Recursive;

   Get_Mouse_Behavior_Recursive_Bind : Runtime.Method_Cache;

   function Get_Mouse_Behavior_Recursive (Self : Godot.Control.Control) return Godot.Control.MouseBehaviorRecursive is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mouse_Behavior_Recursive_Bind, "Control", "get_mouse_behavior_recursive", 3779367402,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.MouseBehaviorRecursive'Enum_Val (Result);
   end Get_Mouse_Behavior_Recursive;

   Set_Force_Pass_Scroll_Events_Bind : Runtime.Method_Cache;

   procedure Set_Force_Pass_Scroll_Events (Self : Godot.Control.Control; Force_Pass_Scroll_Events : Boolean) is
      Force_Pass_Scroll_Events_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Force_Pass_Scroll_Events);
   begin
      Runtime.Call (Set_Force_Pass_Scroll_Events_Bind, "Control", "set_force_pass_scroll_events", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Pass_Scroll_Events_Argument'Address], System.Null_Address);
   end Set_Force_Pass_Scroll_Events;

   Is_Force_Pass_Scroll_Events_Bind : Runtime.Method_Cache;

   function Is_Force_Pass_Scroll_Events (Self : Godot.Control.Control) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Force_Pass_Scroll_Events_Bind, "Control", "is_force_pass_scroll_events", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Force_Pass_Scroll_Events;

   Set_Clip_Contents_Bind : Runtime.Method_Cache;

   procedure Set_Clip_Contents (Self : Godot.Control.Control; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Clip_Contents_Bind, "Control", "set_clip_contents", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Clip_Contents;

   Is_Clipping_Contents_Bind : Runtime.Method_Cache;

   function Is_Clipping_Contents (Self : Godot.Control.Control) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Clipping_Contents_Bind, "Control", "is_clipping_contents", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Clipping_Contents;

   Grab_Click_Focus_Bind : Runtime.Method_Cache;

   procedure Grab_Click_Focus (Self : Godot.Control.Control) is
   begin
      Runtime.Call (Grab_Click_Focus_Bind, "Control", "grab_click_focus", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Grab_Click_Focus;

   Set_Drag_Forwarding_Bind : Runtime.Method_Cache;

   procedure Set_Drag_Forwarding
     (Self          : Godot.Control.Control;
      Drag_Func     : Godot.Callable;
      Can_Drop_Func : Godot.Callable;
      Drop_Func     : Godot.Callable) is
   begin
      Runtime.Call (Set_Drag_Forwarding_Bind, "Control", "set_drag_forwarding", 1076571380,
         Runtime.Not_Null (Godot.Handle (Self)), [Drag_Func.Value.Native'Address, Can_Drop_Func.Value.Native'Address,
         Drop_Func.Value.Native'Address], System.Null_Address);
   end Set_Drag_Forwarding;

   Set_Drag_Preview_Bind : Runtime.Method_Cache;

   procedure Set_Drag_Preview (Self : Godot.Control.Control; Control_Value : Godot.Control.Control'Class) is
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
   begin
      Runtime.Call (Set_Drag_Preview_Bind, "Control", "set_drag_preview", 1496901182,
         Runtime.Not_Null (Godot.Handle (Self)), [Control_Value_Argument'Address], System.Null_Address);
   end Set_Drag_Preview;

   Is_Drag_Successful_Bind : Runtime.Method_Cache;

   function Is_Drag_Successful (Self : Godot.Control.Control) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drag_Successful_Bind, "Control", "is_drag_successful", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drag_Successful;

   Warp_Mouse_Bind : Runtime.Method_Cache;

   procedure Warp_Mouse (Self : Godot.Control.Control; Position : Godot.Vector2) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Warp_Mouse_Bind, "Control", "warp_mouse", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address], System.Null_Address);
   end Warp_Mouse;

   Set_Shortcut_Context_Bind : Runtime.Method_Cache;

   procedure Set_Shortcut_Context (Self : Godot.Control.Control; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Set_Shortcut_Context_Bind, "Control", "set_shortcut_context", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Value_Argument'Address], System.Null_Address);
   end Set_Shortcut_Context;

   Get_Shortcut_Context_Bind : Runtime.Method_Cache;

   function Get_Shortcut_Context (Self : Godot.Control.Control) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Shortcut_Context_Bind, "Control", "get_shortcut_context", 3160264692,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_Shortcut_Context;

   Update_Maximum_Size_Bind : Runtime.Method_Cache;

   procedure Update_Maximum_Size (Self : Godot.Control.Control) is
   begin
      Runtime.Call (Update_Maximum_Size_Bind, "Control", "update_maximum_size", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Update_Maximum_Size;

   Update_Minimum_Size_Bind : Runtime.Method_Cache;

   procedure Update_Minimum_Size (Self : Godot.Control.Control) is
   begin
      Runtime.Call (Update_Minimum_Size_Bind, "Control", "update_minimum_size", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Update_Minimum_Size;

   Set_Layout_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Layout_Direction (Self : Godot.Control.Control; Direction : Godot.Control.LayoutDirection) is
      Direction_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.LayoutDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_Layout_Direction_Bind, "Control", "set_layout_direction", 3310692370,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Argument'Address], System.Null_Address);
   end Set_Layout_Direction;

   Get_Layout_Direction_Bind : Runtime.Method_Cache;

   function Get_Layout_Direction (Self : Godot.Control.Control) return Godot.Control.LayoutDirection is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Layout_Direction_Bind, "Control", "get_layout_direction", 1546772008,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.LayoutDirection'Enum_Val (Result);
   end Get_Layout_Direction;

   Is_Layout_Rtl_Bind : Runtime.Method_Cache;

   function Is_Layout_Rtl (Self : Godot.Control.Control) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Layout_Rtl_Bind, "Control", "is_layout_rtl", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Layout_Rtl;

   Set_Auto_Translate_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Translate (Self : Godot.Control.Control; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Auto_Translate_Bind, "Control", "set_auto_translate", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Auto_Translate;

   Is_Auto_Translating_Bind : Runtime.Method_Cache;

   function Is_Auto_Translating (Self : Godot.Control.Control) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Auto_Translating_Bind, "Control", "is_auto_translating", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Auto_Translating;

   Set_Localize_Numeral_System_Bind : Runtime.Method_Cache;

   procedure Set_Localize_Numeral_System (Self : Godot.Control.Control; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Localize_Numeral_System_Bind, "Control", "set_localize_numeral_system", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Localize_Numeral_System;

   Is_Localizing_Numeral_System_Bind : Runtime.Method_Cache;

   function Is_Localizing_Numeral_System (Self : Godot.Control.Control) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Localizing_Numeral_System_Bind, "Control", "is_localizing_numeral_system", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Localizing_Numeral_System;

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
      Has_Point_Callback :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := Has_Point;
      procedure Has_Point_Thunk
        is new Godot.Virtuals.Control.Has_Point
          (Extended, Has_Point_Callback);
      Structured_Text_Parser_Callback :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := Structured_Text_Parser;
      procedure Structured_Text_Parser_Thunk
        is new Godot.Virtuals.Control.Structured_Text_Parser
          (Extended, Structured_Text_Parser_Callback);
      Get_Maximum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Maximum_Size;
      procedure Get_Maximum_Size_Thunk
        is new Godot.Virtuals.Control.Get_Maximum_Size
          (Extended, Get_Maximum_Size_Callback);
      Get_Minimum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Minimum_Size;
      procedure Get_Minimum_Size_Thunk
        is new Godot.Virtuals.Control.Get_Minimum_Size
          (Extended, Get_Minimum_Size_Callback);
      Get_Tooltip_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := Get_Tooltip;
      procedure Get_Tooltip_Thunk
        is new Godot.Virtuals.Control.Get_Tooltip
          (Extended, Get_Tooltip_Callback);
      Get_Tooltip_Auto_Translate_Mode_At_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := Get_Tooltip_Auto_Translate_Mode_At;
      procedure Get_Tooltip_Auto_Translate_Mode_At_Thunk
        is new Godot.Virtuals.Control.Get_Tooltip_Auto_Translate_Mode_At
          (Extended, Get_Tooltip_Auto_Translate_Mode_At_Callback);
      Get_Drag_Data_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := Get_Drag_Data;
      procedure Get_Drag_Data_Thunk
        is new Godot.Virtuals.Control.Get_Drag_Data
          (Extended, Get_Drag_Data_Callback);
      Can_Drop_Data_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := Can_Drop_Data;
      procedure Can_Drop_Data_Thunk
        is new Godot.Virtuals.Control.Can_Drop_Data
          (Extended, Can_Drop_Data_Callback);
      Drop_Data_Callback :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := Drop_Data;
      procedure Drop_Data_Thunk
        is new Godot.Virtuals.Control.Drop_Data
          (Extended, Drop_Data_Callback);
      Make_Custom_Tooltip_Callback :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := Make_Custom_Tooltip;
      procedure Make_Custom_Tooltip_Thunk
        is new Godot.Virtuals.Control.Make_Custom_Tooltip
          (Extended, Make_Custom_Tooltip_Callback);
      Get_Cursor_Shape_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := Get_Cursor_Shape;
      procedure Get_Cursor_Shape_Thunk
        is new Godot.Virtuals.Control.Get_Cursor_Shape
          (Extended, Get_Cursor_Shape_Callback);
      Accessibility_Get_Contextual_Info_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Accessibility_Get_Contextual_Info;
      procedure Accessibility_Get_Contextual_Info_Thunk
        is new Godot.Virtuals.Control.Accessibility_Get_Contextual_Info
          (Extended, Accessibility_Get_Contextual_Info_Callback);
      Get_Accessibility_Container_Name_Callback :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := Get_Accessibility_Container_Name;
      procedure Get_Accessibility_Container_Name_Thunk
        is new Godot.Virtuals.Control.Get_Accessibility_Container_Name
          (Extended, Get_Accessibility_Container_Name_Callback);
      Gui_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Gui_Input;
      procedure Gui_Input_Thunk
        is new Godot.Virtuals.Control.Gui_Input
          (Extended, Gui_Input_Callback);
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
         Class := Registry.New_Class (Name, "Control", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Has_Point /= null then
            Registry.Add_Virtual (Class, "_has_point", Has_Point_Thunk'Unrestricted_Access);
         end if;
         if Structured_Text_Parser /= null then
            Registry.Add_Virtual (Class, "_structured_text_parser", Structured_Text_Parser_Thunk'Unrestricted_Access);
         end if;
         if Get_Maximum_Size /= null then
            Registry.Add_Virtual (Class, "_get_maximum_size", Get_Maximum_Size_Thunk'Unrestricted_Access);
         end if;
         if Get_Minimum_Size /= null then
            Registry.Add_Virtual (Class, "_get_minimum_size", Get_Minimum_Size_Thunk'Unrestricted_Access);
         end if;
         if Get_Tooltip /= null then
            Registry.Add_Virtual (Class, "_get_tooltip", Get_Tooltip_Thunk'Unrestricted_Access);
         end if;
         if Get_Tooltip_Auto_Translate_Mode_At /= null then
            Registry.Add_Virtual (Class, "_get_tooltip_auto_translate_mode_at",
              Get_Tooltip_Auto_Translate_Mode_At_Thunk'Unrestricted_Access);
         end if;
         if Get_Drag_Data /= null then
            Registry.Add_Virtual (Class, "_get_drag_data", Get_Drag_Data_Thunk'Unrestricted_Access);
         end if;
         if Can_Drop_Data /= null then
            Registry.Add_Virtual (Class, "_can_drop_data", Can_Drop_Data_Thunk'Unrestricted_Access);
         end if;
         if Drop_Data /= null then
            Registry.Add_Virtual (Class, "_drop_data", Drop_Data_Thunk'Unrestricted_Access);
         end if;
         if Make_Custom_Tooltip /= null then
            Registry.Add_Virtual (Class, "_make_custom_tooltip", Make_Custom_Tooltip_Thunk'Unrestricted_Access);
         end if;
         if Get_Cursor_Shape /= null then
            Registry.Add_Virtual (Class, "_get_cursor_shape", Get_Cursor_Shape_Thunk'Unrestricted_Access);
         end if;
         if Accessibility_Get_Contextual_Info /= null then
            Registry.Add_Virtual (Class, "_accessibility_get_contextual_info",
              Accessibility_Get_Contextual_Info_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Container_Name /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_container_name",
              Get_Accessibility_Container_Name_Thunk'Unrestricted_Access);
         end if;
         if Gui_Input /= null then
            Registry.Add_Virtual (Class, "_gui_input", Gui_Input_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("Control", Godot.Control.Control'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Control;
