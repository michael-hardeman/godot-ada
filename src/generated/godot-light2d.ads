--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node2D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;

package Godot.Light2D is

   --  Casts light in a 2D environment.
   --
   --  Casts light in a 2D environment. A light is defined as a color, an energy value, a mode (see constants),
   --  and various other parameters (range and shadows-related).
   type Light2D is new Godot.Node2D.Node2D with null record;

   type ShadowFilter is
      --  No filter applies to the shadow map. This provides hard shadow edges and is the fastest to render.
      --  See shadow_filter.
     (SHADOW_FILTER_NONE,
      --  Percentage closer filtering (5 samples) applies to the shadow map. This is slower compared to hard
      --  shadow rendering. See shadow_filter.
      SHADOW_FILTER_PCF5,
      --  Percentage closer filtering (13 samples) applies to the shadow map. This is the slowest shadow
      --  filtering mode, and should be used sparingly. See shadow_filter.
      SHADOW_FILTER_PCF13);
   for ShadowFilter use
     (SHADOW_FILTER_NONE => 0,
      SHADOW_FILTER_PCF5 => 1,
      SHADOW_FILTER_PCF13 => 2);
   for ShadowFilter'Size use 64;

   type BlendMode is
      --  Adds the value of pixels corresponding to the Light2D to the values of pixels under it. This is the
      --  common behavior of a light.
     (BLEND_MODE_ADD,
      --  Subtracts the value of pixels corresponding to the Light2D to the values of pixels under it,
      --  resulting in inversed light effect.
      BLEND_MODE_SUB,
      --  Mix the value of pixels corresponding to the Light2D to the values of pixels under it by linear
      --  interpolation.
      BLEND_MODE_MIX);
   for BlendMode use
     (BLEND_MODE_ADD => 0,
      BLEND_MODE_SUB => 1,
      BLEND_MODE_MIX => 2);
   for BlendMode'Size use 64;

   --  If true, Light2D will emit light.
   procedure Set_Enabled (Self : Godot.Light2D.Light2D; Enabled : Boolean);

   --  If true, Light2D will emit light.
   function Is_Enabled (Self : Godot.Light2D.Light2D) return Boolean;

   --  If true, Light2D will only appear when editing the scene.
   procedure Set_Editor_Only (Self : Godot.Light2D.Light2D; Editor_Only : Boolean);

   --  If true, Light2D will only appear when editing the scene.
   function Is_Editor_Only (Self : Godot.Light2D.Light2D) return Boolean;

   --  The Light2D's Color.
   procedure Set_Color (Self : Godot.Light2D.Light2D; Color_Value : Godot.Color);

   --  The Light2D's Color.
   function Get_Color (Self : Godot.Light2D.Light2D) return Godot.Color;

   --  The Light2D's energy value. The larger the value, the stronger the light.
   procedure Set_Energy (Self : Godot.Light2D.Light2D; Energy : Float);

   --  The Light2D's energy value. The larger the value, the stronger the light.
   function Get_Energy (Self : Godot.Light2D.Light2D) return Float;

   --  Minimum z value of objects that are affected by the Light2D.
   procedure Set_Z_Range_Min (Self : Godot.Light2D.Light2D; Z : Integer);

   --  Minimum z value of objects that are affected by the Light2D.
   function Get_Z_Range_Min (Self : Godot.Light2D.Light2D) return Integer;

   --  Maximum z value of objects that are affected by the Light2D.
   procedure Set_Z_Range_Max (Self : Godot.Light2D.Light2D; Z : Integer);

   --  Maximum z value of objects that are affected by the Light2D.
   function Get_Z_Range_Max (Self : Godot.Light2D.Light2D) return Integer;

   --  Minimum layer value of objects that are affected by the Light2D.
   procedure Set_Layer_Range_Min (Self : Godot.Light2D.Light2D; Layer : Integer);

   --  Minimum layer value of objects that are affected by the Light2D.
   function Get_Layer_Range_Min (Self : Godot.Light2D.Light2D) return Integer;

   --  Maximum layer value of objects that are affected by the Light2D.
   procedure Set_Layer_Range_Max (Self : Godot.Light2D.Light2D; Layer : Integer);

   --  Maximum layer value of objects that are affected by the Light2D.
   function Get_Layer_Range_Max (Self : Godot.Light2D.Light2D) return Integer;

   --  The layer mask. Only objects with a matching CanvasItem.light_mask will be affected by the Light2D. See
   --  also shadow_item_cull_mask, which affects which objects can cast shadows.
   --  Note: range_item_cull_mask is ignored by DirectionalLight2D, which will always light a 2D node regardless
   --  of the 2D node's CanvasItem.light_mask.
   procedure Set_Item_Cull_Mask (Self : Godot.Light2D.Light2D; Item_Cull_Mask : Integer);

   --  The layer mask. Only objects with a matching CanvasItem.light_mask will be affected by the Light2D. See
   --  also shadow_item_cull_mask, which affects which objects can cast shadows.
   --  Note: range_item_cull_mask is ignored by DirectionalLight2D, which will always light a 2D node regardless
   --  of the 2D node's CanvasItem.light_mask.
   function Get_Item_Cull_Mask (Self : Godot.Light2D.Light2D) return Integer;

   --  The shadow mask. Used with LightOccluder2D to cast shadows. Only occluders with a matching
   --  CanvasItem.light_mask will cast shadows. See also range_item_cull_mask, which affects which objects can
   --  receive the light.
   procedure Set_Item_Shadow_Cull_Mask (Self : Godot.Light2D.Light2D; Item_Shadow_Cull_Mask : Integer);

   --  The shadow mask. Used with LightOccluder2D to cast shadows. Only occluders with a matching
   --  CanvasItem.light_mask will cast shadows. See also range_item_cull_mask, which affects which objects can
   --  receive the light.
   function Get_Item_Shadow_Cull_Mask (Self : Godot.Light2D.Light2D) return Integer;

   --  If true, the Light2D will cast shadows.
   procedure Set_Shadow_Enabled (Self : Godot.Light2D.Light2D; Enabled : Boolean);

   --  If true, the Light2D will cast shadows.
   function Is_Shadow_Enabled (Self : Godot.Light2D.Light2D) return Boolean;

   --  Smoothing value for shadows. Higher values will result in softer shadows, at the cost of visible streaks
   --  that can appear in shadow rendering. shadow_filter_smooth only has an effect if shadow_filter is
   --  SHADOW_FILTER_PCF5 or SHADOW_FILTER_PCF13.
   procedure Set_Shadow_Smooth (Self : Godot.Light2D.Light2D; Smooth : Float);

   --  Smoothing value for shadows. Higher values will result in softer shadows, at the cost of visible streaks
   --  that can appear in shadow rendering. shadow_filter_smooth only has an effect if shadow_filter is
   --  SHADOW_FILTER_PCF5 or SHADOW_FILTER_PCF13.
   function Get_Shadow_Smooth (Self : Godot.Light2D.Light2D) return Float;

   --  Shadow filter type.
   procedure Set_Shadow_Filter (Self : Godot.Light2D.Light2D; Filter : Godot.Light2D.ShadowFilter);

   --  Shadow filter type.
   function Get_Shadow_Filter (Self : Godot.Light2D.Light2D) return Godot.Light2D.ShadowFilter;

   --  Color of shadows cast by the Light2D.
   procedure Set_Shadow_Color (Self : Godot.Light2D.Light2D; Shadow_Color : Godot.Color);

   --  Color of shadows cast by the Light2D.
   function Get_Shadow_Color (Self : Godot.Light2D.Light2D) return Godot.Color;

   --  The Light2D's blend mode.
   procedure Set_Blend_Mode (Self : Godot.Light2D.Light2D; Mode : Godot.Light2D.BlendMode);

   --  The Light2D's blend mode.
   function Get_Blend_Mode (Self : Godot.Light2D.Light2D) return Godot.Light2D.BlendMode;

   --  Sets the light's height, which is used in 2D normal mapping. See PointLight2D.height and
   --  DirectionalLight2D.height.
   procedure Set_Height (Self : Godot.Light2D.Light2D; Height : Float);

   --  Returns the light's height, which is used in 2D normal mapping. See PointLight2D.height and
   --  DirectionalLight2D.height.
   function Get_Height (Self : Godot.Light2D.Light2D) return Float;

   --  Make Extended, an Ada type derived from Light2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Light2D.Light2D with private;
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
        (Extended, Name, "Light2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Light2D;
