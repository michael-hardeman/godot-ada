--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.CanvasItem;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;

package Godot.Node2D is

   --  A 2D game object, inherited by all 2D-related nodes. Has a position, rotation, scale, and skew.
   --
   --  A 2D game object, with a transform (position, rotation, and scale). All 2D nodes, including physics
   --  objects and sprites, inherit from Node2D. Use Node2D as a parent node to move, scale and rotate children
   --  in a 2D project. Also gives control of the node's render order.
   --  Note: Since both Node2D and Control inherit from CanvasItem, they share several concepts from the class
   --  such as the CanvasItem.z_index and CanvasItem.visible properties.
   type Node2D is new Godot.CanvasItem.CanvasItem with null record;

   --  A new Node2D, like Node2D.new () in GDScript.
   function Create return Node2D'Class;

   --  Position, relative to the node's parent. See also global_position.
   procedure Set_Position (Self : Godot.Node2D.Node2D; Position : Godot.Vector2);

   --  Rotation in radians, relative to the node's parent. See also global_rotation.
   --  Note: This property is edited in the inspector in degrees. If you want to use degrees in a script, use
   --  rotation_degrees.
   procedure Set_Rotation (Self : Godot.Node2D.Node2D; Radians : Float);

   --  Helper property to access rotation in degrees instead of radians. See also global_rotation_degrees.
   procedure Set_Rotation_Degrees (Self : Godot.Node2D.Node2D; Degrees : Float);

   --  If set to a non-zero value, slants the node in one direction or another. This can be used for pseudo-3D
   --  effects. See also global_skew.
   --  Note: Skew is performed on the X axis only, and between rotation and scaling.
   --  Note: This property is edited in the inspector in degrees. If you want to use degrees in a script, use
   --  skew = deg_to_rad(value_in_degrees).
   procedure Set_Skew (Self : Godot.Node2D.Node2D; Radians : Float);

   --  The node's scale, relative to the node's parent. Unscaled value: (1, 1). See also global_scale.
   --  Note: Negative X scales in 2D are not decomposable from the transformation matrix. Due to the way scale is
   --  represented with transformation matrices in Godot, negative scales on the X axis will be changed to
   --  negative scales on the Y axis and a rotation of 180 degrees when decomposed.
   procedure Set_Scale (Self : Godot.Node2D.Node2D; Scale : Godot.Vector2);

   --  Position, relative to the node's parent. See also global_position.
   function Get_Position (Self : Godot.Node2D.Node2D) return Godot.Vector2;

   --  Rotation in radians, relative to the node's parent. See also global_rotation.
   --  Note: This property is edited in the inspector in degrees. If you want to use degrees in a script, use
   --  rotation_degrees.
   function Get_Rotation (Self : Godot.Node2D.Node2D) return Float;

   --  Helper property to access rotation in degrees instead of radians. See also global_rotation_degrees.
   function Get_Rotation_Degrees (Self : Godot.Node2D.Node2D) return Float;

   --  If set to a non-zero value, slants the node in one direction or another. This can be used for pseudo-3D
   --  effects. See also global_skew.
   --  Note: Skew is performed on the X axis only, and between rotation and scaling.
   --  Note: This property is edited in the inspector in degrees. If you want to use degrees in a script, use
   --  skew = deg_to_rad(value_in_degrees).
   function Get_Skew (Self : Godot.Node2D.Node2D) return Float;

   --  The node's scale, relative to the node's parent. Unscaled value: (1, 1). See also global_scale.
   --  Note: Negative X scales in 2D are not decomposable from the transformation matrix. Due to the way scale is
   --  represented with transformation matrices in Godot, negative scales on the X axis will be changed to
   --  negative scales on the Y axis and a rotation of 180 degrees when decomposed.
   function Get_Scale (Self : Godot.Node2D.Node2D) return Godot.Vector2;

   --  Applies a rotation to the node, in radians, starting from its current rotation. This is equivalent to
   --  rotation += radians.
   procedure Rotate (Self : Godot.Node2D.Node2D; Radians : Float);

   --  Applies a local translation on the node's X axis with the amount specified in Delta_Value. If Scaled is
   --  false, normalizes the movement to occur independently of the node's scale.
   procedure Move_Local_X
     (Self        : Godot.Node2D.Node2D;
      Delta_Value : Float;
      Scaled      : Boolean := False);

   --  Applies a local translation on the node's Y axis with the amount specified in Delta_Value. If Scaled is
   --  false, normalizes the movement to occur independently of the node's scale.
   procedure Move_Local_Y
     (Self        : Godot.Node2D.Node2D;
      Delta_Value : Float;
      Scaled      : Boolean := False);

   --  Translates the node by the given Offset in local coordinates. This is equivalent to position += offset.
   procedure Translate (Self : Godot.Node2D.Node2D; Offset : Godot.Vector2);

   --  Adds the Offset vector to the node's global position.
   procedure Global_Translate (Self : Godot.Node2D.Node2D; Offset : Godot.Vector2);

   --  Multiplies the current scale by the Ratio vector.
   procedure Apply_Scale (Self : Godot.Node2D.Node2D; Ratio : Godot.Vector2);

   --  Global position. See also position.
   procedure Set_Global_Position (Self : Godot.Node2D.Node2D; Position : Godot.Vector2);

   --  Global position. See also position.
   function Get_Global_Position (Self : Godot.Node2D.Node2D) return Godot.Vector2;

   --  Global rotation in radians. See also rotation.
   procedure Set_Global_Rotation (Self : Godot.Node2D.Node2D; Radians : Float);

   --  Helper property to access global_rotation in degrees instead of radians. See also rotation_degrees.
   procedure Set_Global_Rotation_Degrees (Self : Godot.Node2D.Node2D; Degrees : Float);

   --  Global rotation in radians. See also rotation.
   function Get_Global_Rotation (Self : Godot.Node2D.Node2D) return Float;

   --  Helper property to access global_rotation in degrees instead of radians. See also rotation_degrees.
   function Get_Global_Rotation_Degrees (Self : Godot.Node2D.Node2D) return Float;

   --  Global skew in radians. See also skew.
   procedure Set_Global_Skew (Self : Godot.Node2D.Node2D; Radians : Float);

   --  Global skew in radians. See also skew.
   function Get_Global_Skew (Self : Godot.Node2D.Node2D) return Float;

   --  Global scale. See also scale.
   procedure Set_Global_Scale (Self : Godot.Node2D.Node2D; Scale : Godot.Vector2);

   --  Global scale. See also scale.
   function Get_Global_Scale (Self : Godot.Node2D.Node2D) return Godot.Vector2;

   --  The node's Transform2D, relative to the node's parent. See also global_transform.
   procedure Set_Transform (Self : Godot.Node2D.Node2D; Xform : Godot.Transform2D);

   --  Global Transform2D. See also transform.
   procedure Set_Global_Transform (Self : Godot.Node2D.Node2D; Xform : Godot.Transform2D);

   --  Rotates the node so that its local +X axis points towards the Point, which is expected to use global
   --  coordinates. This method is a combination of both Rotate and Get_Angle_To.
   --  Point should not be the same as the node's position, otherwise the node always looks to the right.
   procedure Look_At (Self : Godot.Node2D.Node2D; Point : Godot.Vector2);

   --  Returns the angle between the node and the Point in radians. See also Look_At.
   --  Illustration of the returned angle.
   --  (https://raw.githubusercontent.com/godotengine/godot-docs/master/img/node2d_get_angle_to.png)
   function Get_Angle_To (Self : Godot.Node2D.Node2D; Point : Godot.Vector2) return Float;

   --  Transforms the provided global position into a position in local coordinate space. The output will be
   --  local relative to the Node2D it is called on. e.g. It is appropriate for determining the positions of
   --  child nodes, but it is not appropriate for determining its own position relative to its parent.
   function To_Local (Self : Godot.Node2D.Node2D; Global_Point : Godot.Vector2) return Godot.Vector2;

   --  Transforms the provided local position into a position in global coordinate space. The input is expected
   --  to be local relative to the Node2D it is called on. e.g. Applying this method to the positions of child
   --  nodes will correctly transform their positions into the global coordinate space, but applying it to a
   --  node's own position will give an incorrect result, as it will incorporate the node's own transformation
   --  into its global position.
   function To_Global (Self : Godot.Node2D.Node2D; Local_Point : Godot.Vector2) return Godot.Vector2;

   --  Returns the Transform2D relative to this node's parent.
   function Get_Relative_Transform_To_Parent
     (Self   : Godot.Node2D.Node2D;
      Parent : Godot.Node.Node'Class) return Godot.Transform2D;

   --  Make Extended, an Ada type derived from Node2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Node2D.Node2D with private;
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
        (Extended, Name, "Node2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Node2D;
