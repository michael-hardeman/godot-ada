--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Godot.VBoxContainer;
limited with Godot.InputEvent;

package Godot.ColorPicker is

   --  A widget that provides an interface for selecting or modifying a color.
   --
   --  A widget that provides an interface for selecting or modifying a color. It can optionally provide
   --  functionalities like a color sampler (eyedropper), color modes, and presets.
   --  Note: This control is the color picker widget itself. You can use a ColorPickerButton instead if you need
   --  a button that brings up a ColorPicker in a popup.
   type ColorPicker is new Godot.VBoxContainer.VBoxContainer with null record;

   type ColorModeType is
      --  Allows editing the color with Red/Green/Blue sliders in sRGB color space.
     (MODE_RGB,
      --  Allows editing the color with Hue/Saturation/Value sliders.
      MODE_HSV,
      MODE_RAW,
      --  Allows editing the color with Hue/Saturation/Lightness sliders.
      --  OKHSL is a new color space similar to HSL but that better match perception by leveraging the Oklab
      --  color space which is designed to be simple to use, while doing a good job at predicting perceived
      --  lightness, chroma and hue.
      --  Okhsv and Okhsl color spaces (https://bottosson.github.io/posts/colorpicker/)
      MODE_OKHSL);
   for ColorModeType use
     (MODE_RGB => 0,
      MODE_HSV => 1,
      MODE_RAW => 2,
      MODE_OKHSL => 3);
   for ColorModeType'Size use 64;
   --  Allows editing the color with Red/Green/Blue sliders in linear color space.
   MODE_LINEAR : constant ColorModeType := MODE_RAW;

   type PickerShapeType is
      --  HSV Color Model rectangle color space.
     (SHAPE_HSV_RECTANGLE,
      --  HSV Color Model rectangle color space with a wheel.
      SHAPE_HSV_WHEEL,
      --  HSV Color Model circle color space. Use Saturation as a radius.
      SHAPE_VHS_CIRCLE,
      --  HSL OK Color Model circle color space.
      SHAPE_OKHSL_CIRCLE,
      --  The color space shape and the shape select button are hidden. Can't be selected from the shapes
      --  popup.
      SHAPE_NONE,
      --  OKHSL Color Model rectangle with constant lightness.
      SHAPE_OK_HS_RECTANGLE,
      --  OKHSL Color Model rectangle with constant saturation.
      SHAPE_OK_HL_RECTANGLE);
   for PickerShapeType use
     (SHAPE_HSV_RECTANGLE => 0,
      SHAPE_HSV_WHEEL => 1,
      SHAPE_VHS_CIRCLE => 2,
      SHAPE_OKHSL_CIRCLE => 3,
      SHAPE_NONE => 4,
      SHAPE_OK_HS_RECTANGLE => 5,
      SHAPE_OK_HL_RECTANGLE => 6);
   for PickerShapeType'Size use 64;

   --  A new ColorPicker, like ColorPicker.new () in GDScript.
   function Create return ColorPicker'Class;

   --  The currently selected color.
   procedure Set_Pick_Color (Self : Godot.ColorPicker.ColorPicker; Color_Value : Godot.Color);

   --  The currently selected color.
   function Get_Pick_Color (Self : Godot.ColorPicker.ColorPicker) return Godot.Color;

   --  If true, the color will apply only after the user releases the mouse button, otherwise it will apply
   --  immediately even in mouse motion event (which can cause performance issues).
   procedure Set_Deferred_Mode (Self : Godot.ColorPicker.ColorPicker; Mode : Boolean);

   --  If true, the color will apply only after the user releases the mouse button, otherwise it will apply
   --  immediately even in mouse motion event (which can cause performance issues).
   function Is_Deferred_Mode (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   --  The currently selected color mode.
   procedure Set_Color_Mode (Self : Godot.ColorPicker.ColorPicker; Color_Mode : Godot.ColorPicker.ColorModeType);

   --  The currently selected color mode.
   function Get_Color_Mode (Self : Godot.ColorPicker.ColorPicker) return Godot.ColorPicker.ColorModeType;

   --  If true, shows an alpha channel slider (opacity).
   procedure Set_Edit_Alpha (Self : Godot.ColorPicker.ColorPicker; Show : Boolean);

   --  If true, shows an alpha channel slider (opacity).
   function Is_Editing_Alpha (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   --  If true, shows an intensity slider. The intensity is applied as follows: convert the color to linear
   --  encoding, multiply it by 2 ** intensity, and then convert it back to nonlinear sRGB encoding.
   procedure Set_Edit_Intensity (Self : Godot.ColorPicker.ColorPicker; Show : Boolean);

   --  If true, shows an intensity slider. The intensity is applied as follows: convert the color to linear
   --  encoding, multiply it by 2 ** intensity, and then convert it back to nonlinear sRGB encoding.
   function Is_Editing_Intensity (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   --  If true, it's possible to add presets under Swatches. If false, the button to add presets is disabled.
   procedure Set_Can_Add_Swatches (Self : Godot.ColorPicker.ColorPicker; Enabled : Boolean);

   --  If true, it's possible to add presets under Swatches. If false, the button to add presets is disabled.
   function Are_Swatches_Enabled (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   --  If true, the Swatches and Recent Colors presets are visible.
   procedure Set_Presets_Visible (Self : Godot.ColorPicker.ColorPicker; Visible : Boolean);

   --  If true, the Swatches and Recent Colors presets are visible.
   function Are_Presets_Visible (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   --  If true, the color mode buttons are visible.
   procedure Set_Modes_Visible (Self : Godot.ColorPicker.ColorPicker; Visible : Boolean);

   --  If true, the color mode buttons are visible.
   function Are_Modes_Visible (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   --  If true, the color sampler and color preview are visible.
   procedure Set_Sampler_Visible (Self : Godot.ColorPicker.ColorPicker; Visible : Boolean);

   --  If true, the color sampler and color preview are visible.
   function Is_Sampler_Visible (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   --  If true, the color sliders are visible.
   procedure Set_Sliders_Visible (Self : Godot.ColorPicker.ColorPicker; Visible : Boolean);

   --  If true, the color sliders are visible.
   function Are_Sliders_Visible (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   --  If true, the hex color code input field is visible.
   procedure Set_Hex_Visible (Self : Godot.ColorPicker.ColorPicker; Visible : Boolean);

   --  If true, the hex color code input field is visible.
   function Is_Hex_Visible (Self : Godot.ColorPicker.ColorPicker) return Boolean;

   --  Adds the given color to a list of color presets. The presets are displayed in the color picker and the
   --  user will be able to select them.
   --  Note: The presets list is only for this color picker.
   procedure Add_Preset (Self : Godot.ColorPicker.ColorPicker; Color_Value : Godot.Color);

   --  Removes the given color from the list of color presets of this color picker.
   procedure Erase_Preset (Self : Godot.ColorPicker.ColorPicker; Color_Value : Godot.Color);

   --  Returns the list of colors in the presets of the color picker.
   function Get_Presets (Self : Godot.ColorPicker.ColorPicker) return Godot.PackedColorArray;

   --  Adds the given color to a list of color recent presets so that it can be picked later. Recent presets are
   --  the colors that were picked recently, a new preset is automatically created and added to recent presets
   --  when you pick a new color.
   --  Note: The recent presets list is only for this color picker.
   procedure Add_Recent_Preset (Self : Godot.ColorPicker.ColorPicker; Color_Value : Godot.Color);

   --  Removes the given color from the list of color recent presets of this color picker.
   procedure Erase_Recent_Preset (Self : Godot.ColorPicker.ColorPicker; Color_Value : Godot.Color);

   --  Returns the list of colors in the recent presets of the color picker.
   function Get_Recent_Presets (Self : Godot.ColorPicker.ColorPicker) return Godot.PackedColorArray;

   --  The shape of the color space view.
   procedure Set_Picker_Shape (Self : Godot.ColorPicker.ColorPicker; Shape : Godot.ColorPicker.PickerShapeType);

   --  The shape of the color space view.
   function Get_Picker_Shape (Self : Godot.ColorPicker.ColorPicker) return Godot.ColorPicker.PickerShapeType;

   --  Make Extended, an Ada type derived from ColorPicker, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ColorPicker.ColorPicker with private;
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
      --  Implement to return a list of allowed horizontal Control.SizeFlags for child nodes. This doesn't
      --  technically prevent the usages of any other size flags, if your implementation requires that. This
      --  only limits the options available to the user in the Inspector dock. (Godot's
      --  _get_allowed_size_flags_horizontal; in full: Godot.Container.Extension)
      Get_Allowed_Size_Flags_Horizontal :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := null;
      --  Implement to return a list of allowed vertical Control.SizeFlags for child nodes. This doesn't
      --  technically prevent the usages of any other size flags, if your implementation requires that. This
      --  only limits the options available to the user in the Inspector dock. (Godot's
      --  _get_allowed_size_flags_vertical; in full: Godot.Container.Extension)
      Get_Allowed_Size_Flags_Vertical :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := null;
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
        (Extended, Name, "ColorPicker", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ColorPicker;
