--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node2D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Curve;
limited with Godot.Gradient;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.Line2D is

   --  A 2D polyline that can optionally be textured.
   --
   --  This node draws a 2D polyline, i.e. a shape consisting of several points connected by segments. Line2D is
   --  not a mathematical polyline, i.e. the segments are not infinitely thin. It is intended for rendering and
   --  it can be colored and optionally textured.
   --  Warning: Certain configurations may be impossible to draw nicely, such as very sharp angles. In these
   --  situations, the node uses fallback drawing logic to look decent.
   --  Note: Line2D is drawn using a 2D mesh.
   type Line2D is new Godot.Node2D.Node2D with null record;

   type LineJointMode is
      --  Makes the polyline's joints pointy, connecting the sides of the two segments by extending them until
      --  they intersect. If the rotation of a joint is too big (based on sharp_limit), the joint falls back
      --  to LINE_JOINT_BEVEL to prevent very long miters.
     (LINE_JOINT_SHARP,
      --  Makes the polyline's joints bevelled/chamfered, connecting the sides of the two segments with a
      --  simple line.
      LINE_JOINT_BEVEL,
      --  Makes the polyline's joints rounded, connecting the sides of the two segments with an arc. The
      --  detail of this arc depends on round_precision.
      LINE_JOINT_ROUND);
   for LineJointMode use
     (LINE_JOINT_SHARP => 0,
      LINE_JOINT_BEVEL => 1,
      LINE_JOINT_ROUND => 2);
   for LineJointMode'Size use 64;

   type LineCapMode is
      --  Draws no line cap.
     (LINE_CAP_NONE,
      --  Draws the line cap as a box, slightly extending the first/last segment.
      LINE_CAP_BOX,
      --  Draws the line cap as a semicircle attached to the first/last segment.
      LINE_CAP_ROUND);
   for LineCapMode use
     (LINE_CAP_NONE => 0,
      LINE_CAP_BOX => 1,
      LINE_CAP_ROUND => 2);
   for LineCapMode'Size use 64;

   type LineTextureMode is
      --  Takes the left pixels of the texture and renders them over the whole polyline.
     (LINE_TEXTURE_NONE,
      --  Tiles the texture over the polyline. CanvasItem.texture_repeat of the Line2D node must be
      --  CanvasItem.TEXTURE_REPEAT_ENABLED or CanvasItem.TEXTURE_REPEAT_MIRROR for it to work properly.
      LINE_TEXTURE_TILE,
      --  Stretches the texture across the polyline. CanvasItem.texture_repeat of the Line2D node must be
      --  CanvasItem.TEXTURE_REPEAT_DISABLED for best results.
      LINE_TEXTURE_STRETCH);
   for LineTextureMode use
     (LINE_TEXTURE_NONE => 0,
      LINE_TEXTURE_TILE => 1,
      LINE_TEXTURE_STRETCH => 2);
   for LineTextureMode'Size use 64;

   --  A new Line2D, like Line2D.new () in GDScript.
   function Create return Line2D'Class;

   --  The points of the polyline, interpreted in local 2D coordinates. Segments are drawn between the adjacent
   --  points in this array.
   procedure Set_Points (Self : Godot.Line2D.Line2D; Points : Godot.PackedVector2Array);

   --  The points of the polyline, interpreted in local 2D coordinates. Segments are drawn between the adjacent
   --  points in this array.
   function Get_Points (Self : Godot.Line2D.Line2D) return Godot.PackedVector2Array;

   --  Overwrites the position of the point at the given Index with the supplied Position.
   procedure Set_Point_Position
     (Self     : Godot.Line2D.Line2D;
      Index    : Integer;
      Position : Godot.Vector2);

   --  Returns the position of the point at index Index.
   function Get_Point_Position (Self : Godot.Line2D.Line2D; Index : Integer) return Godot.Vector2;

   --  Returns the number of points in the polyline.
   function Get_Point_Count (Self : Godot.Line2D.Line2D) return Integer;

   --  Adds a point with the specified Position relative to the polyline's own position. If no Index is provided,
   --  the new point will be added to the end of the points array.
   --  If Index is given, the new point is inserted before the existing point identified by index Index. The
   --  indices of the points after the new point get increased by 1. The provided Index must not exceed the
   --  number of existing points in the polyline. See Get_Point_Count.
   procedure Add_Point
     (Self     : Godot.Line2D.Line2D;
      Position : Godot.Vector2;
      Index    : Integer := -1);

   --  Removes the point at index Index from the polyline.
   procedure Remove_Point (Self : Godot.Line2D.Line2D; Index : Integer);

   --  Removes all points from the polyline, making it empty.
   procedure Clear_Points (Self : Godot.Line2D.Line2D);

   --  If true and the polyline has more than 2 points, the last point and the first one will be connected by a
   --  segment.
   --  Note: The shape of the closing segment is not guaranteed to be seamless if a width_curve is provided.
   --  Note: The joint between the closing segment and the first segment is drawn first and it samples the
   --  gradient and the width_curve at the beginning. This is an implementation detail that might change in a
   --  future version.
   procedure Set_Closed (Self : Godot.Line2D.Line2D; Closed : Boolean);

   --  If true and the polyline has more than 2 points, the last point and the first one will be connected by a
   --  segment.
   --  Note: The shape of the closing segment is not guaranteed to be seamless if a width_curve is provided.
   --  Note: The joint between the closing segment and the first segment is drawn first and it samples the
   --  gradient and the width_curve at the beginning. This is an implementation detail that might change in a
   --  future version.
   function Is_Closed (Self : Godot.Line2D.Line2D) return Boolean;

   --  The polyline's width.
   procedure Set_Width (Self : Godot.Line2D.Line2D; Width : Float);

   --  The polyline's width.
   function Get_Width (Self : Godot.Line2D.Line2D) return Float;

   --  The polyline's width curve. The width of the polyline over its length will be equivalent to the value of
   --  the width curve over its domain. The width curve should be a unit Curve.
   procedure Set_Curve (Self : Godot.Line2D.Line2D; Curve_Value : Godot.Curve.Curve'Class);

   --  The polyline's width curve. The width of the polyline over its length will be equivalent to the value of
   --  the width curve over its domain. The width curve should be a unit Curve.
   function Get_Curve (Self : Godot.Line2D.Line2D) return Godot.Curve.Curve'Class;

   --  The color of the polyline. Will not be used if a gradient is set.
   procedure Set_Default_Color (Self : Godot.Line2D.Line2D; Color_Value : Godot.Color);

   --  The color of the polyline. Will not be used if a gradient is set.
   function Get_Default_Color (Self : Godot.Line2D.Line2D) return Godot.Color;

   --  The gradient is drawn through the whole line from start to finish. The default_color will not be used if
   --  this property is set.
   procedure Set_Gradient (Self : Godot.Line2D.Line2D; Color : Godot.Gradient.Gradient'Class);

   --  The gradient is drawn through the whole line from start to finish. The default_color will not be used if
   --  this property is set.
   function Get_Gradient (Self : Godot.Line2D.Line2D) return Godot.Gradient.Gradient'Class;

   --  The texture used for the polyline. Uses texture_mode for drawing style.
   procedure Set_Texture (Self : Godot.Line2D.Line2D; Texture : Godot.Texture2D.Texture2D'Class);

   --  The texture used for the polyline. Uses texture_mode for drawing style.
   function Get_Texture (Self : Godot.Line2D.Line2D) return Godot.Texture2D.Texture2D'Class;

   --  The style to render the texture of the polyline.
   procedure Set_Texture_Mode (Self : Godot.Line2D.Line2D; Mode : Godot.Line2D.LineTextureMode);

   --  The style to render the texture of the polyline.
   function Get_Texture_Mode (Self : Godot.Line2D.Line2D) return Godot.Line2D.LineTextureMode;

   --  The style of the connections between segments of the polyline.
   procedure Set_Joint_Mode (Self : Godot.Line2D.Line2D; Mode : Godot.Line2D.LineJointMode);

   --  The style of the connections between segments of the polyline.
   function Get_Joint_Mode (Self : Godot.Line2D.Line2D) return Godot.Line2D.LineJointMode;

   --  The style of the beginning of the polyline, if closed is false.
   procedure Set_Begin_Cap_Mode (Self : Godot.Line2D.Line2D; Mode : Godot.Line2D.LineCapMode);

   --  The style of the beginning of the polyline, if closed is false.
   function Get_Begin_Cap_Mode (Self : Godot.Line2D.Line2D) return Godot.Line2D.LineCapMode;

   --  The style of the end of the polyline, if closed is false.
   procedure Set_End_Cap_Mode (Self : Godot.Line2D.Line2D; Mode : Godot.Line2D.LineCapMode);

   --  The style of the end of the polyline, if closed is false.
   function Get_End_Cap_Mode (Self : Godot.Line2D.Line2D) return Godot.Line2D.LineCapMode;

   --  Determines the miter limit of the polyline. Normally, when joint_mode is set to LINE_JOINT_SHARP, sharp
   --  angles fall back to using the logic of LINE_JOINT_BEVEL joints to prevent very long miters. Higher values
   --  of this property mean that the fallback to a bevel joint will happen at sharper angles.
   procedure Set_Sharp_Limit (Self : Godot.Line2D.Line2D; Limit : Float);

   --  Determines the miter limit of the polyline. Normally, when joint_mode is set to LINE_JOINT_SHARP, sharp
   --  angles fall back to using the logic of LINE_JOINT_BEVEL joints to prevent very long miters. Higher values
   --  of this property mean that the fallback to a bevel joint will happen at sharper angles.
   function Get_Sharp_Limit (Self : Godot.Line2D.Line2D) return Float;

   --  The smoothness used for rounded joints and caps. Higher values result in smoother corners, but are more
   --  demanding to render and update.
   procedure Set_Round_Precision (Self : Godot.Line2D.Line2D; Precision : Integer);

   --  The smoothness used for rounded joints and caps. Higher values result in smoother corners, but are more
   --  demanding to render and update.
   function Get_Round_Precision (Self : Godot.Line2D.Line2D) return Integer;

   --  If true, the polyline's border will be anti-aliased.
   --  Note: Line2D is not accelerated by batching when being anti-aliased.
   procedure Set_Antialiased (Self : Godot.Line2D.Line2D; Antialiased : Boolean);

   --  If true, the polyline's border will be anti-aliased.
   --  Note: Line2D is not accelerated by batching when being anti-aliased.
   function Get_Antialiased (Self : Godot.Line2D.Line2D) return Boolean;

   --  Make Extended, an Ada type derived from Line2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Line2D.Line2D with private;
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
        (Extended, Name, "Line2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Line2D;
