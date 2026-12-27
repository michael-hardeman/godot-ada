--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.LabelSettings;
limited with Godot.TextServer;

package Godot.Label is

   --  A control for displaying plain text.
   --
   --  A control for displaying plain text. It gives you control over the horizontal and vertical alignment and
   --  can wrap the text inside the node's bounding rectangle. It doesn't support bold, italics, or other rich
   --  text formatting. For that, use RichTextLabel instead.
   --  Note: A single Label node is not designed to display huge amounts of text. To display large amounts of
   --  text in a single node, consider using RichTextLabel instead as it supports features like an integrated
   --  scroll bar and threading. RichTextLabel generally performs better when displaying large amounts of text
   --  (several pages or more).
   type Label is new Godot.Control.Control with null record;

   --  A new Label, like Label.new () in GDScript.
   function Create return Label'Class;

   --  Controls the text's horizontal alignment. Supports left, center, right, and fill (also known as justify).
   procedure Set_Horizontal_Alignment (Self : Godot.Label.Label; Alignment : Godot.Global_Scope.HorizontalAlignment);

   --  Controls the text's horizontal alignment. Supports left, center, right, and fill (also known as justify).
   function Get_Horizontal_Alignment (Self : Godot.Label.Label) return Godot.Global_Scope.HorizontalAlignment;

   --  Controls the text's vertical alignment. Supports top, center, bottom, and fill.
   procedure Set_Vertical_Alignment (Self : Godot.Label.Label; Alignment : Godot.Global_Scope.VerticalAlignment);

   --  Controls the text's vertical alignment. Supports top, center, bottom, and fill.
   function Get_Vertical_Alignment (Self : Godot.Label.Label) return Godot.Global_Scope.VerticalAlignment;

   --  The text to display on screen.
   procedure Set_Text (Self : Godot.Label.Label; Text : Godot.GString);

   --  The text to display on screen.
   function Get_Text (Self : Godot.Label.Label) return Godot.GString;

   --  A LabelSettings resource that can be shared between multiple Label nodes. Takes priority over theme
   --  properties.
   procedure Set_Label_Settings (Self : Godot.Label.Label; Settings : Godot.LabelSettings.LabelSettings'Class);

   --  A LabelSettings resource that can be shared between multiple Label nodes. Takes priority over theme
   --  properties.
   function Get_Label_Settings (Self : Godot.Label.Label) return Godot.LabelSettings.LabelSettings'Class;

   --  Base text writing direction.
   procedure Set_Text_Direction (Self : Godot.Label.Label; Direction : Godot.Control.TextDirection);

   --  Base text writing direction.
   function Get_Text_Direction (Self : Godot.Label.Label) return Godot.Control.TextDirection;

   --  Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is
   --  used instead.
   procedure Set_Language (Self : Godot.Label.Label; Language : Godot.GString);

   --  Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is
   --  used instead.
   function Get_Language (Self : Godot.Label.Label) return Godot.GString;

   --  String used as a paragraph separator. Each paragraph is processed independently, in its own BiDi context.
   procedure Set_Paragraph_Separator (Self : Godot.Label.Label; Paragraph_Separator : Godot.GString);

   --  String used as a paragraph separator. Each paragraph is processed independently, in its own BiDi context.
   function Get_Paragraph_Separator (Self : Godot.Label.Label) return Godot.GString;

   --  If set to something other than TextServer.AUTOWRAP_OFF, the text gets wrapped inside the node's bounding
   --  rectangle. If you resize the node, it will change its height automatically to show all the text.
   --  Note: Labels with autowrapping enabled must have a custom maximum width configured to work correctly,
   --  either through the Label's own Control.custom_maximum_size or as a result of a propagated maximum size
   --  from a parent Control with Control.propagate_maximum_size enabled.
   procedure Set_Autowrap_Mode (Self : Godot.Label.Label; Autowrap_Mode : Godot.TextServer.AutowrapMode);

   --  If set to something other than TextServer.AUTOWRAP_OFF, the text gets wrapped inside the node's bounding
   --  rectangle. If you resize the node, it will change its height automatically to show all the text.
   --  Note: Labels with autowrapping enabled must have a custom maximum width configured to work correctly,
   --  either through the Label's own Control.custom_maximum_size or as a result of a propagated maximum size
   --  from a parent Control with Control.propagate_maximum_size enabled.
   function Get_Autowrap_Mode (Self : Godot.Label.Label) return Godot.TextServer.AutowrapMode;

   --  Autowrap space trimming flags. See TextServer.BREAK_TRIM_START_EDGE_SPACES and
   --  TextServer.BREAK_TRIM_END_EDGE_SPACES for more info.
   procedure Set_Autowrap_Trim_Flags (Self : Godot.Label.Label; Autowrap_Trim_Flags : Godot.TextServer.LineBreakFlag);

   --  Autowrap space trimming flags. See TextServer.BREAK_TRIM_START_EDGE_SPACES and
   --  TextServer.BREAK_TRIM_END_EDGE_SPACES for more info.
   function Get_Autowrap_Trim_Flags (Self : Godot.Label.Label) return Godot.TextServer.LineBreakFlag;

   --  Line fill alignment rules.
   procedure Set_Justification_Flags
     (Self                : Godot.Label.Label;
      Justification_Flags : Godot.TextServer.JustificationFlag);

   --  Line fill alignment rules.
   function Get_Justification_Flags (Self : Godot.Label.Label) return Godot.TextServer.JustificationFlag;

   --  If true, the Label only shows the text that fits inside its bounding rectangle and will clip text
   --  horizontally.
   procedure Set_Clip_Text (Self : Godot.Label.Label; Enable : Boolean);

   --  If true, the Label only shows the text that fits inside its bounding rectangle and will clip text
   --  horizontally.
   function Is_Clipping_Text (Self : Godot.Label.Label) return Boolean;

   --  Aligns text to the given tab-stops.
   procedure Set_Tab_Stops (Self : Godot.Label.Label; Tab_Stops : Godot.PackedFloat32Array);

   --  Aligns text to the given tab-stops.
   function Get_Tab_Stops (Self : Godot.Label.Label) return Godot.PackedFloat32Array;

   --  The clipping behavior when the text exceeds the node's bounding rectangle.
   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.Label.Label;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   --  The clipping behavior when the text exceeds the node's bounding rectangle.
   function Get_Text_Overrun_Behavior (Self : Godot.Label.Label) return Godot.TextServer.OverrunBehavior;

   --  Ellipsis character used for text clipping.
   procedure Set_Ellipsis_Char (Self : Godot.Label.Label; Char : Godot.GString);

   --  Ellipsis character used for text clipping.
   function Get_Ellipsis_Char (Self : Godot.Label.Label) return Godot.GString;

   --  If true, all the text displays as UPPERCASE.
   procedure Set_Uppercase (Self : Godot.Label.Label; Enable : Boolean);

   --  If true, all the text displays as UPPERCASE.
   function Is_Uppercase (Self : Godot.Label.Label) return Boolean;

   --  Returns the height of the line Line.
   --  If Line is set to -1, returns the biggest line height.
   --  If there are no lines, returns font size in pixels.
   function Get_Line_Height (Self : Godot.Label.Label; Line : Integer := -1) return Integer;

   --  Returns the number of lines of text the Label has.
   function Get_Line_Count (Self : Godot.Label.Label) return Integer;

   --  Returns the number of lines shown. Useful if the Label's height cannot currently display all lines.
   function Get_Visible_Line_Count (Self : Godot.Label.Label) return Integer;

   --  Returns the total number of printable characters in the text (excluding spaces and newlines).
   function Get_Total_Character_Count (Self : Godot.Label.Label) return Integer;

   --  The number of characters to display. If set to -1, all characters are displayed. This can be useful when
   --  animating the text appearing in a dialog box.
   --  Note: Setting this property updates visible_ratio accordingly.
   --  Note: Characters are counted as Unicode codepoints. A single visible grapheme may contain multiple
   --  codepoints (e.g. certain emoji use three codepoints). A single codepoint may contain two UTF-16
   --  characters, which are used in C# strings.
   procedure Set_Visible_Characters (Self : Godot.Label.Label; Amount : Integer);

   --  The number of characters to display. If set to -1, all characters are displayed. This can be useful when
   --  animating the text appearing in a dialog box.
   --  Note: Setting this property updates visible_ratio accordingly.
   --  Note: Characters are counted as Unicode codepoints. A single visible grapheme may contain multiple
   --  codepoints (e.g. certain emoji use three codepoints). A single codepoint may contain two UTF-16
   --  characters, which are used in C# strings.
   function Get_Visible_Characters (Self : Godot.Label.Label) return Integer;

   --  The clipping behavior when visible_characters or visible_ratio is set.
   function Get_Visible_Characters_Behavior
     (Self : Godot.Label.Label) return Godot.TextServer.VisibleCharactersBehavior;

   --  The clipping behavior when visible_characters or visible_ratio is set.
   procedure Set_Visible_Characters_Behavior
     (Self     : Godot.Label.Label;
      Behavior : Godot.TextServer.VisibleCharactersBehavior);

   --  The fraction of characters to display, relative to the total number of characters (see
   --  Get_Total_Character_Count). If set to 1.0, all characters are displayed. If set to 0.5, only half of the
   --  characters will be displayed. This can be useful when animating the text appearing in a dialog box.
   --  Note: Setting this property updates visible_characters accordingly.
   procedure Set_Visible_Ratio (Self : Godot.Label.Label; Ratio : Float);

   --  The fraction of characters to display, relative to the total number of characters (see
   --  Get_Total_Character_Count). If set to 1.0, all characters are displayed. If set to 0.5, only half of the
   --  characters will be displayed. This can be useful when animating the text appearing in a dialog box.
   --  Note: Setting this property updates visible_characters accordingly.
   function Get_Visible_Ratio (Self : Godot.Label.Label) return Float;

   --  The number of the lines ignored and not displayed from the start of the text value.
   procedure Set_Lines_Skipped (Self : Godot.Label.Label; Lines_Skipped : Integer);

   --  The number of the lines ignored and not displayed from the start of the text value.
   function Get_Lines_Skipped (Self : Godot.Label.Label) return Integer;

   --  Limits the lines of text the node shows on screen.
   procedure Set_Max_Lines_Visible (Self : Godot.Label.Label; Lines_Visible : Integer);

   --  Limits the lines of text the node shows on screen.
   function Get_Max_Lines_Visible (Self : Godot.Label.Label) return Integer;

   --  Set BiDi algorithm override for the structured text.
   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.Label.Label;
      Parser : Godot.TextServer.StructuredTextParser);

   --  Set BiDi algorithm override for the structured text.
   function Get_Structured_Text_Bidi_Override (Self : Godot.Label.Label) return Godot.TextServer.StructuredTextParser;

   --  Set additional options for BiDi override.
   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.Label.Label; Args : Godot.GArray);

   --  Set additional options for BiDi override.
   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.Label.Label) return Godot.GArray;

   --  If true, the text size will automatically shrink or grow to fit within the node's bounding rectangle. It
   --  will pick the largest font size between minimum_font_size and maximum_font_size that doesn't cause the
   --  text to be truncated.
   procedure Set_Resize_Font_To_Fit (Self : Godot.Label.Label; Enabled : Boolean);

   --  If true, the text size will automatically shrink or grow to fit within the node's bounding rectangle. It
   --  will pick the largest font size between minimum_font_size and maximum_font_size that doesn't cause the
   --  text to be truncated.
   function Is_Resize_Font_To_Fit_Enabled (Self : Godot.Label.Label) return Boolean;

   --  The minimum font size used when resize_font_to_fit is enabled. Also determines the minimum vertical size
   --  of this Label, potentially used by a parent Container. If minimum_font_size is greater than
   --  maximum_font_size, the minimum font size takes precedence.
   procedure Set_Minimum_Font_Size (Self : Godot.Label.Label; Size : Integer);

   --  The minimum font size used when resize_font_to_fit is enabled. Also determines the minimum vertical size
   --  of this Label, potentially used by a parent Container. If minimum_font_size is greater than
   --  maximum_font_size, the minimum font size takes precedence.
   function Get_Minimum_Font_Size (Self : Godot.Label.Label) return Integer;

   --  The maximum font size used when resize_font_to_fit is enabled. If minimum_font_size is greater than
   --  maximum_font_size, the minimum font size takes precedence.
   procedure Set_Maximum_Font_Size (Self : Godot.Label.Label; Size : Integer);

   --  The maximum font size used when resize_font_to_fit is enabled. If minimum_font_size is greater than
   --  maximum_font_size, the minimum font size takes precedence.
   function Get_Maximum_Font_Size (Self : Godot.Label.Label) return Integer;

   --  Returns the font size that is currently used for rendering. When resize_font_to_fit is enabled, this
   --  returns the automatically calculated font size. Otherwise, it returns the theme font size.
   function Get_Rendered_Font_Size (Self : Godot.Label.Label) return Integer;

   --  Returns the bounding rectangle of the character at position Pos in the label's local coordinate system. If
   --  the character is a non-visual character or Pos is outside the valid range, an empty Rect2 is returned. If
   --  the character is a part of a composite grapheme, the bounding rectangle of the whole grapheme is returned.
   function Get_Character_Bounds (Self : Godot.Label.Label; Pos : Integer) return Godot.Rect2;

   --  Make Extended, an Ada type derived from Label, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Label.Label with private;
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
      --  Virtual method to be implemented by the user. Returns whether the given Point is inside this
      --  control. (Godot's _has_point; in full: Godot.Control.Extension)
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      --  User defined BiDi algorithm override function. (Godot's _structured_text_parser; in full:
      --  Godot.Control.Extension)
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      --  Virtual method to be implemented by the user. Returns the maximum size for this control. Alternative
      --  to custom_maximum_size for controlling maximum size via code. The actual maximum size will be the
      --  max value of these two (in each axis separately). (Godot's _get_maximum_size; in full:
      --  Godot.Control.Extension)
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Virtual method to be implemented by the user. Returns the minimum size for this control. Alternative
      --  to custom_minimum_size for controlling minimum size via code. The actual minimum size will be the
      --  max value of these two (in each axis separately). (Godot's _get_minimum_size; in full:
      --  Godot.Control.Extension)
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Virtual method to be implemented by the user. Returns the tooltip text for the position At_Position
      --  in the control's local coordinates, which will typically appear when the cursor is resting over this
      --  control. See Get_Tooltip. (Godot's _get_tooltip; in full: Godot.Control.Extension)
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      --  Return the auto-translation mode at the given At_Position. If not implemented, the
      --  tooltip_auto_translate_mode property will be used instead. (Godot's
      --  _get_tooltip_auto_translate_mode_at; in full: Godot.Control.Extension)
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      --  Godot calls this method to get data that can be dragged and dropped onto controls that expect drop
      --  data. Returns null if there is no data to drag. Controls that want to receive drop data should
      --  implement Can_Drop_Data and Drop_Data. At_Position is local to this control. Drag may be forced with
      --  Force_Drag. (Godot's _get_drag_data; in full: Godot.Control.Extension)
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      --  Godot calls this method to test if Data from a control's Get_Drag_Data can be dropped at
      --  At_Position. At_Position is local to this control. (Godot's _can_drop_data; in full:
      --  Godot.Control.Extension)
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      --  Godot calls this method to pass you the Data from a control's Get_Drag_Data result. Godot first
      --  calls Can_Drop_Data to test if Data is allowed to drop at At_Position where At_Position is local to
      --  this control. (Godot's _drop_data; in full: Godot.Control.Extension)
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      --  Virtual method to be implemented by the user. Returns a Control node that should be used as a
      --  tooltip instead of the default one. For_Text is the return value of Get_Tooltip. (Godot's
      --  _make_custom_tooltip; in full: Godot.Control.Extension)
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      --  Virtual method to be implemented by the user. Returns the cursor shape for the position At_Position
      --  in the control's local coordinates, which will typically be used while hovering over this control.
      --  See Get_Cursor_Shape. (Godot's _get_cursor_shape; in full: Godot.Control.Extension)
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      --  Return the description of the keyboard shortcuts and other contextual help for this control.
      --  (Godot's _accessibility_get_contextual_info; in full: Godot.Control.Extension)
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method to return a human-readable description of the position of the child Node in the
      --  custom container, added to the accessibility_name. (Godot's _get_accessibility_container_name; in
      --  full: Godot.Control.Extension)
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      --  Virtual method to be implemented by the user. Override this method to handle and accept inputs on UI
      --  elements. See also Accept_Event. (Godot's _gui_input; in full: Godot.Control.Extension)
      Gui_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when CanvasItem has been requested to redraw (after Queue_Redraw is called, either manually
      --  or by the engine). (Godot's _draw; in full: Godot.CanvasItem.Extension)
      Draw :
        access procedure
          (Self : in out Extended) := null;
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
        (Extended, Name, "Label", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Label;
