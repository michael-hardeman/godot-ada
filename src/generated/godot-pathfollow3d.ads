--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;

package Godot.PathFollow3D is

   --  Point sampler for a Path3D.
   --
   --  This node takes its parent Path3D, and returns the coordinates of a point within it, given a distance from
   --  the first vertex.
   --  It is useful for making other nodes follow a path, without coding the movement pattern. For that, the
   --  nodes must be children of this node. The descendant nodes will then move accordingly when setting the
   --  progress in this node.
   type PathFollow3D is new Godot.Node3D.Node3D with null record;

   type RotationMode is
      --  Forbids the PathFollow3D to rotate.
     (ROTATION_NONE,
      --  Allows the PathFollow3D to rotate in the Y axis only.
      ROTATION_Y,
      --  Allows the PathFollow3D to rotate in both the X, and Y axes.
      ROTATION_XY,
      --  Allows the PathFollow3D to rotate in any axis.
      ROTATION_XYZ,
      --  Uses the up vector information in a Curve3D to enforce orientation. This rotation mode requires the
      --  Path3D's Curve3D.up_vector_enabled property to be set to true.
      ROTATION_ORIENTED);
   for RotationMode use
     (ROTATION_NONE => 0,
      ROTATION_Y => 1,
      ROTATION_XY => 2,
      ROTATION_XYZ => 3,
      ROTATION_ORIENTED => 4);
   for RotationMode'Size use 64;

   --  A new PathFollow3D, like PathFollow3D.new () in GDScript.
   function Create return PathFollow3D'Class;

   --  The distance from the first vertex, measured in 3D units along the path. Changing this value sets this
   --  node's position to a point within the path.
   procedure Set_Progress (Self : Godot.PathFollow3D.PathFollow3D; Progress : Float);

   --  The distance from the first vertex, measured in 3D units along the path. Changing this value sets this
   --  node's position to a point within the path.
   function Get_Progress (Self : Godot.PathFollow3D.PathFollow3D) return Float;

   --  The node's offset along the curve.
   procedure Set_H_Offset (Self : Godot.PathFollow3D.PathFollow3D; H_Offset : Float);

   --  The node's offset along the curve.
   function Get_H_Offset (Self : Godot.PathFollow3D.PathFollow3D) return Float;

   --  The node's offset perpendicular to the curve.
   procedure Set_V_Offset (Self : Godot.PathFollow3D.PathFollow3D; V_Offset : Float);

   --  The node's offset perpendicular to the curve.
   function Get_V_Offset (Self : Godot.PathFollow3D.PathFollow3D) return Float;

   --  The distance from the first vertex, considering 0.0 as the first vertex and 1.0 as the last. This is just
   --  another way of expressing the progress within the path, as the progress supplied is multiplied internally
   --  by the path's length.
   --  It can be set or get only if the PathFollow3D is the child of a Path3D which is part of the scene tree,
   --  and that this Path3D has a Curve3D with a non-zero length. Otherwise, trying to set this field will print
   --  an error, and getting this field will return 0.0.
   procedure Set_Progress_Ratio (Self : Godot.PathFollow3D.PathFollow3D; Ratio : Float);

   --  The distance from the first vertex, considering 0.0 as the first vertex and 1.0 as the last. This is just
   --  another way of expressing the progress within the path, as the progress supplied is multiplied internally
   --  by the path's length.
   --  It can be set or get only if the PathFollow3D is the child of a Path3D which is part of the scene tree,
   --  and that this Path3D has a Curve3D with a non-zero length. Otherwise, trying to set this field will print
   --  an error, and getting this field will return 0.0.
   function Get_Progress_Ratio (Self : Godot.PathFollow3D.PathFollow3D) return Float;

   --  Allows or forbids rotation on one or more axes, depending on the RotationMode constants being used.
   procedure Set_Rotation_Mode
     (Self          : Godot.PathFollow3D.PathFollow3D;
      Rotation_Mode : Godot.PathFollow3D.RotationMode);

   --  Allows or forbids rotation on one or more axes, depending on the RotationMode constants being used.
   function Get_Rotation_Mode (Self : Godot.PathFollow3D.PathFollow3D) return Godot.PathFollow3D.RotationMode;

   --  If true, the position between two cached points is interpolated cubically, and linearly otherwise.
   --  The points along the Curve3D of the Path3D are precomputed before use, for faster calculations. The point
   --  at the requested offset is then calculated interpolating between two adjacent cached points. This may
   --  present a problem if the curve makes sharp turns, as the cached points may not follow the curve closely
   --  enough.
   --  There are two answers to this problem: either increase the number of cached points and increase memory
   --  consumption, or make a cubic interpolation between two points at the cost of (slightly) slower
   --  calculations.
   procedure Set_Cubic_Interpolation (Self : Godot.PathFollow3D.PathFollow3D; Enabled : Boolean);

   --  If true, the position between two cached points is interpolated cubically, and linearly otherwise.
   --  The points along the Curve3D of the Path3D are precomputed before use, for faster calculations. The point
   --  at the requested offset is then calculated interpolating between two adjacent cached points. This may
   --  present a problem if the curve makes sharp turns, as the cached points may not follow the curve closely
   --  enough.
   --  There are two answers to this problem: either increase the number of cached points and increase memory
   --  consumption, or make a cubic interpolation between two points at the cost of (slightly) slower
   --  calculations.
   function Get_Cubic_Interpolation (Self : Godot.PathFollow3D.PathFollow3D) return Boolean;

   --  If true, the node moves on the travel path with orienting the +Z axis as forward. See also Vector3.FORWARD
   --  and Vector3.MODEL_FRONT.
   procedure Set_Use_Model_Front (Self : Godot.PathFollow3D.PathFollow3D; Enabled : Boolean);

   --  If true, the node moves on the travel path with orienting the +Z axis as forward. See also Vector3.FORWARD
   --  and Vector3.MODEL_FRONT.
   function Is_Using_Model_Front (Self : Godot.PathFollow3D.PathFollow3D) return Boolean;

   --  If true, any offset outside the path's length will wrap around, instead of stopping at the ends. Use it
   --  for cyclic paths.
   procedure Set_Loop (Self : Godot.PathFollow3D.PathFollow3D; Loop_Value : Boolean);

   --  If true, any offset outside the path's length will wrap around, instead of stopping at the ends. Use it
   --  for cyclic paths.
   function Has_Loop (Self : Godot.PathFollow3D.PathFollow3D) return Boolean;

   --  If true, the tilt property of Curve3D takes effect.
   procedure Set_Tilt_Enabled (Self : Godot.PathFollow3D.PathFollow3D; Enabled : Boolean);

   --  If true, the tilt property of Curve3D takes effect.
   function Is_Tilt_Enabled (Self : Godot.PathFollow3D.PathFollow3D) return Boolean;

   --  Correct the Transform. Rotation_Mode implicitly specifies how posture (forward, up and sideway direction)
   --  is calculated.
   function Correct_Posture
     (Transform     : Godot.Transform3D;
      Rotation_Mode : Godot.PathFollow3D.RotationMode) return Godot.Transform3D;

   --  Make Extended, an Ada type derived from PathFollow3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PathFollow3D.PathFollow3D with private;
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
        (Extended, Name, "PathFollow3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.PathFollow3D;
