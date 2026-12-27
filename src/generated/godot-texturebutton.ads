--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.BaseButton;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.BitMap;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.TextureButton is

   --  Texture-based button. Supports Pressed, Hover, Disabled and Focused states.
   --
   --  TextureButton has the same functionality as Button, except it uses sprites instead of Godot's Theme
   --  resource. It is faster to create, but it doesn't support localization like more complex Controls.
   --  See also BaseButton which contains common properties and methods associated with this node.
   --  Note: Setting a texture for the "normal" state (texture_normal) is recommended. If texture_normal is not
   --  set, the TextureButton will still receive input events and be clickable, but the user will not be able to
   --  see it unless they activate another one of its states with a texture assigned (e.g., hover over it to show
   --  texture_hover).
   type TextureButton is new Godot.BaseButton.BaseButton with null record;

   type StretchMode is
      --  Scale to fit the node's bounding rectangle.
     (STRETCH_SCALE,
      --  Tile inside the node's bounding rectangle.
      STRETCH_TILE,
      --  The texture keeps its original size and stays in the bounding rectangle's top-left corner.
      STRETCH_KEEP,
      --  The texture keeps its original size and stays centered in the node's bounding rectangle.
      STRETCH_KEEP_CENTERED,
      --  Scale the texture to fit the node's bounding rectangle, but maintain the texture's aspect ratio.
      STRETCH_KEEP_ASPECT,
      --  Scale the texture to fit the node's bounding rectangle, center it, and maintain its aspect ratio.
      STRETCH_KEEP_ASPECT_CENTERED,
      --  Scale the texture so that the shorter side fits the bounding rectangle. The other side clips to the
      --  node's limits.
      STRETCH_KEEP_ASPECT_COVERED);
   for StretchMode use
     (STRETCH_SCALE => 0,
      STRETCH_TILE => 1,
      STRETCH_KEEP => 2,
      STRETCH_KEEP_CENTERED => 3,
      STRETCH_KEEP_ASPECT => 4,
      STRETCH_KEEP_ASPECT_CENTERED => 5,
      STRETCH_KEEP_ASPECT_COVERED => 6);
   for StretchMode'Size use 64;

   --  A new TextureButton, like TextureButton.new () in GDScript.
   function Create return TextureButton'Class;

   --  Texture to display by default, when the node is not in the disabled, hover or pressed state. This texture
   --  is still displayed in the focused state, with texture_focused drawn on top.
   procedure Set_Texture_Normal (Self : Godot.TextureButton.TextureButton; Texture : Godot.Texture2D.Texture2D'Class);

   --  Texture to display on mouse down over the node, if the node has keyboard focus and the player presses the
   --  Enter key or if the player presses the BaseButton.shortcut key. If not assigned, the TextureButton
   --  displays texture_hover instead when pressed.
   procedure Set_Texture_Pressed
     (Self    : Godot.TextureButton.TextureButton;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Texture to display when the mouse hovers over the node. If not assigned, the TextureButton displays
   --  texture_normal instead when hovered over.
   procedure Set_Texture_Hover (Self : Godot.TextureButton.TextureButton; Texture : Godot.Texture2D.Texture2D'Class);

   --  Texture to display when the node is disabled. See BaseButton.disabled. If not assigned, the TextureButton
   --  displays texture_normal instead.
   procedure Set_Texture_Disabled
     (Self    : Godot.TextureButton.TextureButton;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Texture to overlay on the base texture when the node has mouse or keyboard focus. Because texture_focused
   --  is displayed on top of the base texture, a partially transparent texture should be used to ensure the base
   --  texture remains visible. A texture that represents an outline or an underline works well for this purpose.
   --  To disable the focus visual effect, assign a fully transparent texture of any size. Note that disabling
   --  the focus visual effect will harm keyboard/controller navigation usability, so this is not recommended for
   --  accessibility reasons.
   procedure Set_Texture_Focused
     (Self    : Godot.TextureButton.TextureButton;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Pure black and white BitMap image to use for click detection. On the mask, white pixels represent the
   --  button's clickable area. Use it to create buttons with curved shapes.
   procedure Set_Click_Mask (Self : Godot.TextureButton.TextureButton; Mask : Godot.BitMap.BitMap'Class);

   --  If true, the size of the texture won't be considered for minimum size calculation, so the TextureButton
   --  can be shrunk down past the texture size.
   procedure Set_Ignore_Texture_Size (Self : Godot.TextureButton.TextureButton; Ignore : Boolean);

   --  Controls the texture's behavior when you resize the node's bounding rectangle. See the StretchMode
   --  constants for available options.
   procedure Set_Stretch_Mode (Self : Godot.TextureButton.TextureButton; Mode : Godot.TextureButton.StretchMode);

   --  If true, texture is flipped horizontally.
   procedure Set_Flip_H (Self : Godot.TextureButton.TextureButton; Enable : Boolean);

   --  If true, texture is flipped horizontally.
   function Is_Flipped_H (Self : Godot.TextureButton.TextureButton) return Boolean;

   --  If true, texture is flipped vertically.
   procedure Set_Flip_V (Self : Godot.TextureButton.TextureButton; Enable : Boolean);

   --  If true, texture is flipped vertically.
   function Is_Flipped_V (Self : Godot.TextureButton.TextureButton) return Boolean;

   --  Texture to display by default, when the node is not in the disabled, hover or pressed state. This texture
   --  is still displayed in the focused state, with texture_focused drawn on top.
   function Get_Texture_Normal (Self : Godot.TextureButton.TextureButton) return Godot.Texture2D.Texture2D'Class;

   --  Texture to display on mouse down over the node, if the node has keyboard focus and the player presses the
   --  Enter key or if the player presses the BaseButton.shortcut key. If not assigned, the TextureButton
   --  displays texture_hover instead when pressed.
   function Get_Texture_Pressed (Self : Godot.TextureButton.TextureButton) return Godot.Texture2D.Texture2D'Class;

   --  Texture to display when the mouse hovers over the node. If not assigned, the TextureButton displays
   --  texture_normal instead when hovered over.
   function Get_Texture_Hover (Self : Godot.TextureButton.TextureButton) return Godot.Texture2D.Texture2D'Class;

   --  Texture to display when the node is disabled. See BaseButton.disabled. If not assigned, the TextureButton
   --  displays texture_normal instead.
   function Get_Texture_Disabled (Self : Godot.TextureButton.TextureButton) return Godot.Texture2D.Texture2D'Class;

   --  Texture to overlay on the base texture when the node has mouse or keyboard focus. Because texture_focused
   --  is displayed on top of the base texture, a partially transparent texture should be used to ensure the base
   --  texture remains visible. A texture that represents an outline or an underline works well for this purpose.
   --  To disable the focus visual effect, assign a fully transparent texture of any size. Note that disabling
   --  the focus visual effect will harm keyboard/controller navigation usability, so this is not recommended for
   --  accessibility reasons.
   function Get_Texture_Focused (Self : Godot.TextureButton.TextureButton) return Godot.Texture2D.Texture2D'Class;

   --  Pure black and white BitMap image to use for click detection. On the mask, white pixels represent the
   --  button's clickable area. Use it to create buttons with curved shapes.
   function Get_Click_Mask (Self : Godot.TextureButton.TextureButton) return Godot.BitMap.BitMap'Class;

   --  If true, the size of the texture won't be considered for minimum size calculation, so the TextureButton
   --  can be shrunk down past the texture size.
   function Get_Ignore_Texture_Size (Self : Godot.TextureButton.TextureButton) return Boolean;

   --  Controls the texture's behavior when you resize the node's bounding rectangle. See the StretchMode
   --  constants for available options.
   function Get_Stretch_Mode (Self : Godot.TextureButton.TextureButton) return Godot.TextureButton.StretchMode;

   --  Make Extended, an Ada type derived from TextureButton, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextureButton.TextureButton with private;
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
      --  is active), use Toggled instead. (Godot's _pressed; in full: Godot.BaseButton.Extension)
      Pressed :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the button is toggled (only if toggle_mode is active). (Godot's _toggled; in full:
      --  Godot.BaseButton.Extension)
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
        (Extended, Name, "TextureButton", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TextureButton;
