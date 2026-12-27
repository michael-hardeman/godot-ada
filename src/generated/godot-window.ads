--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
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

   --  Base class for all windows, dialogs, and popups.
   --
   --  A node that creates a window. The window can either be a native system window or embedded inside another
   --  Window (see Viewport.gui_embed_subwindows).
   --  At runtime, Windows will not close automatically when requested. You need to handle it manually using the
   --  close_requested signal (this applies both to pressing the close button and clicking outside of a popup).
   type Window is new Godot.Viewport.Viewport with null record;

   --  Emitted when Window's visibility changes, right before visibility_changed.
   NOTIFICATION_VISIBILITY_CHANGED : constant := 30;
   --  Sent when the node needs to refresh its theme items. This happens in one of the following cases:
   --  - The theme property is changed on this node or any of its ancestors.
   --  - The theme_type_variation property is changed on this node.
   --  - The node enters the scene tree.
   --  Note: As an optimization, this notification won't be sent from changes that occur while this node is
   --  outside of the scene tree. Instead, all of the theme item updates can be applied at once when the node
   --  enters the scene tree.
   NOTIFICATION_THEME_CHANGED : constant := 32;

   type Mode is
      --  Windowed mode, i.e. Window doesn't occupy the whole screen (unless set to the size of the screen).
     (MODE_WINDOWED,
      --  Minimized window mode, i.e. Window is not visible and available on window manager's window list.
      --  Normally happens when the minimize button is pressed.
      MODE_MINIMIZED,
      --  Maximized window mode, i.e. Window will occupy whole screen area except task bar and still display
      --  its borders. Normally happens when the maximize button is pressed.
      MODE_MAXIMIZED,
      --  Full screen mode with full multi-window support.
      --  Full screen window covers the entire display area of a screen and has no decorations. The display's
      --  video mode is not changed.
      --  On Android: This enables immersive mode.
      --  On macOS: A new desktop is used to display the running project.
      --  Note: Regardless of the platform, enabling full screen will change the window size to match the
      --  monitor's size. Therefore, make sure your project supports multiple resolutions
      --  ($DOCS_URL/tutorials/rendering/multiple_resolutions.html) when enabling full screen mode.
      MODE_FULLSCREEN,
      --  A single window full screen mode. This mode has less overhead, but only one window can be open on a
      --  given screen at a time (opening a child window or application switching will trigger a full screen
      --  transition).
      --  Full screen window covers the entire display area of a screen and has no border or decorations. The
      --  display's video mode is not changed.
      --  Note: This mode might not work with screen recording software.
      --  On Android: This enables immersive mode.
      --  On Windows: Depending on video driver, full screen transition might cause screens to go black for a
      --  moment.
      --  On macOS: A new desktop is used to display the running project. Exclusive full screen mode prevents
      --  Dock and Menu from showing up when the mouse pointer is hovering the edge of the screen.
      --  On Linux (X11): Exclusive full screen mode bypasses compositor.
      --  On Linux (Wayland): Equivalent to MODE_FULLSCREEN.
      --  Note: Regardless of the platform, enabling full screen will change the window size to match the
      --  monitor's size. Therefore, make sure your project supports multiple resolutions
      --  ($DOCS_URL/tutorials/rendering/multiple_resolutions.html) when enabling full screen mode.
      MODE_EXCLUSIVE_FULLSCREEN);
   for Mode use
     (MODE_WINDOWED => 0,
      MODE_MINIMIZED => 1,
      MODE_MAXIMIZED => 2,
      MODE_FULLSCREEN => 3,
      MODE_EXCLUSIVE_FULLSCREEN => 4);
   for Mode'Size use 64;

   type Flags is
      --  The window can't be resized by dragging its resize grip. It's still possible to resize the window
      --  using size. This flag is ignored for full screen windows. Set with unresizable.
      --  Note: This flag is implemented on Linux (X11), macOS, Windows, and embedded windows.
     (FLAG_RESIZE_DISABLED,
      --  The window do not have native title bar and other decorations. This flag is ignored for full-screen
      --  windows. Set with borderless.
      --  Note: This flag is implemented on Linux (X11/Wayland), macOS, Windows, and embedded windows.
      FLAG_BORDERLESS,
      --  The window is floating on top of all other windows. This flag is ignored for full-screen windows.
      --  Set with always_on_top.
      --  Note: This flag is implemented on Linux (X11), macOS, Windows, and embedded windows.
      FLAG_ALWAYS_ON_TOP,
      --  The window background can be transparent. Set with transparent.
      --  Note: This flag has no effect if either
      --  ProjectSettings.display/window/per_pixel_transparency/allowed, or the window's
      --  Viewport.transparent_bg is set to false.
      --  Note: Transparency support is implemented on Linux (X11/Wayland), macOS, Windows, and embedded
      --  windows.
      FLAG_TRANSPARENT,
      --  The window can't be focused. No-focus window will ignore all input, except mouse clicks. Set with
      --  unfocusable.
      --  Note: This flag is implemented on Linux (X11), macOS, Windows, and embedded windows.
      FLAG_NO_FOCUS,
      --  Window is part of menu or OptionButton dropdown. This flag can't be changed when the window is
      --  visible. An active popup window will exclusively receive all input, without stealing focus from its
      --  parent. Popup windows are automatically closed when uses click outside it, or when an application is
      --  switched. Popup window must have transient parent set (see transient).
      --  Note: This flag is implemented on Linux (X11/Wayland), macOS, Windows, and embedded Popup windows.
      FLAG_POPUP,
      --  Window content is expanded to the full size of the window. Unlike borderless window, the frame is
      --  left intact and can be used to resize the window, title bar is transparent, but have
      --  minimize/maximize/close buttons. Set with extend_to_title.
      --  Note: This flag has no effect in embedded windows.
      --  Note: This flag is implemented only on macOS.
      FLAG_EXTEND_TO_TITLE,
      --  All mouse events are passed to the underlying window of the same application.
      --  Note: This flag has no effect in embedded windows.
      --  Note: This flag is implemented on Linux (X11/Wayland), macOS, Windows.
      FLAG_MOUSE_PASSTHROUGH,
      --  Window style is overridden, forcing sharp corners.
      --  Note: This flag has no effect in embedded windows.
      --  Note: This flag is implemented only on Windows (11).
      FLAG_SHARP_CORNERS,
      --  Windows is excluded from screenshots taken by DisplayServer.Screen_Get_Image,
      --  DisplayServer.Screen_Get_Image_Rect, and DisplayServer.Screen_Get_Pixel.
      --  Note: This flag has no effect in embedded windows.
      --  Note: This flag is implemented on macOS and Windows (10, 20H1).
      --  Note: Setting this flag will prevent standard screenshot methods from capturing a window image, but
      --  does NOT guarantee that other apps won't be able to capture an image. It should not be used as a DRM
      --  or security measure.
      FLAG_EXCLUDE_FROM_CAPTURE,
      --  Signals the window manager that this window is supposed to be an implementation-defined "popup"
      --  (usually a floating, borderless, untileable and immovable child window).
      --  Note: This flag has no effect in embedded windows.
      --  Note: This flag is implemented on Linux (Wayland).
      FLAG_POPUP_WM_HINT,
      --  Window minimize button is disabled.
      --  Note: This flag has no effect in embedded windows.
      --  Note: This flag is implemented on Linux (X11), macOS, and Windows.
      FLAG_MINIMIZE_DISABLED,
      --  Window maximize button is disabled.
      --  Note: This flag has no effect in embedded windows.
      --  Note: This flag is implemented on Linux (X11), macOS, and Windows.
      FLAG_MAXIMIZE_DISABLED,
      --  Max value of the Flags.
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
      --  The content will not be scaled to match the Window's size (content_scale_size is ignored).
     (CONTENT_SCALE_MODE_DISABLED,
      --  The content will be rendered at the target size. This is more performance-expensive than
      --  CONTENT_SCALE_MODE_VIEWPORT, but provides better results.
      CONTENT_SCALE_MODE_CANVAS_ITEMS,
      --  The content will be rendered at the base size and then scaled to the target size. More performant
      --  than CONTENT_SCALE_MODE_CANVAS_ITEMS, but results in pixelated image.
      CONTENT_SCALE_MODE_VIEWPORT);
   for ContentScaleMode use
     (CONTENT_SCALE_MODE_DISABLED => 0,
      CONTENT_SCALE_MODE_CANVAS_ITEMS => 1,
      CONTENT_SCALE_MODE_VIEWPORT => 2);
   for ContentScaleMode'Size use 64;

   type ContentScaleAspect is
      --  The aspect will be ignored. Scaling will simply stretch the content to fit the target size.
     (CONTENT_SCALE_ASPECT_IGNORE,
      --  The content's aspect will be preserved. If the target size has different aspect from the base one,
      --  the image will be centered and black bars will appear on left and right sides.
      CONTENT_SCALE_ASPECT_KEEP,
      --  The content can be expanded vertically. Scaling horizontally will result in keeping the width ratio
      --  and then black bars on left and right sides.
      CONTENT_SCALE_ASPECT_KEEP_WIDTH,
      --  The content can be expanded horizontally. Scaling vertically will result in keeping the height ratio
      --  and then black bars on top and bottom sides.
      CONTENT_SCALE_ASPECT_KEEP_HEIGHT,
      --  The content's aspect will be preserved. If the target size has different aspect from the base one,
      --  the content will stay in the top-left corner and add an extra visible area in the stretched space.
      CONTENT_SCALE_ASPECT_EXPAND);
   for ContentScaleAspect use
     (CONTENT_SCALE_ASPECT_IGNORE => 0,
      CONTENT_SCALE_ASPECT_KEEP => 1,
      CONTENT_SCALE_ASPECT_KEEP_WIDTH => 2,
      CONTENT_SCALE_ASPECT_KEEP_HEIGHT => 3,
      CONTENT_SCALE_ASPECT_EXPAND => 4);
   for ContentScaleAspect'Size use 64;

   type ContentScaleStretch is
      --  The content will be stretched according to a fractional factor. This fills all the space available
      --  in the window, but allows "pixel wobble" to occur due to uneven pixel scaling.
     (CONTENT_SCALE_STRETCH_FRACTIONAL,
      --  The content will be stretched only according to an integer factor, preserving sharp pixels. This may
      --  leave a black background visible on the window's edges depending on the window size.
      CONTENT_SCALE_STRETCH_INTEGER);
   for ContentScaleStretch use
     (CONTENT_SCALE_STRETCH_FRACTIONAL => 0,
      CONTENT_SCALE_STRETCH_INTEGER => 1);
   for ContentScaleStretch'Size use 64;

   type LayoutDirection is
      --  Automatic layout direction, determined from the parent window layout direction.
     (LAYOUT_DIRECTION_INHERITED,
      --  Automatic layout direction, determined from the current locale.
      LAYOUT_DIRECTION_APPLICATION_LOCALE,
      --  Left-to-right layout direction.
      LAYOUT_DIRECTION_LTR,
      --  Right-to-left layout direction.
      LAYOUT_DIRECTION_RTL,
      --  Automatic layout direction, determined from the system locale.
      LAYOUT_DIRECTION_SYSTEM_LOCALE,
      --  Represents the size of the LayoutDirection enum.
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
      --  Initial window position is determined by position.
     (WINDOW_INITIAL_POSITION_ABSOLUTE,
      --  Initial window position is the center of the primary screen.
      WINDOW_INITIAL_POSITION_CENTER_PRIMARY_SCREEN,
      --  Initial window position is the center of the main window screen.
      WINDOW_INITIAL_POSITION_CENTER_MAIN_WINDOW_SCREEN,
      --  Initial window position is the center of current_screen screen.
      WINDOW_INITIAL_POSITION_CENTER_OTHER_SCREEN,
      --  Initial window position is the center of the screen containing the mouse pointer.
      WINDOW_INITIAL_POSITION_CENTER_SCREEN_WITH_MOUSE_FOCUS,
      --  Initial window position is the center of the screen containing the window with the keyboard focus.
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

   --  The window's title. If the Window is native, title styles set in Theme will have no effect. If empty, some
   --  dialogs may use a default title.
   procedure Set_Title (Self : Godot.Window.Window; Title : Godot.GString);

   --  The window's title. If the Window is native, title styles set in Theme will have no effect. If empty, some
   --  dialogs may use a default title.
   function Get_Title (Self : Godot.Window.Window) return Godot.GString;

   --  Specifies the initial type of position for the Window.
   procedure Set_Initial_Position (Self : Godot.Window.Window; Initial_Position : Godot.Window.WindowInitialPosition);

   --  Specifies the initial type of position for the Window.
   function Get_Initial_Position (Self : Godot.Window.Window) return Godot.Window.WindowInitialPosition;

   --  The screen the window is currently on.
   procedure Set_Current_Screen (Self : Godot.Window.Window; Index : Integer);

   --  The screen the window is currently on.
   function Get_Current_Screen (Self : Godot.Window.Window) return Integer;

   --  The window's position in pixels.
   --  If ProjectSettings.display/window/subwindows/embed_subwindows is false, the position is in absolute screen
   --  coordinates. This typically applies to editor plugins. If the setting is true, the window's position is in
   --  the coordinates of its parent Viewport.
   --  Note: This property only works if initial_position is set to WINDOW_INITIAL_POSITION_ABSOLUTE.
   procedure Set_Position (Self : Godot.Window.Window; Position : Godot.Vector2i);

   --  The window's position in pixels.
   --  If ProjectSettings.display/window/subwindows/embed_subwindows is false, the position is in absolute screen
   --  coordinates. This typically applies to editor plugins. If the setting is true, the window's position is in
   --  the coordinates of its parent Viewport.
   --  Note: This property only works if initial_position is set to WINDOW_INITIAL_POSITION_ABSOLUTE.
   function Get_Position (Self : Godot.Window.Window) return Godot.Vector2i;

   --  Centers the window in the current screen. If the window is embedded, it is centered in the embedder
   --  Viewport instead.
   procedure Move_To_Center (Self : Godot.Window.Window);

   --  The window's size in pixels. See also content_scale_size, which doesn't set the window's physical size but
   --  affects how scaling works relative to the current content_scale_mode.
   procedure Set_Size (Self : Godot.Window.Window; Size : Godot.Vector2i);

   --  The window's size in pixels. See also content_scale_size, which doesn't set the window's physical size but
   --  affects how scaling works relative to the current content_scale_mode.
   function Get_Size (Self : Godot.Window.Window) return Godot.Vector2i;

   --  Resets the size to the minimum size, which is the max of min_size and (if wrap_controls is enabled)
   --  Get_Contents_Minimum_Size. This is equivalent to calling set_size(Vector2i()) (or any size below the
   --  minimum).
   procedure Reset_Size (Self : Godot.Window.Window);

   --  Returns the window's position including its border.
   --  Note: If visible is false, this method returns the same value as position.
   function Get_Position_With_Decorations (Self : Godot.Window.Window) return Godot.Vector2i;

   --  Returns the window's size including its border.
   --  Note: If visible is false, this method returns the same value as size.
   function Get_Size_With_Decorations (Self : Godot.Window.Window) return Godot.Vector2i;

   --  If non-zero, the Window can't be resized to be bigger than this size.
   --  Note: This property will be ignored if the value is lower than min_size.
   procedure Set_Max_Size (Self : Godot.Window.Window; Max_Size : Godot.Vector2i);

   --  If non-zero, the Window can't be resized to be bigger than this size.
   --  Note: This property will be ignored if the value is lower than min_size.
   function Get_Max_Size (Self : Godot.Window.Window) return Godot.Vector2i;

   --  If non-zero, the Window can't be resized to be smaller than this size.
   --  Note: This property will be ignored in favor of Get_Contents_Minimum_Size if wrap_controls is enabled and
   --  if its size is bigger.
   procedure Set_Min_Size (Self : Godot.Window.Window; Min_Size : Godot.Vector2i);

   --  If non-zero, the Window can't be resized to be smaller than this size.
   --  Note: This property will be ignored in favor of Get_Contents_Minimum_Size if wrap_controls is enabled and
   --  if its size is bigger.
   function Get_Min_Size (Self : Godot.Window.Window) return Godot.Vector2i;

   --  Set's the window's current mode.
   --  Note: Fullscreen mode is not exclusive full screen on Windows and Linux.
   --  Note: This method only works with native windows, i.e. the main window and Window-derived nodes when
   --  Viewport.gui_embed_subwindows is disabled in the main viewport.
   procedure Set_Mode (Self : Godot.Window.Window; Mode_Value : Godot.Window.Mode);

   --  Set's the window's current mode.
   --  Note: Fullscreen mode is not exclusive full screen on Windows and Linux.
   --  Note: This method only works with native windows, i.e. the main window and Window-derived nodes when
   --  Viewport.gui_embed_subwindows is disabled in the main viewport.
   function Get_Mode (Self : Godot.Window.Window) return Godot.Window.Mode;

   --  Sets a specified window flag.
   procedure Set_Flag
     (Self    : Godot.Window.Window;
      Flag    : Godot.Window.Flags;
      Enabled : Boolean);

   --  Returns true if the Flag is set.
   function Get_Flag (Self : Godot.Window.Window; Flag : Godot.Window.Flags) return Boolean;

   --  If true, requests HDR output for the Window, falling back to SDR if not supported, and automatically
   --  switching between HDR and SDR as the window moves between screens, screen capabilities change, or system
   --  settings are modified. This will internally force Viewport.use_hdr_2d to be enabled on the main Viewport.
   --  All other SubViewport of this Window must have their Viewport.use_hdr_2d property enabled to produce HDR
   --  output.
   procedure Set_Hdr_Output_Requested (Self : Godot.Window.Window; Requested : Boolean);

   --  If true, requests HDR output for the Window, falling back to SDR if not supported, and automatically
   --  switching between HDR and SDR as the window moves between screens, screen capabilities change, or system
   --  settings are modified. This will internally force Viewport.use_hdr_2d to be enabled on the main Viewport.
   --  All other SubViewport of this Window must have their Viewport.use_hdr_2d property enabled to produce HDR
   --  output.
   function Is_Hdr_Output_Requested (Self : Godot.Window.Window) return Boolean;

   --  Returns the maximum value for linear color components that can be displayed in this window, regardless of
   --  SDR or HDR output. Returns 1.0 if HDR is not enabled or not supported. The output_max_linear_value_changed
   --  signal will be emitted whenever this value changes.
   --  This value is used by tonemapping and other Environment effects to ensure that bright colors are presented
   --  in the range that can be displayed by this window. When using this maximum linear value in your project,
   --  it should only be used to present colors directly to the screen without tonemapping and without
   --  influencing lighting, post-processing effects, or surrounding color. The following is an example that
   --  produces the brightest purple color that the screen can produce:
   --
   --    func _process(_delta):
   --        # output_max_linear_value may change often, so do this every frame.
   --        var max_linear_value = get_window().get_output_max_linear_value()
   --        # Replace this with your color:
   --        var original_color = Color.PURPLE
   --        # Normalize to max_linear_value to produce the brightest color possible,
   --        # regardless of SDR or HDR output:
   --        var bright_color = normalize_color(original_color, max_linear_value)
   --
   --
   --    func normalize_color(srgb_color, max_linear_value = 1.0):
   --        # Color must be linear-encoded to use math operations.
   --        var linear_color = srgb_color.srgb_to_linear()
   --        var max_rgb_value = maxf(linear_color.r, maxf(linear_color.g, linear_color.b))
   --        var brightness_scale = max_linear_value / max_rgb_value
   --        linear_color *= brightness_scale
   --        # Undo changes to the alpha channel, which should not be modified.
   --        linear_color.a = srgb_color.a
   --        # Convert back to nonlinear sRGB encoding, which is required for Color in
   --        # Godot unless stated otherwise.
   --        return linear_color.linear_to_srgb()
   --
   --  Note: You will need to convert sRGB colors to linear before multiplying by this value to get correct
   --  results.
   function Get_Output_Max_Linear_Value (Self : Godot.Window.Window) return Float;

   --  If true, allows the user to toggle fullscreen mode by pressing the shortcut defined in
   --  ProjectSettings.input/ui_toggle_fullscreen (Alt + Enter by default). This is enabled on the main window
   --  according to the ProjectSettings.display/window/size/enable_toggle_fullscreen_shortcut project setting.
   procedure Set_Fullscreen_Shortcut_Enabled (Self : Godot.Window.Window; Enabled : Boolean);

   --  If true, allows the user to toggle fullscreen mode by pressing the shortcut defined in
   --  ProjectSettings.input/ui_toggle_fullscreen (Alt + Enter by default). This is enabled on the main window
   --  according to the ProjectSettings.display/window/size/enable_toggle_fullscreen_shortcut project setting.
   function Is_Fullscreen_Shortcut_Enabled (Self : Godot.Window.Window) return Boolean;

   --  Returns true if the window can be maximized (the maximize button is enabled).
   function Is_Maximize_Allowed (Self : Godot.Window.Window) return Boolean;

   --  Tells the OS that the Window needs an attention. This makes the window stand out in some way depending on
   --  the system, e.g. it might blink on the task bar.
   procedure Request_Attention (Self : Godot.Window.Window);

   --  Creates a progress bar on the taskbar/dock icon of the Window if it does not exist, sets the progress of
   --  the icon.
   --  Value acts as a relative percentage value, ranges from 0.0 (lowest) to 1.0 (highest).
   --  Note: This method is implemented only on Windows and macOS.
   procedure Set_Taskbar_Progress_Value (Self : Godot.Window.Window; Value : Float);

   --  Sets the type and state of the progress bar on the taskbar/dock icon of the Window. See
   --  DisplayServer.ProgressState for possible values and how each mode behaves.
   --  Note: This method is implemented only on Windows and macOS.
   procedure Set_Taskbar_Progress_State (Self : Godot.Window.Window; State : Godot.DisplayServer.ProgressState);

   --  Causes the window to grab focus, allowing it to receive user input.
   procedure Move_To_Foreground (Self : Godot.Window.Window);

   --  If true, the window is visible.
   procedure Set_Visible (Self : Godot.Window.Window; Visible : Boolean);

   --  If true, the window is visible.
   function Is_Visible (Self : Godot.Window.Window) return Boolean;

   --  Hides the window. This is not the same as minimized state. Hidden window can't be interacted with and
   --  needs to be made visible with Show.
   procedure Hide (Self : Godot.Window.Window);

   --  Makes the Window appear. This enables interactions with the Window and doesn't change any of its property
   --  other than visibility (unlike e.g. Popup).
   procedure Show (Self : Godot.Window.Window);

   --  If true, the Window is transient, i.e. it's considered a child of another Window. The transient window
   --  will be destroyed with its transient parent and will return focus to their parent when closed. The
   --  transient window is displayed on top of a non-exclusive full-screen parent window. Transient windows can't
   --  enter full-screen mode.
   --  Note that behavior might be different depending on the platform.
   procedure Set_Transient (Self : Godot.Window.Window; Transient : Boolean);

   --  If true, the Window is transient, i.e. it's considered a child of another Window. The transient window
   --  will be destroyed with its transient parent and will return focus to their parent when closed. The
   --  transient window is displayed on top of a non-exclusive full-screen parent window. Transient windows can't
   --  enter full-screen mode.
   --  Note that behavior might be different depending on the platform.
   function Is_Transient (Self : Godot.Window.Window) return Boolean;

   --  If true, and the Window is transient, this window will (at the time of becoming visible) become transient
   --  to the currently focused window instead of the immediate parent window in the hierarchy. Note that the
   --  transient parent is assigned at the time this window becomes visible, so changing it afterwards has no
   --  effect until re-shown.
   procedure Set_Transient_To_Focused (Self : Godot.Window.Window; Enable : Boolean);

   --  If true, and the Window is transient, this window will (at the time of becoming visible) become transient
   --  to the currently focused window instead of the immediate parent window in the hierarchy. Note that the
   --  transient parent is assigned at the time this window becomes visible, so changing it afterwards has no
   --  effect until re-shown.
   function Is_Transient_To_Focused (Self : Godot.Window.Window) return Boolean;

   --  If true, the Window will be in exclusive mode. Exclusive windows are always on top of their parent and
   --  will block all input going to the parent Window.
   --  Needs transient enabled to work.
   procedure Set_Exclusive (Self : Godot.Window.Window; Exclusive : Boolean);

   --  If true, the Window will be in exclusive mode. Exclusive windows are always on top of their parent and
   --  will block all input going to the parent Window.
   --  Needs transient enabled to work.
   function Is_Exclusive (Self : Godot.Window.Window) return Boolean;

   --  If Unparent is true, the window is automatically unparented when going invisible.
   --  Note: Make sure to keep a reference to the node, otherwise it will be orphaned. You also need to manually
   --  call Node.Queue_Free to free the window if it's not parented.
   procedure Set_Unparent_When_Invisible (Self : Godot.Window.Window; Unparent : Boolean);

   --  Returns whether the window is being drawn to the screen.
   function Can_Draw (Self : Godot.Window.Window) return Boolean;

   --  Returns true if the window is focused.
   function Has_Focus (Self : Godot.Window.Window) return Boolean;

   --  Causes the window to grab focus, allowing it to receive user input.
   procedure Grab_Focus (Self : Godot.Window.Window);

   --  Starts an interactive drag operation on the window, using the current mouse position. Call this method
   --  when handling a mouse button being pressed to simulate a pressed event on the window's title bar. Using
   --  this method allows the window to participate in space switching, tiling, and other system features.
   procedure Start_Drag (Self : Godot.Window.Window);

   --  Starts an interactive resize operation on the window, using the current mouse position. Call this method
   --  when handling a mouse button being pressed to simulate a pressed event on the window's edge.
   procedure Start_Resize (Self : Godot.Window.Window; Edge : Godot.DisplayServer.WindowResizeEdge);

   --  If Active is true, enables system's native IME (Input Method Editor).
   procedure Set_Ime_Active (Self : Godot.Window.Window; Active : Boolean);

   --  Moves IME to the given position.
   procedure Set_Ime_Position (Self : Godot.Window.Window; Position : Godot.Vector2i);

   --  Sets a rectangle which should not be obstructed by the Input Method Editor
   --  (https://en.wikipedia.org/wiki/Input_method) popup.
   --  Note: This method is implemented only on Windows.
   procedure Set_Ime_Rect (Self : Godot.Window.Window; Rect : Godot.Rect2i);

   --  Returns true if the window is currently embedded in another window.
   function Is_Embedded (Self : Godot.Window.Window) return Boolean;

   --  Returns the combined minimum size from the child Control nodes of the window. Use Child_Controls_Changed
   --  to update it when child nodes have changed.
   --  The value returned by this method can be overridden with Get_Contents_Minimum_Size.
   function Get_Contents_Minimum_Size (Self : Godot.Window.Window) return Godot.Vector2;

   --  If true, native window will be used regardless of parent viewport and project settings.
   procedure Set_Force_Native (Self : Godot.Window.Window; Force_Native : Boolean);

   --  If true, native window will be used regardless of parent viewport and project settings.
   function Get_Force_Native (Self : Godot.Window.Window) return Boolean;

   --  The content's base size in "virtual" pixels. Not to be confused with size, which sets the actual window's
   --  physical size in pixels. If set to a value greater than 0 and content_scale_mode is set to a value other
   --  than CONTENT_SCALE_MODE_DISABLED, the Window's content will be scaled when the window is resized to a
   --  different size. Higher values will make the content appear smaller, as it will be able to fit more of the
   --  project in view. On the root Window, this is set to match
   --  ProjectSettings.display/window/size/viewport_width and ProjectSettings.display/window/size/viewport_height
   --  by default.
   --  For example, when using CONTENT_SCALE_MODE_CANVAS_ITEMS and content_scale_size set to Vector2i(1280, 720),
   --  using a window size of 2560x1440 will make 2D elements appear at double their original size, as the
   --  content is scaled by a factor of 2.0 (2560.0 / 1280.0 = 2.0, 1440.0 / 720.0 = 2.0).
   --  See the Base size section of the Multiple resolutions documentation
   --  ($DOCS_URL/tutorials/rendering/multiple_resolutions.html#base-size) for details.
   procedure Set_Content_Scale_Size (Self : Godot.Window.Window; Size : Godot.Vector2i);

   --  The content's base size in "virtual" pixels. Not to be confused with size, which sets the actual window's
   --  physical size in pixels. If set to a value greater than 0 and content_scale_mode is set to a value other
   --  than CONTENT_SCALE_MODE_DISABLED, the Window's content will be scaled when the window is resized to a
   --  different size. Higher values will make the content appear smaller, as it will be able to fit more of the
   --  project in view. On the root Window, this is set to match
   --  ProjectSettings.display/window/size/viewport_width and ProjectSettings.display/window/size/viewport_height
   --  by default.
   --  For example, when using CONTENT_SCALE_MODE_CANVAS_ITEMS and content_scale_size set to Vector2i(1280, 720),
   --  using a window size of 2560x1440 will make 2D elements appear at double their original size, as the
   --  content is scaled by a factor of 2.0 (2560.0 / 1280.0 = 2.0, 1440.0 / 720.0 = 2.0).
   --  See the Base size section of the Multiple resolutions documentation
   --  ($DOCS_URL/tutorials/rendering/multiple_resolutions.html#base-size) for details.
   function Get_Content_Scale_Size (Self : Godot.Window.Window) return Godot.Vector2i;

   --  Specifies how the content is scaled when the Window is resized.
   procedure Set_Content_Scale_Mode (Self : Godot.Window.Window; Mode : Godot.Window.ContentScaleMode);

   --  Specifies how the content is scaled when the Window is resized.
   function Get_Content_Scale_Mode (Self : Godot.Window.Window) return Godot.Window.ContentScaleMode;

   --  Specifies how the content's aspect behaves when the Window is resized. The base aspect is determined by
   --  content_scale_size.
   procedure Set_Content_Scale_Aspect (Self : Godot.Window.Window; Aspect : Godot.Window.ContentScaleAspect);

   --  Specifies how the content's aspect behaves when the Window is resized. The base aspect is determined by
   --  content_scale_size.
   function Get_Content_Scale_Aspect (Self : Godot.Window.Window) return Godot.Window.ContentScaleAspect;

   --  The policy to use to determine the final scale factor for 2D elements. This affects how
   --  content_scale_factor is applied, in addition to the automatic scale factor determined by
   --  content_scale_size.
   procedure Set_Content_Scale_Stretch (Self : Godot.Window.Window; Stretch : Godot.Window.ContentScaleStretch);

   --  The policy to use to determine the final scale factor for 2D elements. This affects how
   --  content_scale_factor is applied, in addition to the automatic scale factor determined by
   --  content_scale_size.
   function Get_Content_Scale_Stretch (Self : Godot.Window.Window) return Godot.Window.ContentScaleStretch;

   --  If set, defines the window's custom decoration area which will receive mouse input, even if normal input
   --  to the window is blocked (such as when it has an exclusive child opened). See also nonclient_window_input.
   procedure Set_Nonclient_Area (Self : Godot.Window.Window; Area : Godot.Rect2i);

   --  If set, defines the window's custom decoration area which will receive mouse input, even if normal input
   --  to the window is blocked (such as when it has an exclusive child opened). See also nonclient_window_input.
   function Get_Nonclient_Area (Self : Godot.Window.Window) return Godot.Rect2i;

   --  If true, the Window width is expanded to keep the title bar text fully visible.
   procedure Set_Keep_Title_Visible (Self : Godot.Window.Window; Title_Visible : Boolean);

   --  If true, the Window width is expanded to keep the title bar text fully visible.
   function Get_Keep_Title_Visible (Self : Godot.Window.Window) return Boolean;

   --  Specifies the base scale of Window's content when its size is equal to content_scale_size. See also
   --  Viewport.Get_Stretch_Transform.
   procedure Set_Content_Scale_Factor (Self : Godot.Window.Window; Factor : Float);

   --  Specifies the base scale of Window's content when its size is equal to content_scale_size. See also
   --  Viewport.Get_Stretch_Transform.
   function Get_Content_Scale_Factor (Self : Godot.Window.Window) return Float;

   --  Sets a polygonal region of the window which accepts mouse events. Mouse events outside the region will be
   --  passed through.
   --  Passing an empty array will disable passthrough support (all mouse events will be intercepted by the
   --  window, which is the default behavior).
   --
   --    # Set region, using Path2D node.
   --    $Window.mouse_passthrough_polygon = $Path2D.curve.get_baked_points()
   --
   --    # Set region, using Polygon2D node.
   --    $Window.mouse_passthrough_polygon = $Polygon2D.polygon
   --
   --    # Reset region to default.
   --    $Window.mouse_passthrough_polygon = []
   --
   --  Note: This property is ignored if mouse_passthrough is set to true.
   --  Note: On Windows, the portion of a window that lies outside the region is not drawn, while on Linux (X11)
   --  and macOS it is.
   --  Note: This property is implemented on Linux (X11/Wayland), macOS, and Windows.
   procedure Set_Mouse_Passthrough_Polygon (Self : Godot.Window.Window; Polygon : Godot.PackedVector2Array);

   --  Sets a polygonal region of the window which accepts mouse events. Mouse events outside the region will be
   --  passed through.
   --  Passing an empty array will disable passthrough support (all mouse events will be intercepted by the
   --  window, which is the default behavior).
   --
   --    # Set region, using Path2D node.
   --    $Window.mouse_passthrough_polygon = $Path2D.curve.get_baked_points()
   --
   --    # Set region, using Polygon2D node.
   --    $Window.mouse_passthrough_polygon = $Polygon2D.polygon
   --
   --    # Reset region to default.
   --    $Window.mouse_passthrough_polygon = []
   --
   --  Note: This property is ignored if mouse_passthrough is set to true.
   --  Note: On Windows, the portion of a window that lies outside the region is not drawn, while on Linux (X11)
   --  and macOS it is.
   --  Note: This property is implemented on Linux (X11/Wayland), macOS, and Windows.
   function Get_Mouse_Passthrough_Polygon (Self : Godot.Window.Window) return Godot.PackedVector2Array;

   --  If true, the window's size will automatically update when a child node is added or removed, ignoring
   --  min_size if the new size is bigger.
   --  If false, you need to call Child_Controls_Changed manually.
   procedure Set_Wrap_Controls (Self : Godot.Window.Window; Enable : Boolean);

   --  If true, the window's size will automatically update when a child node is added or removed, ignoring
   --  min_size if the new size is bigger.
   --  If false, you need to call Child_Controls_Changed manually.
   function Is_Wrapping_Controls (Self : Godot.Window.Window) return Boolean;

   --  Requests an update of the Window size to fit underlying Control nodes.
   procedure Child_Controls_Changed (Self : Godot.Window.Window);

   --  The Theme resource this node and all its Control and Window children use. If a child node has its own
   --  Theme resource set, theme items are merged with child's definitions having higher priority.
   --  Note: Window styles will have no effect unless the window is embedded.
   procedure Set_Theme (Self : Godot.Window.Window; Theme_Value : Godot.Theme.Theme'Class);

   --  The Theme resource this node and all its Control and Window children use. If a child node has its own
   --  Theme resource set, theme items are merged with child's definitions having higher priority.
   --  Note: Window styles will have no effect unless the window is embedded.
   function Get_Theme (Self : Godot.Window.Window) return Godot.Theme.Theme'Class;

   --  The name of a theme type variation used by this Window to look up its own theme items. See
   --  Control.theme_type_variation for more details.
   procedure Set_Theme_Type_Variation (Self : Godot.Window.Window; Theme_Type : Godot.StringName);

   --  The name of a theme type variation used by this Window to look up its own theme items. See
   --  Control.theme_type_variation for more details.
   function Get_Theme_Type_Variation (Self : Godot.Window.Window) return Godot.StringName;

   --  Prevents *_theme_*_override methods from emitting NOTIFICATION_THEME_CHANGED until End_Bulk_Theme_Override
   --  is called.
   procedure Begin_Bulk_Theme_Override (Self : Godot.Window.Window);

   --  Ends a bulk theme override update. See Begin_Bulk_Theme_Override.
   procedure End_Bulk_Theme_Override (Self : Godot.Window.Window);

   --  Creates a local override for a theme icon with the specified Name. Local overrides always take precedence
   --  when fetching theme items for the control. An override can be removed with Remove_Theme_Icon_Override.
   --  See also Get_Theme_Icon.
   procedure Add_Theme_Icon_Override
     (Self    : Godot.Window.Window;
      Name    : Godot.StringName;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Creates a local override for a theme StyleBox with the specified Name. Local overrides always take
   --  precedence when fetching theme items for the control. An override can be removed with
   --  Remove_Theme_Stylebox_Override.
   --  See also Get_Theme_Stylebox and Control.Add_Theme_Stylebox_Override for more details.
   procedure Add_Theme_Stylebox_Override
     (Self           : Godot.Window.Window;
      Name           : Godot.StringName;
      Stylebox_Value : Godot.StyleBox.StyleBox'Class);

   --  Creates a local override for a theme Font with the specified Name. Local overrides always take precedence
   --  when fetching theme items for the control. An override can be removed with Remove_Theme_Font_Override.
   --  See also Get_Theme_Font.
   procedure Add_Theme_Font_Override
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Font_Value : Godot.Font.Font'Class);

   --  Creates a local override for a theme font size with the specified Name. Local overrides always take
   --  precedence when fetching theme items for the control. An override can be removed with
   --  Remove_Theme_Font_Size_Override.
   --  See also Get_Theme_Font_Size.
   procedure Add_Theme_Font_Size_Override
     (Self      : Godot.Window.Window;
      Name      : Godot.StringName;
      Font_Size : Integer);

   --  Creates a local override for a theme Color with the specified Name. Local overrides always take precedence
   --  when fetching theme items for the control. An override can be removed with Remove_Theme_Color_Override.
   --  See also Get_Theme_Color and Control.Add_Theme_Color_Override for more details.
   procedure Add_Theme_Color_Override
     (Self        : Godot.Window.Window;
      Name        : Godot.StringName;
      Color_Value : Godot.Color);

   --  Creates a local override for a theme constant with the specified Name. Local overrides always take
   --  precedence when fetching theme items for the control. An override can be removed with
   --  Remove_Theme_Constant_Override.
   --  See also Get_Theme_Constant.
   procedure Add_Theme_Constant_Override
     (Self           : Godot.Window.Window;
      Name           : Godot.StringName;
      Constant_Value : Integer);

   --  Creates a local override for a theme sound with the specified Name. Local overrides always take precedence
   --  when fetching theme items for the control. An override can be removed with Remove_Theme_Sound_Override.
   --  See also Get_Theme_Sound.
   procedure Add_Theme_Sound_Override
     (Self  : Godot.Window.Window;
      Name  : Godot.StringName;
      Sound : Godot.AudioStream.AudioStream'Class);

   --  Removes a local override for a theme icon with the specified Name previously added by
   --  Add_Theme_Icon_Override or via the Inspector dock.
   procedure Remove_Theme_Icon_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   --  Removes a local override for a theme StyleBox with the specified Name previously added by
   --  Add_Theme_Stylebox_Override or via the Inspector dock.
   procedure Remove_Theme_Stylebox_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   --  Removes a local override for a theme Font with the specified Name previously added by
   --  Add_Theme_Font_Override or via the Inspector dock.
   procedure Remove_Theme_Font_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   --  Removes a local override for a theme font size with the specified Name previously added by
   --  Add_Theme_Font_Size_Override or via the Inspector dock.
   procedure Remove_Theme_Font_Size_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   --  Removes a local override for a theme Color with the specified Name previously added by
   --  Add_Theme_Color_Override or via the Inspector dock.
   procedure Remove_Theme_Color_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   --  Removes a local override for a theme constant with the specified Name previously added by
   --  Add_Theme_Constant_Override or via the Inspector dock.
   procedure Remove_Theme_Constant_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   --  Removes a local override for a theme sound with the specified Name previously added by
   --  Add_Theme_Sound_Override or via the Inspector dock.
   procedure Remove_Theme_Sound_Override (Self : Godot.Window.Window; Name : Godot.StringName);

   --  Returns an icon from the first matching Theme in the tree if that Theme has an icon item with the
   --  specified Name and Theme_Type.
   --  See Control.Get_Theme_Color for details.
   function Get_Theme_Icon
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Texture2D.Texture2D'Class;

   --  Returns a StyleBox from the first matching Theme in the tree if that Theme has a stylebox item with the
   --  specified Name and Theme_Type.
   --  See Control.Get_Theme_Color for details.
   function Get_Theme_Stylebox
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.StyleBox.StyleBox'Class;

   --  Returns a Font from the first matching Theme in the tree if that Theme has a font item with the specified
   --  Name and Theme_Type.
   --  See Control.Get_Theme_Color for details.
   function Get_Theme_Font
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Font.Font'Class;

   --  Returns a font size from the first matching Theme in the tree if that Theme has a font size item with the
   --  specified Name and Theme_Type.
   --  See Control.Get_Theme_Color for details.
   function Get_Theme_Font_Size
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Integer;

   --  Returns a Color from the first matching Theme in the tree if that Theme has a color item with the
   --  specified Name and Theme_Type.
   --  See Control.Get_Theme_Color for details.
   function Get_Theme_Color
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Color;

   --  Returns a constant from the first matching Theme in the tree if that Theme has a constant item with the
   --  specified Name and Theme_Type.
   --  See Control.Get_Theme_Color for details.
   function Get_Theme_Constant
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Integer;

   --  Returns a sound from the first matching Theme in the tree if that Theme has a sound item with the
   --  specified Name and Theme_Type.
   --  See Control.Get_Theme_Color for details.
   function Get_Theme_Sound
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.AudioStream.AudioStream'Class;

   --  Returns true if there is a local override for a theme icon with the specified Name in this Control node.
   --  See Add_Theme_Icon_Override.
   function Has_Theme_Icon_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a local override for a theme StyleBox with the specified Name in this Control
   --  node.
   --  See Add_Theme_Stylebox_Override.
   function Has_Theme_Stylebox_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a local override for a theme Font with the specified Name in this Control node.
   --  See Add_Theme_Font_Override.
   function Has_Theme_Font_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a local override for a theme font size with the specified Name in this Control
   --  node.
   --  See Add_Theme_Font_Size_Override.
   function Has_Theme_Font_Size_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a local override for a theme Color with the specified Name in this Control node.
   --  See Add_Theme_Color_Override.
   function Has_Theme_Color_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a local override for a theme constant with the specified Name in this Control
   --  node.
   --  See Add_Theme_Constant_Override.
   function Has_Theme_Constant_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a local override for a theme sound with the specified Name in this Control node.
   --  See Add_Theme_Sound_Override.
   function Has_Theme_Sound_Override (Self : Godot.Window.Window; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a matching Theme in the tree that has an icon item with the specified Name and
   --  Theme_Type.
   --  See Control.Get_Theme_Icon for details.
   function Has_Theme_Icon
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns true if there is a matching Theme in the tree that has a stylebox item with the specified Name and
   --  Theme_Type.
   --  See Control.Get_Theme_Stylebox for details.
   function Has_Theme_Stylebox
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns true if there is a matching Theme in the tree that has a font item with the specified Name and
   --  Theme_Type.
   --  See Control.Get_Theme_Font for details.
   function Has_Theme_Font
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns true if there is a matching Theme in the tree that has a font size item with the specified Name
   --  and Theme_Type.
   --  See Control.Get_Theme_Font_Size for details.
   function Has_Theme_Font_Size
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns true if there is a matching Theme in the tree that has a color item with the specified Name and
   --  Theme_Type.
   --  See Control.Get_Theme_Color for details.
   function Has_Theme_Color
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns true if there is a matching Theme in the tree that has a constant item with the specified Name and
   --  Theme_Type.
   --  See Control.Get_Theme_Color for details.
   function Has_Theme_Constant
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns true if there is a matching Theme in the tree that has a sound item with the specified Name and
   --  Theme_Type.
   --  See Control.Get_Theme_Sound for details.
   function Has_Theme_Sound
     (Self       : Godot.Window.Window;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns the default base scale value from the first matching Theme in the tree if that Theme has a valid
   --  Theme.default_base_scale value.
   --  See Control.Get_Theme_Color for details.
   function Get_Theme_Default_Base_Scale (Self : Godot.Window.Window) return Float;

   --  Returns the default font from the first matching Theme in the tree if that Theme has a valid
   --  Theme.default_font value.
   --  See Control.Get_Theme_Color for details.
   function Get_Theme_Default_Font (Self : Godot.Window.Window) return Godot.Font.Font'Class;

   --  Returns the default font size value from the first matching Theme in the tree if that Theme has a valid
   --  Theme.default_font_size value.
   --  See Control.Get_Theme_Color for details.
   function Get_Theme_Default_Font_Size (Self : Godot.Window.Window) return Integer;

   --  Returns the ID of the window.
   function Get_Window_Id (Self : Godot.Window.Window) return Integer;

   --  The human-readable node name that is reported to assistive apps.
   procedure Set_Accessibility_Name (Self : Godot.Window.Window; Name : Godot.GString);

   --  The human-readable node name that is reported to assistive apps.
   function Get_Accessibility_Name (Self : Godot.Window.Window) return Godot.GString;

   --  The human-readable node description that is reported to assistive apps.
   procedure Set_Accessibility_Description (Self : Godot.Window.Window; Description : Godot.GString);

   --  The human-readable node description that is reported to assistive apps.
   function Get_Accessibility_Description (Self : Godot.Window.Window) return Godot.GString;

   --  Returns the focused window.
   function Get_Focused_Window return Godot.Window.Window'Class;

   --  Sets layout direction and text writing direction. Right-to-left layouts are necessary for certain
   --  languages (e.g. Arabic and Hebrew).
   procedure Set_Layout_Direction (Self : Godot.Window.Window; Direction : Godot.Window.LayoutDirection);

   --  Returns layout direction and text writing direction.
   function Get_Layout_Direction (Self : Godot.Window.Window) return Godot.Window.LayoutDirection;

   --  Returns true if the layout is right-to-left.
   function Is_Layout_Rtl (Self : Godot.Window.Window) return Boolean;

   --  Toggles if any text should automatically change to its translated version depending on the current locale.
   procedure Set_Auto_Translate (Self : Godot.Window.Window; Enable : Boolean);

   --  Toggles if any text should automatically change to its translated version depending on the current locale.
   function Is_Auto_Translating (Self : Godot.Window.Window) return Boolean;

   --  Enables font oversampling. This makes fonts look better when they are scaled up.
   procedure Set_Use_Font_Oversampling (Self : Godot.Window.Window; Enable : Boolean);

   --  Returns true if font oversampling is enabled. See Set_Use_Font_Oversampling.
   function Is_Using_Font_Oversampling (Self : Godot.Window.Window) return Boolean;

   --  Shows the Window and makes it transient (see transient). If Rect is provided, it will be set as the
   --  Window's size. Fails if called on the main window.
   --  If ProjectSettings.display/window/subwindows/embed_subwindows is true (single-window mode), Rect's
   --  coordinates are global and relative to the main window's top-left corner (excluding window decorations).
   --  If Rect's position coordinates are negative, the window will be located outside the main window and may
   --  not be visible as a result.
   --  If ProjectSettings.display/window/subwindows/embed_subwindows is false (multi-window mode), Rect's
   --  coordinates are global and relative to the top-left corner of the leftmost screen. If Rect's position
   --  coordinates are negative, the window will be placed at the top-left corner of the screen.
   --  Note: Rect must be in global coordinates if specified.
   procedure Popup (Self : Godot.Window.Window; Rect : Godot.Rect2i := Godot.Rect2i'((0, 0), (0, 0)));

   --  Popups the Window with a position shifted by parent Window's position. If the Window is embedded, has the
   --  same effect as Popup.
   procedure Popup_On_Parent (Self : Godot.Window.Window; Parent_Rect : Godot.Rect2i);

   --  Popups the Window at the center of the current screen, with optionally given minimum size. If the Window
   --  is embedded, it will be centered in the parent Viewport instead.
   --  Note: Calling it with the default value of Minsize is equivalent to calling it with size.
   procedure Popup_Centered (Self : Godot.Window.Window; Minsize : Godot.Vector2i := Godot.Vector2i'(0, 0));

   --  If Window is embedded, popups the Window centered inside its embedder and sets its size as a Ratio of
   --  embedder's size.
   --  If Window is a native window, popups the Window centered inside the screen of its parent Window and sets
   --  its size as a Ratio of the screen size.
   procedure Popup_Centered_Ratio (Self : Godot.Window.Window; Ratio : Float := 0.8);

   --  Popups the Window centered inside its parent Window. Fallback_Ratio determines the maximum size of the
   --  Window, in relation to its parent.
   --  Note: Calling it with the default value of Minsize is equivalent to calling it with size.
   procedure Popup_Centered_Clamped
     (Self           : Godot.Window.Window;
      Minsize        : Godot.Vector2i := Godot.Vector2i'(0, 0);
      Fallback_Ratio : Float := 0.75);

   --  Attempts to parent this dialog to the last exclusive window relative to From_Node, and then calls
   --  Window.Popup on it. The dialog must have no current parent, otherwise the method fails.
   --  See also Set_Unparent_When_Invisible and Node.Get_Last_Exclusive_Window.
   procedure Popup_Exclusive
     (Self      : Godot.Window.Window;
      From_Node : Godot.Node.Node'Class;
      Rect      : Godot.Rect2i := Godot.Rect2i'((0, 0), (0, 0)));

   --  Attempts to parent this dialog to the last exclusive window relative to From_Node, and then calls
   --  Window.Popup_On_Parent on it. The dialog must have no current parent, otherwise the method fails.
   --  See also Set_Unparent_When_Invisible and Node.Get_Last_Exclusive_Window.
   procedure Popup_Exclusive_On_Parent
     (Self        : Godot.Window.Window;
      From_Node   : Godot.Node.Node'Class;
      Parent_Rect : Godot.Rect2i);

   --  Attempts to parent this dialog to the last exclusive window relative to From_Node, and then calls
   --  Window.Popup_Centered on it. The dialog must have no current parent, otherwise the method fails.
   --  See also Set_Unparent_When_Invisible and Node.Get_Last_Exclusive_Window.
   procedure Popup_Exclusive_Centered
     (Self      : Godot.Window.Window;
      From_Node : Godot.Node.Node'Class;
      Minsize   : Godot.Vector2i := Godot.Vector2i'(0, 0));

   --  Attempts to parent this dialog to the last exclusive window relative to From_Node, and then calls
   --  Window.Popup_Centered_Ratio on it. The dialog must have no current parent, otherwise the method fails.
   --  See also Set_Unparent_When_Invisible and Node.Get_Last_Exclusive_Window.
   procedure Popup_Exclusive_Centered_Ratio
     (Self      : Godot.Window.Window;
      From_Node : Godot.Node.Node'Class;
      Ratio     : Float := 0.8);

   --  Attempts to parent this dialog to the last exclusive window relative to From_Node, and then calls
   --  Window.Popup_Centered_Clamped on it. The dialog must have no current parent, otherwise the method fails.
   --  See also Set_Unparent_When_Invisible and Node.Get_Last_Exclusive_Window.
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
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Virtual method to be implemented by the user. Overrides the value returned by
      --  Get_Contents_Minimum_Size.
      Get_Contents_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "Window", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Window;
