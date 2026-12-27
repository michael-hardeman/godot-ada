--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node2D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.Polygon2D is

   --  A 2D polygon.
   --
   --  A Polygon2D is defined by a set of points. Each point is connected to the next, with the final point being
   --  connected to the first, resulting in a closed polygon. Polygon2Ds can be filled with color (solid or
   --  gradient) or filled with a given texture.
   type Polygon2D is new Godot.Node2D.Node2D with null record;

   --  A new Polygon2D, like Polygon2D.new () in GDScript.
   function Create return Polygon2D'Class;

   --  The polygon's list of vertices. The final point will be connected to the first.
   procedure Set_Polygon (Self : Godot.Polygon2D.Polygon2D; Polygon : Godot.PackedVector2Array);

   --  The polygon's list of vertices. The final point will be connected to the first.
   function Get_Polygon (Self : Godot.Polygon2D.Polygon2D) return Godot.PackedVector2Array;

   --  Texture coordinates for each vertex of the polygon. There should be one UV value per polygon vertex. If
   --  there are fewer, undefined vertices will use Vector2(0, 0).
   procedure Set_Uv (Self : Godot.Polygon2D.Polygon2D; Uv : Godot.PackedVector2Array);

   --  Texture coordinates for each vertex of the polygon. There should be one UV value per polygon vertex. If
   --  there are fewer, undefined vertices will use Vector2(0, 0).
   function Get_Uv (Self : Godot.Polygon2D.Polygon2D) return Godot.PackedVector2Array;

   --  The polygon's fill color. If texture is set, it will be multiplied by this color. It will also be the
   --  default color for vertices not set in vertex_colors.
   procedure Set_Color (Self : Godot.Polygon2D.Polygon2D; Color_Value : Godot.Color);

   --  The polygon's fill color. If texture is set, it will be multiplied by this color. It will also be the
   --  default color for vertices not set in vertex_colors.
   function Get_Color (Self : Godot.Polygon2D.Polygon2D) return Godot.Color;

   --  The list of polygons, in case more than one is being represented. Every individual polygon is stored as a
   --  PackedInt32Array where each int is an index to a point in polygon. If empty, this property will be
   --  ignored, and the resulting single polygon will be composed of all points in polygon, using the order they
   --  are stored in.
   procedure Set_Polygons (Self : Godot.Polygon2D.Polygon2D; Polygons : Godot.GArray);

   --  The list of polygons, in case more than one is being represented. Every individual polygon is stored as a
   --  PackedInt32Array where each int is an index to a point in polygon. If empty, this property will be
   --  ignored, and the resulting single polygon will be composed of all points in polygon, using the order they
   --  are stored in.
   function Get_Polygons (Self : Godot.Polygon2D.Polygon2D) return Godot.GArray;

   --  Color for each vertex. Colors are interpolated between vertices, resulting in smooth gradients. There
   --  should be one per polygon vertex. If there are fewer, undefined vertices will use color.
   procedure Set_Vertex_Colors (Self : Godot.Polygon2D.Polygon2D; Vertex_Colors : Godot.PackedColorArray);

   --  Color for each vertex. Colors are interpolated between vertices, resulting in smooth gradients. There
   --  should be one per polygon vertex. If there are fewer, undefined vertices will use color.
   function Get_Vertex_Colors (Self : Godot.Polygon2D.Polygon2D) return Godot.PackedColorArray;

   --  The polygon's fill texture. Use uv to set texture coordinates.
   procedure Set_Texture (Self : Godot.Polygon2D.Polygon2D; Texture : Godot.Texture2D.Texture2D'Class);

   --  The polygon's fill texture. Use uv to set texture coordinates.
   function Get_Texture (Self : Godot.Polygon2D.Polygon2D) return Godot.Texture2D.Texture2D'Class;

   --  Amount to offset the polygon's texture. If set to Vector2(0, 0), the texture's origin (its top-left
   --  corner) will be placed at the polygon's position.
   procedure Set_Texture_Offset (Self : Godot.Polygon2D.Polygon2D; Texture_Offset : Godot.Vector2);

   --  Amount to offset the polygon's texture. If set to Vector2(0, 0), the texture's origin (its top-left
   --  corner) will be placed at the polygon's position.
   function Get_Texture_Offset (Self : Godot.Polygon2D.Polygon2D) return Godot.Vector2;

   --  The texture's rotation in radians.
   procedure Set_Texture_Rotation (Self : Godot.Polygon2D.Polygon2D; Texture_Rotation : Float);

   --  The texture's rotation in radians.
   function Get_Texture_Rotation (Self : Godot.Polygon2D.Polygon2D) return Float;

   --  Amount to multiply the uv coordinates when using texture. Larger values make the texture smaller, and vice
   --  versa.
   procedure Set_Texture_Scale (Self : Godot.Polygon2D.Polygon2D; Texture_Scale : Godot.Vector2);

   --  Amount to multiply the uv coordinates when using texture. Larger values make the texture smaller, and vice
   --  versa.
   function Get_Texture_Scale (Self : Godot.Polygon2D.Polygon2D) return Godot.Vector2;

   --  If true, the polygon will be inverted, containing the area outside the defined points and extending to the
   --  invert_border.
   procedure Set_Invert_Enabled (Self : Godot.Polygon2D.Polygon2D; Invert : Boolean);

   --  If true, the polygon will be inverted, containing the area outside the defined points and extending to the
   --  invert_border.
   function Get_Invert_Enabled (Self : Godot.Polygon2D.Polygon2D) return Boolean;

   --  If true, polygon edges will be anti-aliased.
   procedure Set_Antialiased (Self : Godot.Polygon2D.Polygon2D; Antialiased : Boolean);

   --  If true, polygon edges will be anti-aliased.
   function Get_Antialiased (Self : Godot.Polygon2D.Polygon2D) return Boolean;

   --  Added padding applied to the bounding box when invert_enabled is set to true. Setting this value too small
   --  may result in a "Bad Polygon" error.
   procedure Set_Invert_Border (Self : Godot.Polygon2D.Polygon2D; Invert_Border : Float);

   --  Added padding applied to the bounding box when invert_enabled is set to true. Setting this value too small
   --  may result in a "Bad Polygon" error.
   function Get_Invert_Border (Self : Godot.Polygon2D.Polygon2D) return Float;

   --  The offset applied to each vertex.
   procedure Set_Offset (Self : Godot.Polygon2D.Polygon2D; Offset : Godot.Vector2);

   --  The offset applied to each vertex.
   function Get_Offset (Self : Godot.Polygon2D.Polygon2D) return Godot.Vector2;

   --  Adds a bone with the specified Path and Weights.
   procedure Add_Bone
     (Self    : Godot.Polygon2D.Polygon2D;
      Path    : Godot.NodePath;
      Weights : Godot.PackedFloat32Array);

   --  Returns the number of bones in this Polygon2D.
   function Get_Bone_Count (Self : Godot.Polygon2D.Polygon2D) return Integer;

   --  Returns the path to the node associated with the specified bone.
   function Get_Bone_Path (Self : Godot.Polygon2D.Polygon2D; Index : Integer) return Godot.NodePath;

   --  Returns the weight values of the specified bone.
   function Get_Bone_Weights (Self : Godot.Polygon2D.Polygon2D; Index : Integer) return Godot.PackedFloat32Array;

   --  Removes the specified bone from this Polygon2D.
   procedure Erase_Bone (Self : Godot.Polygon2D.Polygon2D; Index : Integer);

   --  Removes all bones from this Polygon2D.
   procedure Clear_Bones (Self : Godot.Polygon2D.Polygon2D);

   --  Sets the path to the node associated with the specified bone.
   procedure Set_Bone_Path
     (Self  : Godot.Polygon2D.Polygon2D;
      Index : Integer;
      Path  : Godot.NodePath);

   --  Sets the weight values for the specified bone.
   procedure Set_Bone_Weights
     (Self    : Godot.Polygon2D.Polygon2D;
      Index   : Integer;
      Weights : Godot.PackedFloat32Array);

   --  Path to a Skeleton2D node used for skeleton-based deformations of this polygon. If empty or invalid,
   --  skeletal deformations will not be used.
   procedure Set_Skeleton (Self : Godot.Polygon2D.Polygon2D; Skeleton : Godot.NodePath);

   --  Path to a Skeleton2D node used for skeleton-based deformations of this polygon. If empty or invalid,
   --  skeletal deformations will not be used.
   function Get_Skeleton (Self : Godot.Polygon2D.Polygon2D) return Godot.NodePath;

   --  Number of internal vertices, used for UV mapping.
   procedure Set_Internal_Vertex_Count (Self : Godot.Polygon2D.Polygon2D; Internal_Vertex_Count : Integer);

   --  Number of internal vertices, used for UV mapping.
   function Get_Internal_Vertex_Count (Self : Godot.Polygon2D.Polygon2D) return Integer;

   --  Make Extended, an Ada type derived from Polygon2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Polygon2D.Polygon2D with private;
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
        (Extended, Name, "Polygon2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Polygon2D;
