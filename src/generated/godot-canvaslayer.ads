--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;

package Godot.CanvasLayer is

   --  A node used for independent rendering of objects within a 2D scene.
   --
   --  CanvasItem-derived nodes that are direct or indirect children of a CanvasLayer will be drawn in that
   --  layer. The layer is a numeric index that defines the draw order. The default 2D scene renders with index
   --  0, so a CanvasLayer with index -1 will be drawn below, and a CanvasLayer with index 1 will be drawn above.
   --  This order will hold regardless of the CanvasItem.z_index of the nodes within each layer.
   --  CanvasLayers can be hidden and they can also optionally follow the viewport. This makes them useful for
   --  HUDs like health bar overlays (on layers 1 and higher) or backgrounds (on layers -1 and lower).
   --  Note: Embedded Windows are placed on layer 1024. CanvasItems on layers 1025 and higher appear in front of
   --  embedded windows.
   --  Note: Each CanvasLayer is drawn on one specific Viewport and cannot be shared between multiple Viewports,
   --  see custom_viewport. When using multiple Viewports, for example in a split-screen game, you need to create
   --  an individual CanvasLayer for each Viewport you want it to be drawn on.
   type CanvasLayer is new Godot.Node.Node with null record;

   --  A new CanvasLayer, like CanvasLayer.new () in GDScript.
   function Create return CanvasLayer'Class;

   --  Layer index for draw order. Lower values are drawn behind higher values.
   --  Note: If multiple CanvasLayers have the same layer index, CanvasItem children of one CanvasLayer are drawn
   --  behind the CanvasItem children of the other CanvasLayer. Which CanvasLayer is drawn in front is
   --  non-deterministic.
   --  Note: The layer index should be between RenderingServer.CANVAS_LAYER_MIN and
   --  RenderingServer.CANVAS_LAYER_MAX (inclusive). Any other value will wrap around.
   procedure Set_Layer (Self : Godot.CanvasLayer.CanvasLayer; Layer : Integer);

   --  Layer index for draw order. Lower values are drawn behind higher values.
   --  Note: If multiple CanvasLayers have the same layer index, CanvasItem children of one CanvasLayer are drawn
   --  behind the CanvasItem children of the other CanvasLayer. Which CanvasLayer is drawn in front is
   --  non-deterministic.
   --  Note: The layer index should be between RenderingServer.CANVAS_LAYER_MIN and
   --  RenderingServer.CANVAS_LAYER_MAX (inclusive). Any other value will wrap around.
   function Get_Layer (Self : Godot.CanvasLayer.CanvasLayer) return Integer;

   --  If false, any CanvasItem under this CanvasLayer will be hidden.
   --  Unlike CanvasItem.visible, visibility of a CanvasLayer isn't propagated to underlying layers.
   procedure Set_Visible (Self : Godot.CanvasLayer.CanvasLayer; Visible : Boolean);

   --  If false, any CanvasItem under this CanvasLayer will be hidden.
   --  Unlike CanvasItem.visible, visibility of a CanvasLayer isn't propagated to underlying layers.
   function Is_Visible (Self : Godot.CanvasLayer.CanvasLayer) return Boolean;

   --  Shows any CanvasItem under this CanvasLayer. This is equivalent to setting visible to true.
   procedure Show (Self : Godot.CanvasLayer.CanvasLayer);

   --  Hides any CanvasItem under this CanvasLayer. This is equivalent to setting visible to false.
   procedure Hide (Self : Godot.CanvasLayer.CanvasLayer);

   --  The layer's transform.
   procedure Set_Transform (Self : Godot.CanvasLayer.CanvasLayer; Transform : Godot.Transform2D);

   --  The layer's transform.
   function Get_Transform (Self : Godot.CanvasLayer.CanvasLayer) return Godot.Transform2D;

   --  Returns the transform from the CanvasLayer's coordinate system to the Viewport's coordinate system.
   function Get_Final_Transform (Self : Godot.CanvasLayer.CanvasLayer) return Godot.Transform2D;

   --  The layer's base offset.
   procedure Set_Offset (Self : Godot.CanvasLayer.CanvasLayer; Offset : Godot.Vector2);

   --  The layer's base offset.
   function Get_Offset (Self : Godot.CanvasLayer.CanvasLayer) return Godot.Vector2;

   --  The layer's rotation in radians.
   procedure Set_Rotation (Self : Godot.CanvasLayer.CanvasLayer; Radians : Float);

   --  The layer's rotation in radians.
   function Get_Rotation (Self : Godot.CanvasLayer.CanvasLayer) return Float;

   --  The layer's scale.
   procedure Set_Scale (Self : Godot.CanvasLayer.CanvasLayer; Scale : Godot.Vector2);

   --  The layer's scale.
   function Get_Scale (Self : Godot.CanvasLayer.CanvasLayer) return Godot.Vector2;

   --  If enabled, the CanvasLayer maintains its position in world space. If disabled, the CanvasLayer stays in a
   --  fixed position on the screen.
   --  Together with follow_viewport_scale, this can be used for a pseudo-3D effect.
   procedure Set_Follow_Viewport (Self : Godot.CanvasLayer.CanvasLayer; Enable : Boolean);

   --  If enabled, the CanvasLayer maintains its position in world space. If disabled, the CanvasLayer stays in a
   --  fixed position on the screen.
   --  Together with follow_viewport_scale, this can be used for a pseudo-3D effect.
   function Is_Following_Viewport (Self : Godot.CanvasLayer.CanvasLayer) return Boolean;

   --  Scales the layer when using follow_viewport_enabled. Layers moving into the foreground should have
   --  increasing scales, while layers moving into the background should have decreasing scales.
   procedure Set_Follow_Viewport_Scale (Self : Godot.CanvasLayer.CanvasLayer; Scale : Float);

   --  Scales the layer when using follow_viewport_enabled. Layers moving into the foreground should have
   --  increasing scales, while layers moving into the background should have decreasing scales.
   function Get_Follow_Viewport_Scale (Self : Godot.CanvasLayer.CanvasLayer) return Float;

   --  The custom Viewport node assigned to the CanvasLayer. If null, uses the default viewport instead.
   procedure Set_Custom_Viewport (Self : Godot.CanvasLayer.CanvasLayer; Viewport : Godot.Node.Node'Class);

   --  The custom Viewport node assigned to the CanvasLayer. If null, uses the default viewport instead.
   function Get_Custom_Viewport (Self : Godot.CanvasLayer.CanvasLayer) return Godot.Node.Node'Class;

   --  Returns the RID of the canvas used by this layer.
   function Get_Canvas (Self : Godot.CanvasLayer.CanvasLayer) return Godot.RID;

   --  Make Extended, an Ada type derived from CanvasLayer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CanvasLayer.CanvasLayer with private;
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
        (Extended, Name, "CanvasLayer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CanvasLayer;
