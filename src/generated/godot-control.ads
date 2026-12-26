--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.CanvasItem;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Signals;
with Interfaces;
limited with Godot.AccessibilityServer;
limited with Godot.AudioStream;
limited with Godot.Font;
limited with Godot.InputEvent;
limited with Godot.StyleBox;
limited with Godot.Texture2D;
limited with Godot.Theme;

package Godot.Control is

   type Control is new Godot.CanvasItem.CanvasItem with null record;

   NOTIFICATION_RESIZED : constant := 40;
   NOTIFICATION_MOUSE_ENTER : constant := 41;
   NOTIFICATION_MOUSE_EXIT : constant := 42;
   NOTIFICATION_MOUSE_ENTER_SELF : constant := 60;
   NOTIFICATION_MOUSE_EXIT_SELF : constant := 61;
   NOTIFICATION_FOCUS_ENTER : constant := 43;
   NOTIFICATION_FOCUS_EXIT : constant := 44;
   NOTIFICATION_THEME_CHANGED : constant := 45;
   NOTIFICATION_SCROLL_BEGIN : constant := 47;
   NOTIFICATION_SCROLL_END : constant := 48;
   NOTIFICATION_LAYOUT_DIRECTION_CHANGED : constant := 49;

   type FocusMode is
     (FOCUS_NONE,
      FOCUS_CLICK,
      FOCUS_ALL,
      FOCUS_ACCESSIBILITY);
   for FocusMode use
     (FOCUS_NONE => 0,
      FOCUS_CLICK => 1,
      FOCUS_ALL => 2,
      FOCUS_ACCESSIBILITY => 3);
   for FocusMode'Size use 64;

   type FocusBehaviorRecursive is
     (FOCUS_BEHAVIOR_INHERITED,
      FOCUS_BEHAVIOR_DISABLED,
      FOCUS_BEHAVIOR_ENABLED);
   for FocusBehaviorRecursive use
     (FOCUS_BEHAVIOR_INHERITED => 0,
      FOCUS_BEHAVIOR_DISABLED => 1,
      FOCUS_BEHAVIOR_ENABLED => 2);
   for FocusBehaviorRecursive'Size use 64;

   type MouseBehaviorRecursive is
     (MOUSE_BEHAVIOR_INHERITED,
      MOUSE_BEHAVIOR_DISABLED,
      MOUSE_BEHAVIOR_ENABLED);
   for MouseBehaviorRecursive use
     (MOUSE_BEHAVIOR_INHERITED => 0,
      MOUSE_BEHAVIOR_DISABLED => 1,
      MOUSE_BEHAVIOR_ENABLED => 2);
   for MouseBehaviorRecursive'Size use 64;

   type CursorShape is
     (CURSOR_ARROW,
      CURSOR_IBEAM,
      CURSOR_POINTING_HAND,
      CURSOR_CROSS,
      CURSOR_WAIT,
      CURSOR_BUSY,
      CURSOR_DRAG,
      CURSOR_CAN_DROP,
      CURSOR_FORBIDDEN,
      CURSOR_VSIZE,
      CURSOR_HSIZE,
      CURSOR_BDIAGSIZE,
      CURSOR_FDIAGSIZE,
      CURSOR_MOVE,
      CURSOR_VSPLIT,
      CURSOR_HSPLIT,
      CURSOR_HELP);
   for CursorShape use
     (CURSOR_ARROW => 0,
      CURSOR_IBEAM => 1,
      CURSOR_POINTING_HAND => 2,
      CURSOR_CROSS => 3,
      CURSOR_WAIT => 4,
      CURSOR_BUSY => 5,
      CURSOR_DRAG => 6,
      CURSOR_CAN_DROP => 7,
      CURSOR_FORBIDDEN => 8,
      CURSOR_VSIZE => 9,
      CURSOR_HSIZE => 10,
      CURSOR_BDIAGSIZE => 11,
      CURSOR_FDIAGSIZE => 12,
      CURSOR_MOVE => 13,
      CURSOR_VSPLIT => 14,
      CURSOR_HSPLIT => 15,
      CURSOR_HELP => 16);
   for CursorShape'Size use 64;

   type LayoutPreset is
     (PRESET_TOP_LEFT,
      PRESET_TOP_RIGHT,
      PRESET_BOTTOM_LEFT,
      PRESET_BOTTOM_RIGHT,
      PRESET_CENTER_LEFT,
      PRESET_CENTER_TOP,
      PRESET_CENTER_RIGHT,
      PRESET_CENTER_BOTTOM,
      PRESET_CENTER,
      PRESET_LEFT_WIDE,
      PRESET_TOP_WIDE,
      PRESET_RIGHT_WIDE,
      PRESET_BOTTOM_WIDE,
      PRESET_VCENTER_WIDE,
      PRESET_HCENTER_WIDE,
      PRESET_FULL_RECT);
   for LayoutPreset use
     (PRESET_TOP_LEFT => 0,
      PRESET_TOP_RIGHT => 1,
      PRESET_BOTTOM_LEFT => 2,
      PRESET_BOTTOM_RIGHT => 3,
      PRESET_CENTER_LEFT => 4,
      PRESET_CENTER_TOP => 5,
      PRESET_CENTER_RIGHT => 6,
      PRESET_CENTER_BOTTOM => 7,
      PRESET_CENTER => 8,
      PRESET_LEFT_WIDE => 9,
      PRESET_TOP_WIDE => 10,
      PRESET_RIGHT_WIDE => 11,
      PRESET_BOTTOM_WIDE => 12,
      PRESET_VCENTER_WIDE => 13,
      PRESET_HCENTER_WIDE => 14,
      PRESET_FULL_RECT => 15);
   for LayoutPreset'Size use 64;

   type LayoutPresetMode is
     (PRESET_MODE_MINSIZE,
      PRESET_MODE_KEEP_WIDTH,
      PRESET_MODE_KEEP_HEIGHT,
      PRESET_MODE_KEEP_SIZE);
   for LayoutPresetMode use
     (PRESET_MODE_MINSIZE => 0,
      PRESET_MODE_KEEP_WIDTH => 1,
      PRESET_MODE_KEEP_HEIGHT => 2,
      PRESET_MODE_KEEP_SIZE => 3);
   for LayoutPresetMode'Size use 64;

   type SizeFlags is new Interfaces.Unsigned_64;
   SIZE_SHRINK_BEGIN  : constant SizeFlags := 0;
   SIZE_FILL          : constant SizeFlags := 1;
   SIZE_EXPAND        : constant SizeFlags := 2;
   SIZE_EXPAND_FILL   : constant SizeFlags := 3;
   SIZE_SHRINK_CENTER : constant SizeFlags := 4;
   SIZE_SHRINK_END    : constant SizeFlags := 8;
   SIZE_MAXIMIZE      : constant SizeFlags := 16;

   type MouseFilter is
     (MOUSE_FILTER_STOP,
      MOUSE_FILTER_PASS,
      MOUSE_FILTER_IGNORE);
   for MouseFilter use
     (MOUSE_FILTER_STOP => 0,
      MOUSE_FILTER_PASS => 1,
      MOUSE_FILTER_IGNORE => 2);
   for MouseFilter'Size use 64;

   type GrowDirection is
     (GROW_DIRECTION_BEGIN,
      GROW_DIRECTION_END,
      GROW_DIRECTION_BOTH);
   for GrowDirection use
     (GROW_DIRECTION_BEGIN => 0,
      GROW_DIRECTION_END => 1,
      GROW_DIRECTION_BOTH => 2);
   for GrowDirection'Size use 64;

   type Anchor is
     (ANCHOR_BEGIN,
      ANCHOR_END);
   for Anchor use
     (ANCHOR_BEGIN => 0,
      ANCHOR_END => 1);
   for Anchor'Size use 64;

   type LayoutDirection is
     (LAYOUT_DIRECTION_INHERITED,
      LAYOUT_DIRECTION_APPLICATION_LOCALE,
      LAYOUT_DIRECTION_LTR,
      LAYOUT_DIRECTION_RTL,
      LAYOUT_DIRECTION_SYSTEM_LOCALE,
      LAYOUT_DIRECTION_MAX);
   for LayoutDirection use
     (LAYOUT_DIRECTION_INHERITED => 0,
      LAYOUT_DIRECTION_APPLICATION_LOCALE => 1,
      LAYOUT_DIRECTION_LTR => 2,
      LAYOUT_DIRECTION_RTL => 3,
      LAYOUT_DIRECTION_SYSTEM_LOCALE => 4,
      LAYOUT_DIRECTION_MAX => 5);
   for LayoutDirection'Size use 64;
   LAYOUT_DIRECTION_LOCALE : constant LayoutDirection := LAYOUT_DIRECTION_APPLICATION_LOCALE;

   type TextDirection is
     (TEXT_DIRECTION_AUTO,
      TEXT_DIRECTION_LTR,
      TEXT_DIRECTION_RTL,
      TEXT_DIRECTION_INHERITED);
   for TextDirection use
     (TEXT_DIRECTION_AUTO => 0,
      TEXT_DIRECTION_LTR => 1,
      TEXT_DIRECTION_RTL => 2,
      TEXT_DIRECTION_INHERITED => 3);
   for TextDirection'Size use 64;

   --  A new Control, like Control.new () in GDScript.
   function Create return Control'Class;

   procedure Accept_Event (Self : Godot.Control.Control);

   function Get_Maximum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Combined_Maximum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Minimum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Combined_Minimum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   procedure Set_Propagate_Maximum_Size (Self : Godot.Control.Control; Enable : Boolean);

   function Is_Propagating_Maximum_Size (Self : Godot.Control.Control) return Boolean;

   function Get_Bound_Minimum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   procedure Set_Anchors_Preset
     (Self         : Godot.Control.Control;
      Preset       : Godot.Control.LayoutPreset;
      Keep_Offsets : Boolean := False);

   procedure Set_Offsets_Preset
     (Self        : Godot.Control.Control;
      Preset      : Godot.Control.LayoutPreset;
      Resize_Mode : Godot.Control.LayoutPresetMode := Godot.Control.PRESET_MODE_MINSIZE;
      Margin      : Integer := 0);

   procedure Set_Anchors_And_Offsets_Preset
     (Self        : Godot.Control.Control;
      Preset      : Godot.Control.LayoutPreset;
      Resize_Mode : Godot.Control.LayoutPresetMode := Godot.Control.PRESET_MODE_MINSIZE;
      Margin      : Integer := 0);

   procedure Set_Anchor
     (Self                 : Godot.Control.Control;
      Side_Value           : Godot.Global_Scope.Side;
      Anchor               : Float;
      Keep_Offset          : Boolean := False;
      Push_Opposite_Anchor : Boolean := True);

   function Get_Anchor (Self : Godot.Control.Control; Side_Value : Godot.Global_Scope.Side) return Float;

   procedure Set_Offset
     (Self       : Godot.Control.Control;
      Side_Value : Godot.Global_Scope.Side;
      Offset     : Float);

   function Get_Offset (Self : Godot.Control.Control; Offset : Godot.Global_Scope.Side) return Float;

   procedure Set_Anchor_And_Offset
     (Self                 : Godot.Control.Control;
      Side_Value           : Godot.Global_Scope.Side;
      Anchor               : Float;
      Offset               : Float;
      Push_Opposite_Anchor : Boolean := False);

   procedure Set_Begin (Self : Godot.Control.Control; Position : Godot.Vector2);

   procedure Set_End (Self : Godot.Control.Control; Position : Godot.Vector2);

   procedure Set_Position
     (Self         : Godot.Control.Control;
      Position     : Godot.Vector2;
      Keep_Offsets : Boolean := False);

   procedure Set_Size
     (Self         : Godot.Control.Control;
      Size         : Godot.Vector2;
      Keep_Offsets : Boolean := False);

   procedure Reset_Size (Self : Godot.Control.Control);

   procedure Set_Custom_Maximum_Size (Self : Godot.Control.Control; Size : Godot.Vector2);

   procedure Set_Custom_Minimum_Size (Self : Godot.Control.Control; Size : Godot.Vector2);

   procedure Set_Global_Position
     (Self         : Godot.Control.Control;
      Position     : Godot.Vector2;
      Keep_Offsets : Boolean := False);

   procedure Set_Rotation (Self : Godot.Control.Control; Radians : Float);

   procedure Set_Rotation_Degrees (Self : Godot.Control.Control; Degrees : Float);

   procedure Set_Scale (Self : Godot.Control.Control; Scale : Godot.Vector2);

   procedure Set_Pivot_Offset (Self : Godot.Control.Control; Pivot_Offset : Godot.Vector2);

   procedure Set_Pivot_Offset_Ratio (Self : Godot.Control.Control; Ratio : Godot.Vector2);

   function Get_Begin (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_End (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Position (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Size (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Rotation (Self : Godot.Control.Control) return Float;

   function Get_Rotation_Degrees (Self : Godot.Control.Control) return Float;

   function Get_Scale (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Pivot_Offset (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Pivot_Offset_Ratio (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Combined_Pivot_Offset (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Custom_Maximum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Custom_Minimum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Parent_Area_Size (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Global_Position (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Screen_Position (Self : Godot.Control.Control) return Godot.Vector2;

   function Get_Rect (Self : Godot.Control.Control) return Godot.Rect2;

   function Get_Global_Rect (Self : Godot.Control.Control) return Godot.Rect2;

   procedure Set_Focus_Mode (Self : Godot.Control.Control; Mode : Godot.Control.FocusMode);

   function Get_Focus_Mode (Self : Godot.Control.Control) return Godot.Control.FocusMode;

   function Get_Focus_Mode_With_Override (Self : Godot.Control.Control) return Godot.Control.FocusMode;

   procedure Set_Focus_Behavior_Recursive
     (Self                     : Godot.Control.Control;
      Focus_Behavior_Recursive : Godot.Control.FocusBehaviorRecursive);

   function Get_Focus_Behavior_Recursive (Self : Godot.Control.Control) return Godot.Control.FocusBehaviorRecursive;

   function Has_Focus (Self : Godot.Control.Control; Ignore_Hidden_Focus : Boolean := False) return Boolean;

   procedure Grab_Focus (Self : Godot.Control.Control; Hide_Focus : Boolean := False);

   procedure Release_Focus (Self : Godot.Control.Control);

   function Find_Prev_Valid_Focus (Self : Godot.Control.Control) return Godot.Control.Control'Class;

   function Find_Next_Valid_Focus (Self : Godot.Control.Control) return Godot.Control.Control'Class;

   function Find_Valid_Focus_Neighbor
     (Self       : Godot.Control.Control;
      Side_Value : Godot.Global_Scope.Side) return Godot.Control.Control'Class;

   procedure Play_Theme_Sound (Self : Godot.Control.Control; Stream : Godot.AudioStream.AudioStream'Class);

   procedure Set_H_Size_Flags (Self : Godot.Control.Control; Flags : Godot.Control.SizeFlags);

   function Get_H_Size_Flags (Self : Godot.Control.Control) return Godot.Control.SizeFlags;

   procedure Set_Stretch_Ratio (Self : Godot.Control.Control; Ratio : Float);

   function Get_Stretch_Ratio (Self : Godot.Control.Control) return Float;

   procedure Set_V_Size_Flags (Self : Godot.Control.Control; Flags : Godot.Control.SizeFlags);

   function Get_V_Size_Flags (Self : Godot.Control.Control) return Godot.Control.SizeFlags;

   procedure Set_Offset_Transform_Enabled (Self : Godot.Control.Control; Enabled : Boolean);

   function Is_Offset_Transform_Enabled (Self : Godot.Control.Control) return Boolean;

   procedure Set_Offset_Transform_Position (Self : Godot.Control.Control; Offset : Godot.Vector2);

   function Get_Offset_Transform_Position (Self : Godot.Control.Control) return Godot.Vector2;

   procedure Set_Offset_Transform_Position_Ratio (Self : Godot.Control.Control; Offset : Godot.Vector2);

   function Get_Offset_Transform_Position_Ratio (Self : Godot.Control.Control) return Godot.Vector2;

   procedure Set_Offset_Transform_Scale (Self : Godot.Control.Control; Scale : Godot.Vector2);

   function Get_Offset_Transform_Scale (Self : Godot.Control.Control) return Godot.Vector2;

   procedure Set_Offset_Transform_Rotation (Self : Godot.Control.Control; Rotation : Float);

   function Get_Offset_Transform_Rotation (Self : Godot.Control.Control) return Float;

   procedure Set_Offset_Transform_Pivot (Self : Godot.Control.Control; Pivot : Godot.Vector2);

   function Get_Offset_Transform_Pivot (Self : Godot.Control.Control) return Godot.Vector2;

   procedure Set_Offset_Transform_Pivot_Ratio (Self : Godot.Control.Control; Pivot : Godot.Vector2);

   function Get_Offset_Transform_Pivot_Ratio (Self : Godot.Control.Control) return Godot.Vector2;

   procedure Set_Offset_Transform_Visual_Only (Self : Godot.Control.Control; Enabled : Boolean);

   function Is_Offset_Transform_Visual_Only (Self : Godot.Control.Control) return Boolean;

   procedure Set_Theme (Self : Godot.Control.Control; Theme_Value : Godot.Theme.Theme'Class);

   function Get_Theme (Self : Godot.Control.Control) return Godot.Theme.Theme'Class;

   procedure Set_Theme_Type_Variation (Self : Godot.Control.Control; Theme_Type : Godot.StringName);

   function Get_Theme_Type_Variation (Self : Godot.Control.Control) return Godot.StringName;

   procedure Begin_Bulk_Theme_Override (Self : Godot.Control.Control);

   procedure End_Bulk_Theme_Override (Self : Godot.Control.Control);

   procedure Add_Theme_Icon_Override
     (Self    : Godot.Control.Control;
      Name    : Godot.StringName;
      Texture : Godot.Texture2D.Texture2D'Class);

   procedure Add_Theme_Stylebox_Override
     (Self           : Godot.Control.Control;
      Name           : Godot.StringName;
      Stylebox_Value : Godot.StyleBox.StyleBox'Class);

   procedure Add_Theme_Font_Override
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Font_Value : Godot.Font.Font'Class);

   procedure Add_Theme_Font_Size_Override
     (Self      : Godot.Control.Control;
      Name      : Godot.StringName;
      Font_Size : Integer);

   procedure Add_Theme_Color_Override
     (Self        : Godot.Control.Control;
      Name        : Godot.StringName;
      Color_Value : Godot.Color);

   procedure Add_Theme_Constant_Override
     (Self           : Godot.Control.Control;
      Name           : Godot.StringName;
      Constant_Value : Integer);

   procedure Add_Theme_Sound_Override
     (Self  : Godot.Control.Control;
      Name  : Godot.StringName;
      Audio : Godot.AudioStream.AudioStream'Class);

   procedure Remove_Theme_Icon_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   procedure Remove_Theme_Stylebox_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   procedure Remove_Theme_Font_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   procedure Remove_Theme_Font_Size_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   procedure Remove_Theme_Color_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   procedure Remove_Theme_Constant_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   procedure Remove_Theme_Sound_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   function Get_Theme_Icon
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Texture2D.Texture2D'Class;

   function Get_Theme_Stylebox
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.StyleBox.StyleBox'Class;

   function Get_Theme_Font
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Font.Font'Class;

   function Get_Theme_Font_Size
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Integer;

   function Get_Theme_Color
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Color;

   function Get_Theme_Constant
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Integer;

   function Get_Theme_Sound
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.AudioStream.AudioStream'Class;

   function Has_Theme_Icon_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   function Has_Theme_Stylebox_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   function Has_Theme_Font_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   function Has_Theme_Font_Size_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   function Has_Theme_Color_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   function Has_Theme_Constant_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   function Has_Theme_Sound_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   function Has_Theme_Icon
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Has_Theme_Stylebox
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Has_Theme_Font
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Has_Theme_Font_Size
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Has_Theme_Color
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Has_Theme_Constant
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Has_Theme_Sound
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Get_Theme_Default_Base_Scale (Self : Godot.Control.Control) return Float;

   function Get_Theme_Default_Font (Self : Godot.Control.Control) return Godot.Font.Font'Class;

   function Get_Theme_Default_Font_Size (Self : Godot.Control.Control) return Integer;

   function Get_Parent_Control (Self : Godot.Control.Control) return Godot.Control.Control'Class;

   procedure Set_H_Grow_Direction (Self : Godot.Control.Control; Direction : Godot.Control.GrowDirection);

   function Get_H_Grow_Direction (Self : Godot.Control.Control) return Godot.Control.GrowDirection;

   procedure Set_V_Grow_Direction (Self : Godot.Control.Control; Direction : Godot.Control.GrowDirection);

   function Get_V_Grow_Direction (Self : Godot.Control.Control) return Godot.Control.GrowDirection;

   procedure Set_Tooltip_Auto_Translate_Mode (Self : Godot.Control.Control; Mode : Godot.Node.AutoTranslateMode);

   function Get_Tooltip_Auto_Translate_Mode (Self : Godot.Control.Control) return Godot.Node.AutoTranslateMode;

   procedure Set_Tooltip_Text (Self : Godot.Control.Control; Hint : Godot.GString);

   function Get_Tooltip_Text (Self : Godot.Control.Control) return Godot.GString;

   function Get_Tooltip
     (Self        : Godot.Control.Control;
      At_Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Godot.GString;

   procedure Set_Translation_Context (Self : Godot.Control.Control; Context : Godot.StringName);

   function Get_Translation_Context (Self : Godot.Control.Control) return Godot.StringName;

   procedure Set_Default_Cursor_Shape (Self : Godot.Control.Control; Shape : Godot.Control.CursorShape);

   function Get_Default_Cursor_Shape (Self : Godot.Control.Control) return Godot.Control.CursorShape;

   function Get_Cursor_Shape
     (Self        : Godot.Control.Control;
      At_Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Godot.Control.CursorShape;

   procedure Set_Focus_Neighbor
     (Self       : Godot.Control.Control;
      Side_Value : Godot.Global_Scope.Side;
      Neighbor   : Godot.NodePath);

   function Get_Focus_Neighbor
     (Self       : Godot.Control.Control;
      Side_Value : Godot.Global_Scope.Side) return Godot.NodePath;

   procedure Set_Focus_Next (Self : Godot.Control.Control; Next : Godot.NodePath);

   function Get_Focus_Next (Self : Godot.Control.Control) return Godot.NodePath;

   procedure Set_Focus_Previous (Self : Godot.Control.Control; Previous : Godot.NodePath);

   function Get_Focus_Previous (Self : Godot.Control.Control) return Godot.NodePath;

   procedure Force_Drag
     (Self    : Godot.Control.Control;
      Data    : Godot.Variant;
      Preview : Godot.Control.Control'Class);

   procedure Accessibility_Drag (Self : Godot.Control.Control);

   procedure Accessibility_Drop (Self : Godot.Control.Control);

   procedure Set_Accessibility_Name (Self : Godot.Control.Control; Name : Godot.GString);

   function Get_Accessibility_Name (Self : Godot.Control.Control) return Godot.GString;

   procedure Set_Accessibility_Description (Self : Godot.Control.Control; Description : Godot.GString);

   function Get_Accessibility_Description (Self : Godot.Control.Control) return Godot.GString;

   procedure Set_Accessibility_Live
     (Self : Godot.Control.Control;
      Mode : Godot.AccessibilityServer.AccessibilityLiveMode);

   function Get_Accessibility_Live
     (Self : Godot.Control.Control) return Godot.AccessibilityServer.AccessibilityLiveMode;

   --  Godot types: Node_Path is Array[NodePath].
   procedure Set_Accessibility_Controls_Nodes (Self : Godot.Control.Control; Node_Path : Godot.GArray);

   --  Godot types: the result is Array[NodePath].
   function Get_Accessibility_Controls_Nodes (Self : Godot.Control.Control) return Godot.GArray;

   --  Godot types: Node_Path is Array[NodePath].
   procedure Set_Accessibility_Described_By_Nodes (Self : Godot.Control.Control; Node_Path : Godot.GArray);

   --  Godot types: the result is Array[NodePath].
   function Get_Accessibility_Described_By_Nodes (Self : Godot.Control.Control) return Godot.GArray;

   --  Godot types: Node_Path is Array[NodePath].
   procedure Set_Accessibility_Labeled_By_Nodes (Self : Godot.Control.Control; Node_Path : Godot.GArray);

   --  Godot types: the result is Array[NodePath].
   function Get_Accessibility_Labeled_By_Nodes (Self : Godot.Control.Control) return Godot.GArray;

   --  Godot types: Node_Path is Array[NodePath].
   procedure Set_Accessibility_Flow_To_Nodes (Self : Godot.Control.Control; Node_Path : Godot.GArray);

   --  Godot types: the result is Array[NodePath].
   function Get_Accessibility_Flow_To_Nodes (Self : Godot.Control.Control) return Godot.GArray;

   procedure Set_Mouse_Filter (Self : Godot.Control.Control; Filter : Godot.Control.MouseFilter);

   function Get_Mouse_Filter (Self : Godot.Control.Control) return Godot.Control.MouseFilter;

   function Get_Mouse_Filter_With_Override (Self : Godot.Control.Control) return Godot.Control.MouseFilter;

   procedure Set_Mouse_Behavior_Recursive
     (Self                     : Godot.Control.Control;
      Mouse_Behavior_Recursive : Godot.Control.MouseBehaviorRecursive);

   function Get_Mouse_Behavior_Recursive (Self : Godot.Control.Control) return Godot.Control.MouseBehaviorRecursive;

   procedure Set_Force_Pass_Scroll_Events (Self : Godot.Control.Control; Force_Pass_Scroll_Events : Boolean);

   function Is_Force_Pass_Scroll_Events (Self : Godot.Control.Control) return Boolean;

   procedure Set_Clip_Contents (Self : Godot.Control.Control; Enable : Boolean);

   function Is_Clipping_Contents (Self : Godot.Control.Control) return Boolean;

   procedure Grab_Click_Focus (Self : Godot.Control.Control);

   procedure Set_Drag_Forwarding
     (Self          : Godot.Control.Control;
      Drag_Func     : Godot.Callable;
      Can_Drop_Func : Godot.Callable;
      Drop_Func     : Godot.Callable);

   procedure Set_Drag_Preview (Self : Godot.Control.Control; Control_Value : Godot.Control.Control'Class);

   function Is_Drag_Successful (Self : Godot.Control.Control) return Boolean;

   procedure Warp_Mouse (Self : Godot.Control.Control; Position : Godot.Vector2);

   procedure Set_Shortcut_Context (Self : Godot.Control.Control; Node_Value : Godot.Node.Node'Class);

   function Get_Shortcut_Context (Self : Godot.Control.Control) return Godot.Node.Node'Class;

   procedure Update_Maximum_Size (Self : Godot.Control.Control);

   procedure Update_Minimum_Size (Self : Godot.Control.Control);

   procedure Set_Layout_Direction (Self : Godot.Control.Control; Direction : Godot.Control.LayoutDirection);

   function Get_Layout_Direction (Self : Godot.Control.Control) return Godot.Control.LayoutDirection;

   function Is_Layout_Rtl (Self : Godot.Control.Control) return Boolean;

   procedure Set_Auto_Translate (Self : Godot.Control.Control; Enable : Boolean);

   function Is_Auto_Translating (Self : Godot.Control.Control) return Boolean;

   procedure Set_Localize_Numeral_System (Self : Godot.Control.Control; Enable : Boolean);

   function Is_Localizing_Numeral_System (Self : Godot.Control.Control) return Boolean;

   --  Make Extended, an Ada type derived from Control, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Control.Control with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      Gui_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Draw :
        access procedure
          (Self : in out Extended) := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Control;
