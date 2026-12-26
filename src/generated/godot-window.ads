--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Signals;
with Godot.Viewport;
limited with Godot.AudioStream;
limited with Godot.DisplayServer;
limited with Godot.Font;
limited with Godot.InputEvent;
limited with Godot.StyleBox;
limited with Godot.Texture2D;
limited with Godot.Theme;

package Godot.Window is

   type Window is new Godot.Viewport.Viewport with null record;

   NOTIFICATION_VISIBILITY_CHANGED : constant := 30;
   NOTIFICATION_THEME_CHANGED : constant := 32;

   type Mode is
     (MODE_WINDOWED,
      MODE_MINIMIZED,
      MODE_MAXIMIZED,
      MODE_FULLSCREEN,
      MODE_EXCLUSIVE_FULLSCREEN);
   for Mode use
     (MODE_WINDOWED => 0,
      MODE_MINIMIZED => 1,
      MODE_MAXIMIZED => 2,
      MODE_FULLSCREEN => 3,
      MODE_EXCLUSIVE_FULLSCREEN => 4);
   for Mode'Size use 64;

   type Flags is
     (FLAG_RESIZE_DISABLED,
      FLAG_BORDERLESS,
      FLAG_ALWAYS_ON_TOP,
      FLAG_TRANSPARENT,
      FLAG_NO_FOCUS,
      FLAG_POPUP,
      FLAG_EXTEND_TO_TITLE,
      FLAG_MOUSE_PASSTHROUGH,
      FLAG_SHARP_CORNERS,
      FLAG_EXCLUDE_FROM_CAPTURE,
      FLAG_POPUP_WM_HINT,
      FLAG_MINIMIZE_DISABLED,
      FLAG_MAXIMIZE_DISABLED,
      FLAG_MAX);
   for Flags use
     (FLAG_RESIZE_DISABLED => 0,
      FLAG_BORDERLESS => 1,
      FLAG_ALWAYS_ON_TOP => 2,
      FLAG_TRANSPARENT => 3,
      FLAG_NO_FOCUS => 4,
      FLAG_POPUP => 5,
      FLAG_EXTEND_TO_TITLE => 6,
      FLAG_MOUSE_PASSTHROUGH => 7,
      FLAG_SHARP_CORNERS => 8,
      FLAG_EXCLUDE_FROM_CAPTURE => 9,
      FLAG_POPUP_WM_HINT => 10,
      FLAG_MINIMIZE_DISABLED => 11,
      FLAG_MAXIMIZE_DISABLED => 12,
      FLAG_MAX => 13);
   for Flags'Size use 64;

   type ContentScaleMode is
     (CONTENT_SCALE_MODE_DISABLED,
      CONTENT_SCALE_MODE_CANVAS_ITEMS,
      CONTENT_SCALE_MODE_VIEWPORT);
   for ContentScaleMode use
     (CONTENT_SCALE_MODE_DISABLED => 0,
      CONTENT_SCALE_MODE_CANVAS_ITEMS => 1,
      CONTENT_SCALE_MODE_VIEWPORT => 2);
   for ContentScaleMode'Size use 64;

   type ContentScaleAspect is
     (CONTENT_SCALE_ASPECT_IGNORE,
      CONTENT_SCALE_ASPECT_KEEP,
      CONTENT_SCALE_ASPECT_KEEP_WIDTH,
      CONTENT_SCALE_ASPECT_KEEP_HEIGHT,
      CONTENT_SCALE_ASPECT_EXPAND);
   for ContentScaleAspect use
     (CONTENT_SCALE_ASPECT_IGNORE => 0,
      CONTENT_SCALE_ASPECT_KEEP => 1,
      CONTENT_SCALE_ASPECT_KEEP_WIDTH => 2,
      CONTENT_SCALE_ASPECT_KEEP_HEIGHT => 3,
      CONTENT_SCALE_ASPECT_EXPAND => 4);
   for ContentScaleAspect'Size use 64;

   type ContentScaleStretch is
     (CONTENT_SCALE_STRETCH_FRACTIONAL,
      CONTENT_SCALE_STRETCH_INTEGER);
   for ContentScaleStretch use
     (CONTENT_SCALE_STRETCH_FRACTIONAL => 0,
      CONTENT_SCALE_STRETCH_INTEGER => 1);
   for ContentScaleStretch'Size use 64;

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

   type WindowInitialPosition is
     (WINDOW_INITIAL_POSITION_ABSOLUTE,
      WINDOW_INITIAL_POSITION_CENTER_PRIMARY_SCREEN,
      WINDOW_INITIAL_POSITION_CENTER_MAIN_WINDOW_SCREEN,
      WINDOW_INITIAL_POSITION_CENTER_OTHER_SCREEN,
      WINDOW_INITIAL_POSITION_CENTER_SCREEN_WITH_MOUSE_FOCUS,
      WINDOW_INITIAL_POSITION_CENTER_SCREEN_WITH_KEYBOARD_FOCUS);
   for WindowInitialPosition use
     (WINDOW_INITIAL_POSITION_ABSOLUTE => 0,
      WINDOW_INITIAL_POSITION_CENTER_PRIMARY_SCREEN => 1,
      WINDOW_INITIAL_POSITION_CENTER_MAIN_WINDOW_SCREEN => 2,
      WINDOW_INITIAL_POSITION_CENTER_OTHER_SCREEN => 3,
      WINDOW_INITIAL_POSITION_CENTER_SCREEN_WITH_MOUSE_FOCUS => 4,
      WINDOW_INITIAL_POSITION_CENTER_SCREEN_WITH_KEYBOARD_FOCUS => 5);
   for WindowInitialPosition'Size use 64;

   --  A new Window, like Window.new () in GDScript.
   function Create return Window'Class;

   procedure Set_Title (Self : Godot.Window.Window; Title : Godot.GString);

   function Get_Title (Self : Godot.Window.Window) return Godot.GString;

   procedure Set_Initial_Position (Self : Godot.Window.Window; Initial_Position : Godot.Window.WindowInitialPosition);

   function Get_Initial_Position (Self : Godot.Window.Window) return Godot.Window.WindowInitialPosition;

   procedure Set_Current_Screen (Self : Godot.Window.Window; Index : Integer);

   function Get_Current_Screen (Self : Godot.Window.Window) return Integer;

   procedure Set_Position (Self : Godot.Window.Window; Position : Godot.Vector2i);

   function Get_Position (Self : Godot.Window.Window) return Godot.Vector2i;

   procedure Move_To_Center (Self : Godot.Window.Window);

   procedure Set_Size (Self : Godot.Window.Window; Size : Godot.Vector2i);

   function Get_Size (Self : Godot.Window.Window) return Godot.Vector2i;

   procedure Reset_Size (Self : Godot.Window.Window);

   function Get_Position_With_Decorations (Self : Godot.Window.Window) return Godot.Vector2i;

   function Get_Size_With_Decorations (Self : Godot.Window.Window) return Godot.Vector2i;

   procedure Set_Max_Size (Self : Godot.Window.Window; Max_Size : Godot.Vector2i);

   function Get_Max_Size (Self : Godot.Window.Window) return Godot.Vector2i;

   procedure Set_Min_Size (Self : Godot.Window.Window; Min_Size : Godot.Vector2i);

   function Get_Min_Size (Self : Godot.Window.Window) return Godot.Vector2i;

   procedure Set_Mode (Self : Godot.Window.Window; Mode_Value : Godot.Window.Mode);

   function Get_Mode (Self : Godot.Window.Window) return Godot.Window.Mode;

   procedure Set_Flag
     (Self    : Godot.Window.Window;
      Flag    : Godot.Window.Flags;
      Enabled : Boolean);

   function Get_Flag (Self : Godot.Window.Window; Flag : Godot.Window.Flags) return Boolean;

   procedure Set_Hdr_Output_Requested (Self : Godot.Window.Window; Requested : Boolean);

   function Is_Hdr_Output_Requested (Self : Godot.Window.Window) return Boolean;

   function Get_Output_Max_Linear_Value (Self : Godot.Window.Window) return Float;

   procedure Set_Fullscreen_Shortcut_Enabled (Self : Godot.Window.Window; Enabled : Boolean);

   function Is_Fullscreen_Shortcut_Enabled (Self : Godot.Window.Window) return Boolean;

   function Is_Maximize_Allowed (Self : Godot.Window.Window) return Boolean;

   procedure Request_Attention (Self : Godot.Window.Window);

   procedure Set_Taskbar_Progress_Value (Self : Godot.Window.Window; Value : Float);

   procedure Set_Taskbar_Progress_State (Self : Godot.Window.Window; State : Godot.DisplayServer.ProgressState);

   procedure Move_To_Foreground (Self : Godot.Window.Window);

   procedure Set_Visible (Self : Godot.Window.Window; Visible : Boolean);

   function Is_Visible (Self : Godot.Window.Window) return Boolean;

   procedure Hide (Self : Godot.Window.Window);

   procedure Show (Self : Godot.Window.Window);

   procedure Set_Transient (Self : Godot.Window.Window; Transient : Boolean);

   function Is_Transient (Self : Godot.Window.Window) return Boolean;

   procedure Set_Transient_To_Focused (Self : Godot.Window.Window; Enable : Boolean);

   function Is_Transient_To_Focused (Self : Godot.Window.Window) return Boolean;

   procedure Set_Exclusive (Self : Godot.Window.Window; Exclusive : Boolean);

   function Is_Exclusive (Self : Godot.Window.Window) return Boolean;

   procedure Set_Unparent_When_Invisible (Self : Godot.Window.Window; Unparent : Boolean);

   function Can_Draw (Self : Godot.Window.Window) return Boolean;

   function Has_Focus (Self : Godot.Window.Window) return Boolean;

   procedure Grab_Focus (Self : Godot.Window.Window);

   procedure Start_Drag (Self : Godot.Window.Window);

   procedure Start_Resize (Self : Godot.Window.Window; Edge : Godot.DisplayServer.WindowResizeEdge);

   procedure Set_Ime_Active (Self : Godot.Window.Window; Active : Boolean);

   procedure Set_Ime_Position (Self : Godot.Window.Window; Position : Godot.Vector2i);

   procedure Set_Ime_Rect (Self : Godot.Window.Window; Rect : Godot.Rect2i);

   function Is_Embedded (Self : Godot.Window.Window) return Boolean;

   function Get_Contents_Minimum_Size (Self : Godot.Window.Window) return Godot.Vector2;

   procedure Set_Force_Native (Self : Godot.Window.Window; Force_Native : Boolean);

   function Get_Force_Native (Self : Godot.Window.Window) return Boolean;

   procedure Set_Content_Scale_Size (Self : Godot.Window.Window; Size : Godot.Vector2i);

   function Get_Content_Scale_Size (Self : Godot.Window.Window) return Godot.Vector2i;

   procedure Set_Content_Scale_Mode (Self : Godot.Window.Window; Mode : Godot.Window.ContentScaleMode);

   function Get_Content_Scale_Mode (Self : Godot.Window.Window) return Godot.Window.ContentScaleMode;

   procedure Set_Content_Scale_Aspect (Self : Godot.Window.Window; Aspect : Godot.Window.ContentScaleAspect);

   function Get_Content_Scale_Aspect (Self : Godot.Window.Window) return Godot.Window.ContentScaleAspect;

   procedure Set_Content_Scale_Stretch (Self : Godot.Window.Window; Stretch : Godot.Window.ContentScaleStretch);

   function Get_Content_Scale_Stretch (Self : Godot.Window.Window) return Godot.Window.ContentScaleStretch;

   procedure Set_Nonclient_Area (Self : Godot.Window.Window; Area : Godot.Rect2i);

   function Get_Nonclient_Area (Self : Godot.Window.Window) return Godot.Rect2i;

   procedure Set_Keep_Title_Visible (Self : Godot.Window.Window; Title_Visible : Boolean);

   function Get_Keep_Title_Visible (Self : Godot.Window.Window) return Boolean;

   procedure Set_Content_Scale_Factor (Self : Godot.Window.Window; Factor : Float);

   function Get_Content_Scale_Factor (Self : Godot.Window.Window) return Float;

   procedure Set_Mouse_Passthrough_Polygon (Self : Godot.Window.Window; Polygon : Godot.PackedVector2Array);

   function Get_Mouse_Passthrough_Polygon (Self : Godot.Window.Window) return Godot.PackedVector2Array;

   procedure Set_Wrap_Controls (Self : Godot.Window.Window; Enable : Boolean);

   function Is_Wrapping_Controls (Self : Godot.Window.Window) return Boolean;

   procedure Child_Controls_Changed (Self : Godot.Window.Window);

   procedure Set_Theme (Self : Godot.Window.Window; Theme_Value : Godot.Theme.Theme'Class);

   function Get_Theme (Self : Godot.Window.Window) return Godot.Theme.Theme'Class;

   procedure Set_Theme_Type_Variation (Self : Godot.Window.Window; Theme_Type : Godot.StringName);

   function Get_Theme_Type_Variation (Self : Godot.Window.Window) return Godot.StringName;

   procedure Begin_Bulk_Theme_Override (Self : Godot.Window.Window);

   procedure End_Bulk_Theme_Override (Self : Godot.Window.Window);

   procedure Add_Theme_Icon_Override
     (Self    : Godot.Window.Window;
      Name    : Godot.StringName;
      Texture : Godot.Texture2D.Texture2D'Class);

   procedure Add_Theme_Stylebox_Override
     (Self           : Godot.Window.Window;
      Name           : Godot.StringName;
      Stylebox_Value : Godot.StyleBox.StyleBox'Class);

   procedure Add_Theme_Font_Override
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Font_Value : Godot.Font.Font'Class);

   procedure Add_Theme_Font_Size_Override
     (Self      : Godot.Window.Window;
      Name      : Godot.StringName;
      Font_Size : Integer);

   procedure Add_Theme_Color_Override
     (Self        : Godot.Window.Window;
      Name        : Godot.StringName;
      Color_Value : Godot.Color);

   procedure Add_Theme_Constant_Override
     (Self           : Godot.Window.Window;
      Name           : Godot.StringName;
      Constant_Value : Integer);

   procedure Add_Theme_Sound_Override
     (Self  : Godot.Window.Window;
      Name  : Godot.StringName;
      Sound : Godot.AudioStream.AudioStream'Class);

   procedure Remove_Theme_Icon_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   procedure Remove_Theme_Stylebox_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   procedure Remove_Theme_Font_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   procedure Remove_Theme_Font_Size_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   procedure Remove_Theme_Color_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   procedure Remove_Theme_Constant_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   procedure Remove_Theme_Sound_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   function Get_Theme_Icon
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Texture2D.Texture2D'Class;

   function Get_Theme_Stylebox
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.StyleBox.StyleBox'Class;

   function Get_Theme_Font
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Font.Font'Class;

   function Get_Theme_Font_Size
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Integer;

   function Get_Theme_Color
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Color;

   function Get_Theme_Constant
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Integer;

   function Get_Theme_Sound
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.AudioStream.AudioStream'Class;

   function Has_Theme_Icon_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   function Has_Theme_Stylebox_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   function Has_Theme_Font_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   function Has_Theme_Font_Size_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   function Has_Theme_Color_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   function Has_Theme_Constant_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   function Has_Theme_Sound_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   function Has_Theme_Icon
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Has_Theme_Stylebox
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Has_Theme_Font
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Has_Theme_Font_Size
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Has_Theme_Color
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Has_Theme_Constant
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Has_Theme_Sound
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   function Get_Theme_Default_Base_Scale (Self : Godot.Window.Window) return Float;

   function Get_Theme_Default_Font (Self : Godot.Window.Window) return Godot.Font.Font'Class;

   function Get_Theme_Default_Font_Size (Self : Godot.Window.Window) return Integer;

   function Get_Window_Id (Self : Godot.Window.Window) return Integer;

   procedure Set_Accessibility_Name (Self : Godot.Window.Window; Name : Godot.GString);

   function Get_Accessibility_Name (Self : Godot.Window.Window) return Godot.GString;

   procedure Set_Accessibility_Description (Self : Godot.Window.Window; Description : Godot.GString);

   function Get_Accessibility_Description (Self : Godot.Window.Window) return Godot.GString;

   function Get_Focused_Window return Godot.Window.Window'Class;

   procedure Set_Layout_Direction (Self : Godot.Window.Window; Direction : Godot.Window.LayoutDirection);

   function Get_Layout_Direction (Self : Godot.Window.Window) return Godot.Window.LayoutDirection;

   function Is_Layout_Rtl (Self : Godot.Window.Window) return Boolean;

   procedure Set_Auto_Translate (Self : Godot.Window.Window; Enable : Boolean);

   function Is_Auto_Translating (Self : Godot.Window.Window) return Boolean;

   procedure Set_Use_Font_Oversampling (Self : Godot.Window.Window; Enable : Boolean);

   function Is_Using_Font_Oversampling (Self : Godot.Window.Window) return Boolean;

   procedure Popup (Self : Godot.Window.Window; Rect : Godot.Rect2i := Godot.Rect2i'((0, 0), (0, 0)));

   procedure Popup_On_Parent (Self : Godot.Window.Window; Parent_Rect : Godot.Rect2i);

   procedure Popup_Centered (Self : Godot.Window.Window; Minsize : Godot.Vector2i := Godot.Vector2i'(0, 0));

   procedure Popup_Centered_Ratio (Self : Godot.Window.Window; Ratio : Float := 0.8);

   procedure Popup_Centered_Clamped
     (Self           : Godot.Window.Window;
      Minsize        : Godot.Vector2i := Godot.Vector2i'(0, 0);
      Fallback_Ratio : Float := 0.75);

   procedure Popup_Exclusive
     (Self      : Godot.Window.Window;
      From_Node : Godot.Node.Node'Class;
      Rect      : Godot.Rect2i := Godot.Rect2i'((0, 0), (0, 0)));

   procedure Popup_Exclusive_On_Parent
     (Self        : Godot.Window.Window;
      From_Node   : Godot.Node.Node'Class;
      Parent_Rect : Godot.Rect2i);

   procedure Popup_Exclusive_Centered
     (Self      : Godot.Window.Window;
      From_Node : Godot.Node.Node'Class;
      Minsize   : Godot.Vector2i := Godot.Vector2i'(0, 0));

   procedure Popup_Exclusive_Centered_Ratio
     (Self      : Godot.Window.Window;
      From_Node : Godot.Node.Node'Class;
      Ratio     : Float := 0.8);

   procedure Popup_Exclusive_Centered_Clamped
     (Self           : Godot.Window.Window;
      From_Node      : Godot.Node.Node'Class;
      Minsize        : Godot.Vector2i := Godot.Vector2i'(0, 0);
      Fallback_Ratio : Float := 0.75);

   --  Make Extended, an Ada type derived from Window, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Window.Window with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Contents_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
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

end Godot.Window;
