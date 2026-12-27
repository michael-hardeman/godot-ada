--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.GRange;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.TextureProgressBar is

   --  Texture-based progress bar. Useful for loading screens and life or stamina bars.
   --
   --  TextureProgressBar works like ProgressBar, but uses up to 3 textures instead of Godot's Theme resource. It
   --  can be used to create horizontal, vertical and radial progress bars.
   type TextureProgressBar is new Godot.GRange.GRange with null record;

   type FillMode is
      --  The texture_progress fills from left to right.
     (FILL_LEFT_TO_RIGHT,
      --  The texture_progress fills from right to left.
      FILL_RIGHT_TO_LEFT,
      --  The texture_progress fills from top to bottom.
      FILL_TOP_TO_BOTTOM,
      --  The texture_progress fills from bottom to top.
      FILL_BOTTOM_TO_TOP,
      --  Turns the node into a radial bar. The texture_progress fills clockwise. See radial_center_offset,
      --  radial_initial_angle and radial_fill_degrees to control the way the bar fills up.
      FILL_CLOCKWISE,
      --  Turns the node into a radial bar. The texture_progress fills counterclockwise. See
      --  radial_center_offset, radial_initial_angle and radial_fill_degrees to control the way the bar fills
      --  up.
      FILL_COUNTER_CLOCKWISE,
      --  The texture_progress fills from the center, expanding both towards the left and the right.
      FILL_BILINEAR_LEFT_AND_RIGHT,
      --  The texture_progress fills from the center, expanding both towards the top and the bottom.
      FILL_BILINEAR_TOP_AND_BOTTOM,
      --  Turns the node into a radial bar. The texture_progress fills radially from the center, expanding
      --  both clockwise and counterclockwise. See radial_center_offset, radial_initial_angle and
      --  radial_fill_degrees to control the way the bar fills up.
      FILL_CLOCKWISE_AND_COUNTER_CLOCKWISE);
   for FillMode use
     (FILL_LEFT_TO_RIGHT => 0,
      FILL_RIGHT_TO_LEFT => 1,
      FILL_TOP_TO_BOTTOM => 2,
      FILL_BOTTOM_TO_TOP => 3,
      FILL_CLOCKWISE => 4,
      FILL_COUNTER_CLOCKWISE => 5,
      FILL_BILINEAR_LEFT_AND_RIGHT => 6,
      FILL_BILINEAR_TOP_AND_BOTTOM => 7,
      FILL_CLOCKWISE_AND_COUNTER_CLOCKWISE => 8);
   for FillMode'Size use 64;

   --  A new TextureProgressBar, like TextureProgressBar.new () in GDScript.
   function Create return TextureProgressBar'Class;

   --  Texture2D that draws under the progress bar. The bar's background.
   procedure Set_Under_Texture
     (Self : Godot.TextureProgressBar.TextureProgressBar;
      Tex  : Godot.Texture2D.Texture2D'Class);

   --  Texture2D that draws under the progress bar. The bar's background.
   function Get_Under_Texture
     (Self : Godot.TextureProgressBar.TextureProgressBar) return Godot.Texture2D.Texture2D'Class;

   --  Texture2D that clips based on the node's value and fill_mode. As value increased, the texture fills up. It
   --  shows entirely when value reaches max_value. It doesn't show at all if value is equal to min_value.
   --  The value property comes from Range. See Range.value, Range.min_value, Range.max_value.
   procedure Set_Progress_Texture
     (Self : Godot.TextureProgressBar.TextureProgressBar;
      Tex  : Godot.Texture2D.Texture2D'Class);

   --  Texture2D that clips based on the node's value and fill_mode. As value increased, the texture fills up. It
   --  shows entirely when value reaches max_value. It doesn't show at all if value is equal to min_value.
   --  The value property comes from Range. See Range.value, Range.min_value, Range.max_value.
   function Get_Progress_Texture
     (Self : Godot.TextureProgressBar.TextureProgressBar) return Godot.Texture2D.Texture2D'Class;

   --  Texture2D that draws over the progress bar. Use it to add highlights or an upper-frame that hides part of
   --  texture_progress.
   procedure Set_Over_Texture
     (Self : Godot.TextureProgressBar.TextureProgressBar;
      Tex  : Godot.Texture2D.Texture2D'Class);

   --  Texture2D that draws over the progress bar. Use it to add highlights or an upper-frame that hides part of
   --  texture_progress.
   function Get_Over_Texture
     (Self : Godot.TextureProgressBar.TextureProgressBar) return Godot.Texture2D.Texture2D'Class;

   --  The fill direction. See FillMode for possible values.
   procedure Set_Fill_Mode (Self : Godot.TextureProgressBar.TextureProgressBar; Mode : Integer);

   --  The fill direction. See FillMode for possible values.
   function Get_Fill_Mode (Self : Godot.TextureProgressBar.TextureProgressBar) return Integer;

   --  Multiplies the color of the bar's texture_under texture.
   procedure Set_Tint_Under (Self : Godot.TextureProgressBar.TextureProgressBar; Tint : Godot.Color);

   --  Multiplies the color of the bar's texture_under texture.
   function Get_Tint_Under (Self : Godot.TextureProgressBar.TextureProgressBar) return Godot.Color;

   --  Multiplies the color of the bar's texture_progress texture.
   procedure Set_Tint_Progress (Self : Godot.TextureProgressBar.TextureProgressBar; Tint : Godot.Color);

   --  Multiplies the color of the bar's texture_progress texture.
   function Get_Tint_Progress (Self : Godot.TextureProgressBar.TextureProgressBar) return Godot.Color;

   --  Multiplies the color of the bar's texture_over texture. The effect is similar to CanvasItem.modulate,
   --  except it only affects this specific texture instead of the entire node.
   procedure Set_Tint_Over (Self : Godot.TextureProgressBar.TextureProgressBar; Tint : Godot.Color);

   --  Multiplies the color of the bar's texture_over texture. The effect is similar to CanvasItem.modulate,
   --  except it only affects this specific texture instead of the entire node.
   function Get_Tint_Over (Self : Godot.TextureProgressBar.TextureProgressBar) return Godot.Color;

   --  The offset of texture_progress. Useful for texture_over and texture_under with fancy borders, to avoid
   --  transparent margins in your progress texture.
   procedure Set_Texture_Progress_Offset (Self : Godot.TextureProgressBar.TextureProgressBar; Offset : Godot.Vector2);

   --  The offset of texture_progress. Useful for texture_over and texture_under with fancy borders, to avoid
   --  transparent margins in your progress texture.
   function Get_Texture_Progress_Offset (Self : Godot.TextureProgressBar.TextureProgressBar) return Godot.Vector2;

   --  Starting angle for the fill of texture_progress if fill_mode is FILL_CLOCKWISE, FILL_COUNTER_CLOCKWISE, or
   --  FILL_CLOCKWISE_AND_COUNTER_CLOCKWISE. When the node's value is equal to its min_value, the texture doesn't
   --  show up at all. When the value increases, the texture fills and tends towards radial_fill_degrees.
   --  Note: radial_initial_angle is wrapped between 0 and 360 degrees (inclusive).
   procedure Set_Radial_Initial_Angle (Self : Godot.TextureProgressBar.TextureProgressBar; Mode : Float);

   --  Starting angle for the fill of texture_progress if fill_mode is FILL_CLOCKWISE, FILL_COUNTER_CLOCKWISE, or
   --  FILL_CLOCKWISE_AND_COUNTER_CLOCKWISE. When the node's value is equal to its min_value, the texture doesn't
   --  show up at all. When the value increases, the texture fills and tends towards radial_fill_degrees.
   --  Note: radial_initial_angle is wrapped between 0 and 360 degrees (inclusive).
   function Get_Radial_Initial_Angle (Self : Godot.TextureProgressBar.TextureProgressBar) return Float;

   --  Offsets texture_progress if fill_mode is FILL_CLOCKWISE, FILL_COUNTER_CLOCKWISE, or
   --  FILL_CLOCKWISE_AND_COUNTER_CLOCKWISE.
   --  Note: The effective radial center always stays within the texture_progress bounds. If you need to move it
   --  outside the texture's bounds, modify the texture_progress to contain additional empty space where needed.
   procedure Set_Radial_Center_Offset (Self : Godot.TextureProgressBar.TextureProgressBar; Mode : Godot.Vector2);

   --  Offsets texture_progress if fill_mode is FILL_CLOCKWISE, FILL_COUNTER_CLOCKWISE, or
   --  FILL_CLOCKWISE_AND_COUNTER_CLOCKWISE.
   --  Note: The effective radial center always stays within the texture_progress bounds. If you need to move it
   --  outside the texture's bounds, modify the texture_progress to contain additional empty space where needed.
   function Get_Radial_Center_Offset (Self : Godot.TextureProgressBar.TextureProgressBar) return Godot.Vector2;

   --  Upper limit for the fill of texture_progress if fill_mode is FILL_CLOCKWISE, FILL_COUNTER_CLOCKWISE, or
   --  FILL_CLOCKWISE_AND_COUNTER_CLOCKWISE. When the node's value is equal to its max_value, the texture fills
   --  up to this angle.
   --  See Range.value, Range.max_value.
   procedure Set_Fill_Degrees (Self : Godot.TextureProgressBar.TextureProgressBar; Mode : Float);

   --  Upper limit for the fill of texture_progress if fill_mode is FILL_CLOCKWISE, FILL_COUNTER_CLOCKWISE, or
   --  FILL_CLOCKWISE_AND_COUNTER_CLOCKWISE. When the node's value is equal to its max_value, the texture fills
   --  up to this angle.
   --  See Range.value, Range.max_value.
   function Get_Fill_Degrees (Self : Godot.TextureProgressBar.TextureProgressBar) return Float;

   --  Sets the stretch margin with the specified index. See stretch_margin_bottom and related properties.
   procedure Set_Stretch_Margin
     (Self   : Godot.TextureProgressBar.TextureProgressBar;
      Margin : Godot.Global_Scope.Side;
      Value  : Integer);

   --  Returns the stretch margin with the specified index. See stretch_margin_bottom and related properties.
   function Get_Stretch_Margin
     (Self   : Godot.TextureProgressBar.TextureProgressBar;
      Margin : Godot.Global_Scope.Side) return Integer;

   --  If true, Godot treats the bar's textures like in NinePatchRect. Use the stretch_margin_* properties like
   --  stretch_margin_bottom to set up the nine patch's 3x3 grid. When using a radial fill_mode, this setting
   --  will only enable stretching for texture_progress, while texture_under and texture_over will be treated
   --  like in NinePatchRect.
   procedure Set_Nine_Patch_Stretch (Self : Godot.TextureProgressBar.TextureProgressBar; Stretch : Boolean);

   --  If true, Godot treats the bar's textures like in NinePatchRect. Use the stretch_margin_* properties like
   --  stretch_margin_bottom to set up the nine patch's 3x3 grid. When using a radial fill_mode, this setting
   --  will only enable stretching for texture_progress, while texture_under and texture_over will be treated
   --  like in NinePatchRect.
   function Get_Nine_Patch_Stretch (Self : Godot.TextureProgressBar.TextureProgressBar) return Boolean;

   --  Make Extended, an Ada type derived from TextureProgressBar, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextureProgressBar.TextureProgressBar with private;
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
      --  Called when the Range's value is changed (following the same conditions as value_changed). (Godot's
      --  _value_changed; in full: Godot.GRange.Extension)
      Value_Changed :
        access procedure
          (Self      : in out Extended;
           New_Value : Long_Float) := null;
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
        (Extended, Name, "TextureProgressBar", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TextureProgressBar;
