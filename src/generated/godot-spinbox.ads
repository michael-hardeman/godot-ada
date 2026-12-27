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
limited with Godot.LineEdit;

package Godot.SpinBox is

   --  An input field for numbers.
   --
   --  SpinBox is a numerical input text field. It allows entering integers and floating-point numbers. The
   --  SpinBox also has up and down buttons that can be clicked to increase or decrease the value. The value can
   --  also be changed by dragging the mouse up or down over the SpinBox's arrows.
   --  Additionally, mathematical expressions can be entered. These are evaluated when the user presses Enter
   --  while editing the SpinBox's text field. This uses the Expression class to parse and evaluate the
   --  expression. The result of the expression is then set as the value of the SpinBox. Some examples of valid
   --  expressions are 5 + 2 * 3, pow(2, 4), and PI + sin(0.5). Expressions are case-sensitive.
   --  Example: Create a SpinBox, disable its context menu and set its text alignment to right.
   --
   --    var spin_box = SpinBox.new()
   --    add_child(spin_box)
   --    var line_edit = spin_box.get_line_edit()
   --    line_edit.context_menu_enabled = false
   --    spin_box.horizontal_alignment = LineEdit.HORIZONTAL_ALIGNMENT_RIGHT
   --
   --  See Range class for more options over the SpinBox.
   --  Note: With the SpinBox's context menu disabled, you can right-click the bottom half of the spinbox to set
   --  the value to its minimum, while right-clicking the top half sets the value to its maximum.
   --  Note: SpinBox relies on an underlying LineEdit node. To theme a SpinBox's background and audio feedback on
   --  its text field, add theme items for LineEdit and customize them. The LineEdit has the SpinBoxInnerLineEdit
   --  theme variation, so that you can give it a distinct appearance from regular LineEdits.
   --  Note: If you want to implement drag and drop for the underlying LineEdit, you can use
   --  Control.Set_Drag_Forwarding on the node returned by Get_Line_Edit.
   type SpinBox is new Godot.GRange.GRange with null record;

   --  A new SpinBox, like SpinBox.new () in GDScript.
   function Create return SpinBox'Class;

   --  Changes the alignment of the underlying LineEdit.
   procedure Set_Horizontal_Alignment
     (Self      : Godot.SpinBox.SpinBox;
      Alignment : Godot.Global_Scope.HorizontalAlignment);

   --  Changes the alignment of the underlying LineEdit.
   function Get_Horizontal_Alignment (Self : Godot.SpinBox.SpinBox) return Godot.Global_Scope.HorizontalAlignment;

   --  The formatting of the displayed numeric value, using the same rules as String's % operator (see GDScript
   --  format strings ($DOCS_URL/tutorials/scripting/gdscript/gdscript_format_string.html)). If empty, the value
   --  is displayed with no special formatting. If the format string is invalid, the SpinBox will display
   --  "<Invalid>", with the error message available as a configuration warning.
   --  The following format strings can be used as examples:
   --  - "(%s)" displays as a number in parentheses (e.g. (6.9)).
   --  - "%d ms" displays as an integer with milliseconds unit (e.g. 420 ms).
   --  - "%0.2f%%" displays as a percentage, with 2 decimal places of precision (e.g. 21.37%).
   procedure Set_Format (Self : Godot.SpinBox.SpinBox; Format : Godot.GString);

   --  The formatting of the displayed numeric value, using the same rules as String's % operator (see GDScript
   --  format strings ($DOCS_URL/tutorials/scripting/gdscript/gdscript_format_string.html)). If empty, the value
   --  is displayed with no special formatting. If the format string is invalid, the SpinBox will display
   --  "<Invalid>", with the error message available as a configuration warning.
   --  The following format strings can be used as examples:
   --  - "(%s)" displays as a number in parentheses (e.g. (6.9)).
   --  - "%d ms" displays as an integer with milliseconds unit (e.g. 420 ms).
   --  - "%0.2f%%" displays as a percentage, with 2 decimal places of precision (e.g. 21.37%).
   function Get_Format (Self : Godot.SpinBox.SpinBox) return Godot.GString;

   --  Plural version of format. Used only if format is not empty and format_auto_translate_mode is not disabled.
   --  If either format or this contain %s the other must also use it. See also Object.Tr_N.
   procedure Set_Plural_Format (Self : Godot.SpinBox.SpinBox; Format : Godot.GString);

   --  Plural version of format. Used only if format is not empty and format_auto_translate_mode is not disabled.
   --  If either format or this contain %s the other must also use it. See also Object.Tr_N.
   function Get_Plural_Format (Self : Godot.SpinBox.SpinBox) return Godot.GString;

   --  Auto-translation mode for the format. Useful when the format has a word that can be translated.
   procedure Set_Format_Auto_Translate_Mode (Self : Godot.SpinBox.SpinBox; Mode : Godot.Node.AutoTranslateMode);

   --  Auto-translation mode for the format. Useful when the format has a word that can be translated.
   function Get_Format_Auto_Translate_Mode (Self : Godot.SpinBox.SpinBox) return Godot.Node.AutoTranslateMode;

   --  Adds the specified suffix string after the numerical value of the SpinBox. This is used only if format is
   --  empty.
   procedure Set_Suffix (Self : Godot.SpinBox.SpinBox; Suffix : Godot.GString);

   --  Adds the specified suffix string after the numerical value of the SpinBox. This is used only if format is
   --  empty.
   function Get_Suffix (Self : Godot.SpinBox.SpinBox) return Godot.GString;

   --  Adds the specified prefix string before the numerical value of the SpinBox. This is used only if format is
   --  empty.
   procedure Set_Prefix (Self : Godot.SpinBox.SpinBox; Prefix : Godot.GString);

   --  Adds the specified prefix string before the numerical value of the SpinBox. This is used only if format is
   --  empty.
   function Get_Prefix (Self : Godot.SpinBox.SpinBox) return Godot.GString;

   --  If true, the SpinBox will be editable. Otherwise, it will be read only.
   procedure Set_Editable (Self : Godot.SpinBox.SpinBox; Enabled : Boolean);

   --  If not 0, sets the step when interacting with the arrow buttons of the SpinBox.
   --  Note: Range.value will still be rounded to a multiple of Range.step.
   procedure Set_Custom_Arrow_Step (Self : Godot.SpinBox.SpinBox; Arrow_Step : Long_Float);

   --  If not 0, sets the step when interacting with the arrow buttons of the SpinBox.
   --  Note: Range.value will still be rounded to a multiple of Range.step.
   function Get_Custom_Arrow_Step (Self : Godot.SpinBox.SpinBox) return Long_Float;

   --  If true, the value will be rounded to a multiple of custom_arrow_step when interacting with the arrow
   --  buttons. Otherwise, increments the value by custom_arrow_step and then rounds it according to Range.step.
   procedure Set_Custom_Arrow_Round (Self : Godot.SpinBox.SpinBox; Round : Boolean);

   --  If true, the value will be rounded to a multiple of custom_arrow_step when interacting with the arrow
   --  buttons. Otherwise, increments the value by custom_arrow_step and then rounds it according to Range.step.
   function Is_Custom_Arrow_Rounding (Self : Godot.SpinBox.SpinBox) return Boolean;

   --  If true, the SpinBox will be editable. Otherwise, it will be read only.
   function Is_Editable (Self : Godot.SpinBox.SpinBox) return Boolean;

   --  Sets the value of the Range for this SpinBox when the LineEdit text is changed instead of submitted. See
   --  LineEdit.text_changed and LineEdit.text_submitted.
   --  Note: If set to true, this will interfere with entering mathematical expressions in the SpinBox. The
   --  SpinBox will try to evaluate the expression as you type, which means symbols like a trailing + are removed
   --  immediately by the expression being evaluated.
   procedure Set_Update_On_Text_Changed (Self : Godot.SpinBox.SpinBox; Enabled : Boolean);

   --  Sets the value of the Range for this SpinBox when the LineEdit text is changed instead of submitted. See
   --  LineEdit.text_changed and LineEdit.text_submitted.
   --  Note: If set to true, this will interfere with entering mathematical expressions in the SpinBox. The
   --  SpinBox will try to evaluate the expression as you type, which means symbols like a trailing + are removed
   --  immediately by the expression being evaluated.
   function Get_Update_On_Text_Changed (Self : Godot.SpinBox.SpinBox) return Boolean;

   --  If true, the SpinBox will select the whole text when the LineEdit gains focus. Clicking the up and down
   --  arrows won't trigger this behavior.
   procedure Set_Select_All_On_Focus (Self : Godot.SpinBox.SpinBox; Enabled : Boolean);

   --  If true, the SpinBox will select the whole text when the LineEdit gains focus. Clicking the up and down
   --  arrows won't trigger this behavior.
   function Is_Select_All_On_Focus (Self : Godot.SpinBox.SpinBox) return Boolean;

   --  Applies the current value of this SpinBox. This is equivalent to pressing Enter while editing the LineEdit
   --  used by the SpinBox. This will cause LineEdit.text_submitted to be emitted and its currently contained
   --  expression to be evaluated.
   procedure Apply (Self : Godot.SpinBox.SpinBox);

   --  Returns the LineEdit instance from this SpinBox. You can use it to access properties and methods of
   --  LineEdit.
   --  Warning: This is a required internal node, removing and freeing it may cause a crash. If you wish to hide
   --  it or any of its children, use their CanvasItem.visible property.
   function Get_Line_Edit (Self : Godot.SpinBox.SpinBox) return Godot.LineEdit.LineEdit'Class;

   --  Make Extended, an Ada type derived from SpinBox, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SpinBox.SpinBox with private;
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
        (Extended, Name, "SpinBox", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.SpinBox;
