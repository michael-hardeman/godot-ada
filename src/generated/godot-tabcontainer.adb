--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Popup;
with Godot.Runtime;
with Godot.TabBar;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Container;
with Godot.Virtuals.Control;
with Godot.Virtuals.Node;

package body Godot.TabContainer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TabContainer.TabContainer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TabContainer'Class is
   begin
      return TabContainer'Class (Runtime.Construct_Object ("TabContainer", TabContainer'Tag));
   end Create;

   Get_Tab_Count_Bind : Runtime.Method_Cache;

   function Get_Tab_Count (Self : Godot.TabContainer.TabContainer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tab_Count_Bind, "TabContainer", "get_tab_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Tab_Count;

   Set_Current_Tab_Bind : Runtime.Method_Cache;

   procedure Set_Current_Tab (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
   begin
      Runtime.Call (Set_Current_Tab_Bind, "TabContainer", "set_current_tab", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address], System.Null_Address);
   end Set_Current_Tab;

   Get_Current_Tab_Bind : Runtime.Method_Cache;

   function Get_Current_Tab (Self : Godot.TabContainer.TabContainer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Current_Tab_Bind, "TabContainer", "get_current_tab", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Current_Tab;

   Get_Previous_Tab_Bind : Runtime.Method_Cache;

   function Get_Previous_Tab (Self : Godot.TabContainer.TabContainer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Previous_Tab_Bind, "TabContainer", "get_previous_tab", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Previous_Tab;

   Select_Previous_Available_Bind : Runtime.Method_Cache;

   function Select_Previous_Available (Self : Godot.TabContainer.TabContainer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Select_Previous_Available_Bind, "TabContainer", "select_previous_available", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Select_Previous_Available;

   Select_Next_Available_Bind : Runtime.Method_Cache;

   function Select_Next_Available (Self : Godot.TabContainer.TabContainer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Select_Next_Available_Bind, "TabContainer", "select_next_available", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Select_Next_Available;

   Get_Current_Tab_Control_Bind : Runtime.Method_Cache;

   function Get_Current_Tab_Control (Self : Godot.TabContainer.TabContainer) return Godot.Control.Control'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Current_Tab_Control_Bind, "TabContainer", "get_current_tab_control", 2783021301,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.Control'Class (Runtime.Wrap (Result, Godot.Control.Control'Tag, Owned => False));
   end Get_Current_Tab_Control;

   Get_Tab_Bar_Bind : Runtime.Method_Cache;

   function Get_Tab_Bar (Self : Godot.TabContainer.TabContainer) return Godot.TabBar.TabBar'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Tab_Bar_Bind, "TabContainer", "get_tab_bar", 1865451809,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TabBar.TabBar'Class (Runtime.Wrap (Result, Godot.TabBar.TabBar'Tag, Owned => False));
   end Get_Tab_Bar;

   Get_Tab_Control_Bind : Runtime.Method_Cache;

   function Get_Tab_Control
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer) return Godot.Control.Control'Class is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Tab_Control_Bind, "TabContainer", "get_tab_control", 1065994134,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address], Result'Address);
      return Godot.Control.Control'Class (Runtime.Wrap (Result, Godot.Control.Control'Tag, Owned => False));
   end Get_Tab_Control;

   Set_Tab_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Alignment (Self : Godot.TabContainer.TabContainer; Alignment : Godot.TabBar.AlignmentMode) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 := Godot.TabBar.AlignmentMode'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Tab_Alignment_Bind, "TabContainer", "set_tab_alignment", 2413632353,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address], System.Null_Address);
   end Set_Tab_Alignment;

   Get_Tab_Alignment_Bind : Runtime.Method_Cache;

   function Get_Tab_Alignment (Self : Godot.TabContainer.TabContainer) return Godot.TabBar.AlignmentMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tab_Alignment_Bind, "TabContainer", "get_tab_alignment", 2178122193,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TabBar.AlignmentMode'Enum_Val (Result);
   end Get_Tab_Alignment;

   Set_Tab_Sizing_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Sizing (Self : Godot.TabContainer.TabContainer; Tab_Sizing : Godot.TabBar.SizingMode) is
      Tab_Sizing_Argument : aliased constant Interfaces.Integer_64 := Godot.TabBar.SizingMode'Enum_Rep (Tab_Sizing);
   begin
      Runtime.Call (Set_Tab_Sizing_Bind, "TabContainer", "set_tab_sizing", 3891044528,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Sizing_Argument'Address], System.Null_Address);
   end Set_Tab_Sizing;

   Get_Tab_Sizing_Bind : Runtime.Method_Cache;

   function Get_Tab_Sizing (Self : Godot.TabContainer.TabContainer) return Godot.TabBar.SizingMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tab_Sizing_Bind, "TabContainer", "get_tab_sizing", 2145546792,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TabBar.SizingMode'Enum_Val (Result);
   end Get_Tab_Sizing;

   Set_Tabs_Position_Bind : Runtime.Method_Cache;

   procedure Set_Tabs_Position
     (Self          : Godot.TabContainer.TabContainer;
      Tabs_Position : Godot.TabContainer.TabPosition) is
      Tabs_Position_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TabContainer.TabPosition'Enum_Rep (Tabs_Position);
   begin
      Runtime.Call (Set_Tabs_Position_Bind, "TabContainer", "set_tabs_position", 256673370,
         Runtime.Not_Null (Godot.Handle (Self)), [Tabs_Position_Argument'Address], System.Null_Address);
   end Set_Tabs_Position;

   Get_Tabs_Position_Bind : Runtime.Method_Cache;

   function Get_Tabs_Position (Self : Godot.TabContainer.TabContainer) return Godot.TabContainer.TabPosition is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tabs_Position_Bind, "TabContainer", "get_tabs_position", 919937023,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TabContainer.TabPosition'Enum_Val (Result);
   end Get_Tabs_Position;

   Set_Clip_Tabs_Bind : Runtime.Method_Cache;

   procedure Set_Clip_Tabs (Self : Godot.TabContainer.TabContainer; Clip_Tabs : Boolean) is
      Clip_Tabs_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Clip_Tabs);
   begin
      Runtime.Call (Set_Clip_Tabs_Bind, "TabContainer", "set_clip_tabs", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Clip_Tabs_Argument'Address], System.Null_Address);
   end Set_Clip_Tabs;

   Get_Clip_Tabs_Bind : Runtime.Method_Cache;

   function Get_Clip_Tabs (Self : Godot.TabContainer.TabContainer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Clip_Tabs_Bind, "TabContainer", "get_clip_tabs", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Clip_Tabs;

   Set_Tabs_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Tabs_Visible (Self : Godot.TabContainer.TabContainer; Visible : Boolean) is
      Visible_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Visible);
   begin
      Runtime.Call (Set_Tabs_Visible_Bind, "TabContainer", "set_tabs_visible", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Visible_Argument'Address], System.Null_Address);
   end Set_Tabs_Visible;

   Are_Tabs_Visible_Bind : Runtime.Method_Cache;

   function Are_Tabs_Visible (Self : Godot.TabContainer.TabContainer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Are_Tabs_Visible_Bind, "TabContainer", "are_tabs_visible", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Are_Tabs_Visible;

   Set_All_Tabs_In_Front_Bind : Runtime.Method_Cache;

   procedure Set_All_Tabs_In_Front (Self : Godot.TabContainer.TabContainer; Is_Front : Boolean) is
      Is_Front_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Front);
   begin
      Runtime.Call (Set_All_Tabs_In_Front_Bind, "TabContainer", "set_all_tabs_in_front", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Is_Front_Argument'Address], System.Null_Address);
   end Set_All_Tabs_In_Front;

   Is_All_Tabs_In_Front_Bind : Runtime.Method_Cache;

   function Is_All_Tabs_In_Front (Self : Godot.TabContainer.TabContainer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_All_Tabs_In_Front_Bind, "TabContainer", "is_all_tabs_in_front", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_All_Tabs_In_Front;

   Set_Tab_Title_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Title
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Title   : Godot.GString) is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
   begin
      Runtime.Call (Set_Tab_Title_Bind, "TabContainer", "set_tab_title", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address, Title.Value.Native'Address],
         System.Null_Address);
   end Set_Tab_Title;

   Get_Tab_Title_Bind : Runtime.Method_Cache;

   function Get_Tab_Title (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Godot.GString is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tab_Title_Bind, "TabContainer", "get_tab_title", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Tab_Title;

   Set_Tab_Tooltip_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Tooltip
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Tooltip : Godot.GString) is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
   begin
      Runtime.Call (Set_Tab_Tooltip_Bind, "TabContainer", "set_tab_tooltip", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address, Tooltip.Value.Native'Address],
         System.Null_Address);
   end Set_Tab_Tooltip;

   Get_Tab_Tooltip_Bind : Runtime.Method_Cache;

   function Get_Tab_Tooltip (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Godot.GString is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tab_Tooltip_Bind, "TabContainer", "get_tab_tooltip", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Tab_Tooltip;

   Set_Tab_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Icon
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Icon    : Godot.Texture2D.Texture2D'Class) is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Set_Tab_Icon_Bind, "TabContainer", "set_tab_icon", 666127730,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address, Icon_Argument'Address],
         System.Null_Address);
   end Set_Tab_Icon;

   Get_Tab_Icon_Bind : Runtime.Method_Cache;

   function Get_Tab_Icon
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer) return Godot.Texture2D.Texture2D'Class is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Tab_Icon_Bind, "TabContainer", "get_tab_icon", 3536238170,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Tab_Icon;

   Set_Tab_Icon_Max_Width_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Icon_Max_Width
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Width   : Integer) is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
   begin
      Runtime.Call (Set_Tab_Icon_Max_Width_Bind, "TabContainer", "set_tab_icon_max_width", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address, Width_Argument'Address],
         System.Null_Address);
   end Set_Tab_Icon_Max_Width;

   Get_Tab_Icon_Max_Width_Bind : Runtime.Method_Cache;

   function Get_Tab_Icon_Max_Width (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Integer is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tab_Icon_Max_Width_Bind, "TabContainer", "get_tab_icon_max_width", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Tab_Icon_Max_Width;

   Set_Tab_Disabled_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Disabled
     (Self     : Godot.TabContainer.TabContainer;
      Tab_Idx  : Integer;
      Disabled : Boolean) is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Set_Tab_Disabled_Bind, "TabContainer", "set_tab_disabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address, Disabled_Argument'Address],
         System.Null_Address);
   end Set_Tab_Disabled;

   Is_Tab_Disabled_Bind : Runtime.Method_Cache;

   function Is_Tab_Disabled (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Boolean is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Tab_Disabled_Bind, "TabContainer", "is_tab_disabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Tab_Disabled;

   Set_Tab_Hidden_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Hidden
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Hidden  : Boolean) is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hidden);
   begin
      Runtime.Call (Set_Tab_Hidden_Bind, "TabContainer", "set_tab_hidden", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address, Hidden_Argument'Address],
         System.Null_Address);
   end Set_Tab_Hidden;

   Is_Tab_Hidden_Bind : Runtime.Method_Cache;

   function Is_Tab_Hidden (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Boolean is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Tab_Hidden_Bind, "TabContainer", "is_tab_hidden", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Tab_Hidden;

   Set_Tab_Metadata_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Metadata
     (Self     : Godot.TabContainer.TabContainer;
      Tab_Idx  : Integer;
      Metadata : Godot.Variant) is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
   begin
      Runtime.Call (Set_Tab_Metadata_Bind, "TabContainer", "set_tab_metadata", 2152698145,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address, Metadata.Value.Native'Address],
         System.Null_Address);
   end Set_Tab_Metadata;

   Get_Tab_Metadata_Bind : Runtime.Method_Cache;

   function Get_Tab_Metadata (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Godot.Variant is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Tab_Metadata_Bind, "TabContainer", "get_tab_metadata", 4227898402,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Tab_Metadata;

   Set_Tab_Button_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Button_Icon
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Icon    : Godot.Texture2D.Texture2D'Class) is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Set_Tab_Button_Icon_Bind, "TabContainer", "set_tab_button_icon", 666127730,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address, Icon_Argument'Address],
         System.Null_Address);
   end Set_Tab_Button_Icon;

   Get_Tab_Button_Icon_Bind : Runtime.Method_Cache;

   function Get_Tab_Button_Icon
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer) return Godot.Texture2D.Texture2D'Class is
      Tab_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tab_Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Tab_Button_Icon_Bind, "TabContainer", "get_tab_button_icon", 3536238170,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Idx_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Tab_Button_Icon;

   Get_Tab_Idx_At_Point_Bind : Runtime.Method_Cache;

   function Get_Tab_Idx_At_Point (Self : Godot.TabContainer.TabContainer; Point : Godot.Vector2) return Integer is
      Point_Argument : aliased constant Godot.Vector2 := Point;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tab_Idx_At_Point_Bind, "TabContainer", "get_tab_idx_at_point", 3820158470,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Tab_Idx_At_Point;

   Get_Tab_Idx_From_Control_Bind : Runtime.Method_Cache;

   function Get_Tab_Idx_From_Control
     (Self          : Godot.TabContainer.TabContainer;
      Control_Value : Godot.Control.Control'Class) return Integer is
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tab_Idx_From_Control_Bind, "TabContainer", "get_tab_idx_from_control", 2787397975,
         Runtime.Not_Null (Godot.Handle (Self)), [Control_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Tab_Idx_From_Control;

   Set_Popup_Bind : Runtime.Method_Cache;

   procedure Set_Popup (Self : Godot.TabContainer.TabContainer; Popup : Godot.Node.Node'Class) is
      Popup_Argument : aliased constant System.Address := Godot.Handle (Popup);
   begin
      Runtime.Call (Set_Popup_Bind, "TabContainer", "set_popup", 1078189570, Runtime.Not_Null (Godot.Handle (Self)),
         [Popup_Argument'Address], System.Null_Address);
   end Set_Popup;

   Get_Popup_Bind : Runtime.Method_Cache;

   function Get_Popup (Self : Godot.TabContainer.TabContainer) return Godot.Popup.Popup'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Popup_Bind, "TabContainer", "get_popup", 111095082, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Popup.Popup'Class (Runtime.Wrap (Result, Godot.Popup.Popup'Tag, Owned => False));
   end Get_Popup;

   Set_Switch_On_Drag_Hover_Bind : Runtime.Method_Cache;

   procedure Set_Switch_On_Drag_Hover (Self : Godot.TabContainer.TabContainer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Switch_On_Drag_Hover_Bind, "TabContainer", "set_switch_on_drag_hover", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Switch_On_Drag_Hover;

   Get_Switch_On_Drag_Hover_Bind : Runtime.Method_Cache;

   function Get_Switch_On_Drag_Hover (Self : Godot.TabContainer.TabContainer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Switch_On_Drag_Hover_Bind, "TabContainer", "get_switch_on_drag_hover", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Switch_On_Drag_Hover;

   Set_Drag_To_Rearrange_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Drag_To_Rearrange_Enabled (Self : Godot.TabContainer.TabContainer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Drag_To_Rearrange_Enabled_Bind, "TabContainer", "set_drag_to_rearrange_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Drag_To_Rearrange_Enabled;

   Get_Drag_To_Rearrange_Enabled_Bind : Runtime.Method_Cache;

   function Get_Drag_To_Rearrange_Enabled (Self : Godot.TabContainer.TabContainer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Drag_To_Rearrange_Enabled_Bind, "TabContainer", "get_drag_to_rearrange_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Drag_To_Rearrange_Enabled;

   Set_Tabs_Rearrange_Group_Bind : Runtime.Method_Cache;

   procedure Set_Tabs_Rearrange_Group (Self : Godot.TabContainer.TabContainer; Group_Id : Integer) is
      Group_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Group_Id);
   begin
      Runtime.Call (Set_Tabs_Rearrange_Group_Bind, "TabContainer", "set_tabs_rearrange_group", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Group_Id_Argument'Address], System.Null_Address);
   end Set_Tabs_Rearrange_Group;

   Get_Tabs_Rearrange_Group_Bind : Runtime.Method_Cache;

   function Get_Tabs_Rearrange_Group (Self : Godot.TabContainer.TabContainer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tabs_Rearrange_Group_Bind, "TabContainer", "get_tabs_rearrange_group", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Tabs_Rearrange_Group;

   Set_Use_Hidden_Tabs_For_Min_Size_Bind : Runtime.Method_Cache;

   procedure Set_Use_Hidden_Tabs_For_Min_Size (Self : Godot.TabContainer.TabContainer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Use_Hidden_Tabs_For_Min_Size_Bind, "TabContainer", "set_use_hidden_tabs_for_min_size",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Use_Hidden_Tabs_For_Min_Size;

   Get_Use_Hidden_Tabs_For_Min_Size_Bind : Runtime.Method_Cache;

   function Get_Use_Hidden_Tabs_For_Min_Size (Self : Godot.TabContainer.TabContainer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Hidden_Tabs_For_Min_Size_Bind, "TabContainer", "get_use_hidden_tabs_for_min_size",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Hidden_Tabs_For_Min_Size;

   Set_Tab_Focus_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Focus_Mode (Self : Godot.TabContainer.TabContainer; Focus_Mode : Godot.Control.FocusMode) is
      Focus_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.FocusMode'Enum_Rep (Focus_Mode);
   begin
      Runtime.Call (Set_Tab_Focus_Mode_Bind, "TabContainer", "set_tab_focus_mode", 3232914922,
         Runtime.Not_Null (Godot.Handle (Self)), [Focus_Mode_Argument'Address], System.Null_Address);
   end Set_Tab_Focus_Mode;

   Get_Tab_Focus_Mode_Bind : Runtime.Method_Cache;

   function Get_Tab_Focus_Mode (Self : Godot.TabContainer.TabContainer) return Godot.Control.FocusMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tab_Focus_Mode_Bind, "TabContainer", "get_tab_focus_mode", 2132829277,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.FocusMode'Enum_Val (Result);
   end Get_Tab_Focus_Mode;

   Set_Deselect_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Deselect_Enabled (Self : Godot.TabContainer.TabContainer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Deselect_Enabled_Bind, "TabContainer", "set_deselect_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Deselect_Enabled;

   Get_Deselect_Enabled_Bind : Runtime.Method_Cache;

   function Get_Deselect_Enabled (Self : Godot.TabContainer.TabContainer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Deselect_Enabled_Bind, "TabContainer", "get_deselect_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Deselect_Enabled;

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
      Get_Allowed_Size_Flags_Horizontal_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := Get_Allowed_Size_Flags_Horizontal;
      procedure Get_Allowed_Size_Flags_Horizontal_Thunk
        is new Godot.Virtuals.Container.Get_Allowed_Size_Flags_Horizontal
          (Extended, Get_Allowed_Size_Flags_Horizontal_Callback);
      Get_Allowed_Size_Flags_Vertical_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := Get_Allowed_Size_Flags_Vertical;
      procedure Get_Allowed_Size_Flags_Vertical_Thunk
        is new Godot.Virtuals.Container.Get_Allowed_Size_Flags_Vertical
          (Extended, Get_Allowed_Size_Flags_Vertical_Callback);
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
         Class := Registry.New_Class (Name, "TabContainer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Allowed_Size_Flags_Horizontal /= null then
            Registry.Add_Virtual (Class, "_get_allowed_size_flags_horizontal",
              Get_Allowed_Size_Flags_Horizontal_Thunk'Unrestricted_Access);
         end if;
         if Get_Allowed_Size_Flags_Vertical /= null then
            Registry.Add_Virtual (Class, "_get_allowed_size_flags_vertical",
              Get_Allowed_Size_Flags_Vertical_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("TabContainer", Godot.TabContainer.TabContainer'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.TabContainer;
