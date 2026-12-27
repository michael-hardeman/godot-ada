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
limited with Godot.ButtonGroup;
limited with Godot.InputEvent;
limited with Godot.Shortcut;

package Godot.BaseButton is

   --  Abstract base class for GUI buttons.
   --
   --  BaseButton is an abstract base class for GUI buttons. It doesn't display anything by itself.
   type BaseButton is new Godot.Control.Control with null record;

   type DrawMode is
      --  The normal state (i.e. not pressed, not hovered, not toggled and enabled) of buttons.
     (DRAW_NORMAL,
      --  The state of buttons are pressed.
      DRAW_PRESSED,
      --  The state of buttons are hovered.
      DRAW_HOVER,
      --  The state of buttons are disabled.
      DRAW_DISABLED,
      --  The state of buttons are both hovered and pressed.
      DRAW_HOVER_PRESSED);
   for DrawMode use
     (DRAW_NORMAL => 0,
      DRAW_PRESSED => 1,
      DRAW_HOVER => 2,
      DRAW_DISABLED => 3,
      DRAW_HOVER_PRESSED => 4);
   for DrawMode'Size use 64;

   type ActionMode is
      --  Require just a press to consider the button clicked.
     (ACTION_MODE_BUTTON_PRESS,
      --  Require a press and a subsequent release before considering the button clicked.
      ACTION_MODE_BUTTON_RELEASE);
   for ActionMode use
     (ACTION_MODE_BUTTON_PRESS => 0,
      ACTION_MODE_BUTTON_RELEASE => 1);
   for ActionMode'Size use 64;

   --  A new BaseButton, like BaseButton.new () in GDScript.
   function Create return BaseButton'Class;

   --  Presses the button. This causes the corresponding virtual method to be called and the corresponding signal
   --  to be emitted, depending on toggle_mode. If disabled is true, nothing happens.
   --  Note: This method does not change the visual state of the button and does not grab focus to the button.
   procedure Press (Self : Godot.BaseButton.BaseButton);

   --  If true, the button's state is pressed. Means the button is pressed down or toggled (if toggle_mode is
   --  active). Only works if toggle_mode is true.
   --  Note: Changing the value of button_pressed will result in toggled to be emitted. If you want to change the
   --  pressed state without emitting that signal, use Set_Pressed_No_Signal.
   procedure Set_Pressed (Self : Godot.BaseButton.BaseButton; Pressed : Boolean);

   --  Changes the button_pressed state of the button, without emitting toggled. Use when you just want to change
   --  the state of the button without sending the pressed event (e.g. when initializing scene). Only works if
   --  toggle_mode is true.
   --  Note: This method doesn't unpress other buttons in button_group.
   procedure Set_Pressed_No_Signal (Self : Godot.BaseButton.BaseButton; Pressed : Boolean);

   --  If true, the button's state is pressed. Means the button is pressed down or toggled (if toggle_mode is
   --  active). Only works if toggle_mode is true.
   --  Note: Changing the value of button_pressed will result in toggled to be emitted. If you want to change the
   --  pressed state without emitting that signal, use Set_Pressed_No_Signal.
   function Is_Pressed (Self : Godot.BaseButton.BaseButton) return Boolean;

   --  Returns true if the mouse has entered the button and has not left it yet.
   function Is_Hovered (Self : Godot.BaseButton.BaseButton) return Boolean;

   --  If true, the button is in toggle mode. Makes the button flip state between pressed and unpressed each time
   --  its area is clicked.
   procedure Set_Toggle_Mode (Self : Godot.BaseButton.BaseButton; Enabled : Boolean);

   --  If true, the button is in toggle mode. Makes the button flip state between pressed and unpressed each time
   --  its area is clicked.
   function Is_Toggle_Mode (Self : Godot.BaseButton.BaseButton) return Boolean;

   --  If true, the button will add information about its shortcut in the tooltip. This includes the shortcut's
   --  events and its Resource.resource_name. If both events and name are empty, the shortcut will not be
   --  included.
   --  Note: This property does nothing when the tooltip control is customized using Control.Make_Custom_Tooltip.
   procedure Set_Shortcut_In_Tooltip (Self : Godot.BaseButton.BaseButton; Enabled : Boolean);

   --  If true, the button will add information about its shortcut in the tooltip. This includes the shortcut's
   --  events and its Resource.resource_name. If both events and name are empty, the shortcut will not be
   --  included.
   --  Note: This property does nothing when the tooltip control is customized using Control.Make_Custom_Tooltip.
   function Is_Shortcut_In_Tooltip_Enabled (Self : Godot.BaseButton.BaseButton) return Boolean;

   --  If true, the button is in disabled state and can't be clicked or toggled.
   --  Note: If the button is disabled while held down, button_up will be emitted.
   procedure Set_Disabled (Self : Godot.BaseButton.BaseButton; Disabled : Boolean);

   --  If true, the button is in disabled state and can't be clicked or toggled.
   --  Note: If the button is disabled while held down, button_up will be emitted.
   function Is_Disabled (Self : Godot.BaseButton.BaseButton) return Boolean;

   --  Determines when the button is considered clicked.
   procedure Set_Action_Mode (Self : Godot.BaseButton.BaseButton; Mode : Godot.BaseButton.ActionMode);

   --  Determines when the button is considered clicked.
   function Get_Action_Mode (Self : Godot.BaseButton.BaseButton) return Godot.BaseButton.ActionMode;

   --  Binary mask to choose which mouse buttons this button will respond to.
   --  To allow both left-click and right-click, use MOUSE_BUTTON_MASK_LEFT | MOUSE_BUTTON_MASK_RIGHT.
   procedure Set_Button_Mask (Self : Godot.BaseButton.BaseButton; Mask : Godot.Global_Scope.MouseButtonMask);

   --  Binary mask to choose which mouse buttons this button will respond to.
   --  To allow both left-click and right-click, use MOUSE_BUTTON_MASK_LEFT | MOUSE_BUTTON_MASK_RIGHT.
   function Get_Button_Mask (Self : Godot.BaseButton.BaseButton) return Godot.Global_Scope.MouseButtonMask;

   --  Returns the visual state used to draw the button. This is useful mainly when implementing your own draw
   --  code by either overriding _draw() or connecting to "draw" signal. The visual state of the button is
   --  defined by the DrawMode enum.
   function Get_Draw_Mode (Self : Godot.BaseButton.BaseButton) return Godot.BaseButton.DrawMode;

   --  If true, the button stays pressed when moving the cursor outside the button while pressing it.
   --  Note: This property only affects the button's visual appearance. Signals will be emitted at the same
   --  moment regardless of this property's value.
   procedure Set_Keep_Pressed_Outside (Self : Godot.BaseButton.BaseButton; Enabled : Boolean);

   --  If true, the button stays pressed when moving the cursor outside the button while pressing it.
   --  Note: This property only affects the button's visual appearance. Signals will be emitted at the same
   --  moment regardless of this property's value.
   function Is_Keep_Pressed_Outside (Self : Godot.BaseButton.BaseButton) return Boolean;

   --  If true, the button will highlight for a short amount of time when its shortcut is activated. If false and
   --  toggle_mode is false, the shortcut will activate without any visual feedback.
   procedure Set_Shortcut_Feedback (Self : Godot.BaseButton.BaseButton; Enabled : Boolean);

   --  If true, the button will highlight for a short amount of time when its shortcut is activated. If false and
   --  toggle_mode is false, the shortcut will activate without any visual feedback.
   function Is_Shortcut_Feedback (Self : Godot.BaseButton.BaseButton) return Boolean;

   --  Shortcut associated to the button.
   procedure Set_Shortcut (Self : Godot.BaseButton.BaseButton; Shortcut_Value : Godot.Shortcut.Shortcut'Class);

   --  Shortcut associated to the button.
   function Get_Shortcut (Self : Godot.BaseButton.BaseButton) return Godot.Shortcut.Shortcut'Class;

   --  The ButtonGroup associated with the button. Not to be confused with node groups.
   --  Note: The button will be configured as a radio button if a ButtonGroup is assigned to it.
   procedure Set_Button_Group
     (Self         : Godot.BaseButton.BaseButton;
      Button_Group : Godot.ButtonGroup.ButtonGroup'Class);

   --  The ButtonGroup associated with the button. Not to be confused with node groups.
   --  Note: The button will be configured as a radio button if a ButtonGroup is assigned to it.
   function Get_Button_Group (Self : Godot.BaseButton.BaseButton) return Godot.ButtonGroup.ButtonGroup'Class;

   --  Make Extended, an Ada type derived from BaseButton, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.BaseButton.BaseButton with private;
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
      --  Called when the button is pressed. If you need to know the button's pressed state (and toggle_mode
      --  is active), use Toggled instead.
      Pressed :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the button is toggled (only if toggle_mode is active).
      Toggled :
        access procedure
          (Self       : in out Extended;
           Toggled_On : Boolean) := null;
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
        (Extended, Name, "BaseButton", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.BaseButton;
