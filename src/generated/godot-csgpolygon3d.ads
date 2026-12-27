--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CSGPrimitive3D;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Material;

package Godot.CSGPolygon3D is

   --  Extrudes a 2D polygon shape to create a 3D mesh.
   --
   --  An array of 2D points is extruded to quickly and easily create a variety of 3D meshes. See also CSGMesh3D
   --  for using 3D meshes as CSG nodes.
   --  Note: CSG nodes are intended to be used for level prototyping. Creating CSG nodes has a significant CPU
   --  cost compared to creating a MeshInstance3D with a PrimitiveMesh. Moving a CSG node within another CSG node
   --  also has a significant CPU cost, so it should be avoided during gameplay.
   type CSGPolygon3D is new Godot.CSGPrimitive3D.CSGPrimitive3D with null record;

   type Mode is
      --  The polygon shape is extruded along the negative Z axis.
     (MODE_DEPTH,
      --  The polygon shape is extruded by rotating it around the Y axis.
      MODE_SPIN,
      --  The polygon shape is extruded along the Path3D specified in path_node.
      MODE_PATH);
   for Mode use
     (MODE_DEPTH => 0,
      MODE_SPIN => 1,
      MODE_PATH => 2);
   for Mode'Size use 64;

   type PathRotation is
      --  The polygon shape is not rotated.
      --  Note: Requires the path Z coordinates to continually decrease to ensure viable shapes.
     (PATH_ROTATION_POLYGON,
      --  The polygon shape is rotated along the path, but it is not rotated around the path axis.
      --  Note: Requires the path Z coordinates to continually decrease to ensure viable shapes.
      PATH_ROTATION_PATH,
      --  The polygon shape follows the path and its rotations around the path axis.
      PATH_ROTATION_PATH_FOLLOW);
   for PathRotation use
     (PATH_ROTATION_POLYGON => 0,
      PATH_ROTATION_PATH => 1,
      PATH_ROTATION_PATH_FOLLOW => 2);
   for PathRotation'Size use 64;

   type PathIntervalType is
      --  When mode is set to MODE_PATH, path_interval will determine the distance, in meters, each interval
      --  of the path will extrude.
     (PATH_INTERVAL_DISTANCE,
      --  When mode is set to MODE_PATH, path_interval will subdivide the polygons along the path.
      PATH_INTERVAL_SUBDIVIDE);
   for PathIntervalType use
     (PATH_INTERVAL_DISTANCE => 0,
      PATH_INTERVAL_SUBDIVIDE => 1);
   for PathIntervalType'Size use 64;

   --  A new CSGPolygon3D, like CSGPolygon3D.new () in GDScript.
   function Create return CSGPolygon3D'Class;

   --  The point array that defines the 2D polygon that is extruded. This can be a convex or concave polygon with
   --  3 or more points. The polygon must not have any intersecting edges. Otherwise, triangulation will fail and
   --  no mesh will be generated.
   --  Note: If only 1 or 2 points are defined in polygon, no mesh will be generated.
   procedure Set_Polygon (Self : Godot.CSGPolygon3D.CSGPolygon3D; Polygon : Godot.PackedVector2Array);

   --  The point array that defines the 2D polygon that is extruded. This can be a convex or concave polygon with
   --  3 or more points. The polygon must not have any intersecting edges. Otherwise, triangulation will fail and
   --  no mesh will be generated.
   --  Note: If only 1 or 2 points are defined in polygon, no mesh will be generated.
   function Get_Polygon (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.PackedVector2Array;

   --  The mode used to extrude the polygon.
   procedure Set_Mode (Self : Godot.CSGPolygon3D.CSGPolygon3D; Mode_Value : Godot.CSGPolygon3D.Mode);

   --  The mode used to extrude the polygon.
   function Get_Mode (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.CSGPolygon3D.Mode;

   --  When mode is MODE_DEPTH, the depth of the extrusion.
   procedure Set_Depth (Self : Godot.CSGPolygon3D.CSGPolygon3D; Depth : Float);

   --  When mode is MODE_DEPTH, the depth of the extrusion.
   function Get_Depth (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   --  When mode is MODE_SPIN, the total number of degrees the polygon is rotated when extruding.
   procedure Set_Spin_Degrees (Self : Godot.CSGPolygon3D.CSGPolygon3D; Degrees : Float);

   --  When mode is MODE_SPIN, the total number of degrees the polygon is rotated when extruding.
   function Get_Spin_Degrees (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   --  When mode is MODE_SPIN, the number of extrusions made.
   procedure Set_Spin_Sides (Self : Godot.CSGPolygon3D.CSGPolygon3D; Spin_Sides : Integer);

   --  When mode is MODE_SPIN, the number of extrusions made.
   function Get_Spin_Sides (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Integer;

   --  When mode is MODE_PATH, the location of the Path3D object used to extrude the polygon.
   procedure Set_Path_Node (Self : Godot.CSGPolygon3D.CSGPolygon3D; Path : Godot.NodePath);

   --  When mode is MODE_PATH, the location of the Path3D object used to extrude the polygon.
   function Get_Path_Node (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.NodePath;

   --  When mode is MODE_PATH, this will determine if the interval should be by distance (PATH_INTERVAL_DISTANCE)
   --  or subdivision fractions (PATH_INTERVAL_SUBDIVIDE).
   procedure Set_Path_Interval_Type
     (Self          : Godot.CSGPolygon3D.CSGPolygon3D;
      Interval_Type : Godot.CSGPolygon3D.PathIntervalType);

   --  When mode is MODE_PATH, this will determine if the interval should be by distance (PATH_INTERVAL_DISTANCE)
   --  or subdivision fractions (PATH_INTERVAL_SUBDIVIDE).
   function Get_Path_Interval_Type
     (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.CSGPolygon3D.PathIntervalType;

   --  When mode is MODE_PATH, the path interval or ratio of path points to extrusions.
   procedure Set_Path_Interval (Self : Godot.CSGPolygon3D.CSGPolygon3D; Interval : Float);

   --  When mode is MODE_PATH, the path interval or ratio of path points to extrusions.
   function Get_Path_Interval (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   --  When mode is MODE_PATH, extrusions that are less than this angle, will be merged together to reduce
   --  polygon count.
   procedure Set_Path_Simplify_Angle (Self : Godot.CSGPolygon3D.CSGPolygon3D; Degrees : Float);

   --  When mode is MODE_PATH, extrusions that are less than this angle, will be merged together to reduce
   --  polygon count.
   function Get_Path_Simplify_Angle (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   --  When mode is MODE_PATH, the path rotation method used to rotate the polygon as it is extruded.
   procedure Set_Path_Rotation
     (Self          : Godot.CSGPolygon3D.CSGPolygon3D;
      Path_Rotation : Godot.CSGPolygon3D.PathRotation);

   --  When mode is MODE_PATH, the path rotation method used to rotate the polygon as it is extruded.
   function Get_Path_Rotation (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.CSGPolygon3D.PathRotation;

   --  When mode is MODE_PATH, if true the polygon will be rotated according to the proper tangent of the path at
   --  the sampled points. If false an approximation is used, which decreases in accuracy as the number of
   --  subdivisions decreases.
   procedure Set_Path_Rotation_Accurate (Self : Godot.CSGPolygon3D.CSGPolygon3D; Enable : Boolean);

   --  When mode is MODE_PATH, if true the polygon will be rotated according to the proper tangent of the path at
   --  the sampled points. If false an approximation is used, which decreases in accuracy as the number of
   --  subdivisions decreases.
   function Get_Path_Rotation_Accurate (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   --  When mode is MODE_PATH, if true the Transform3D of the CSGPolygon3D is used as the starting point for the
   --  extrusions, not the Transform3D of the path_node.
   procedure Set_Path_Local (Self : Godot.CSGPolygon3D.CSGPolygon3D; Enable : Boolean);

   --  When mode is MODE_PATH, if true the Transform3D of the CSGPolygon3D is used as the starting point for the
   --  extrusions, not the Transform3D of the path_node.
   function Is_Path_Local (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   --  When mode is MODE_PATH, by default, the top half of the material is stretched along the entire length of
   --  the extruded shape. If false the top half of the material is repeated every step of the extrusion.
   procedure Set_Path_Continuous_U (Self : Godot.CSGPolygon3D.CSGPolygon3D; Enable : Boolean);

   --  When mode is MODE_PATH, by default, the top half of the material is stretched along the entire length of
   --  the extruded shape. If false the top half of the material is repeated every step of the extrusion.
   function Is_Path_Continuous_U (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   --  When mode is MODE_PATH, this is the distance along the path, in meters, the texture coordinates will tile.
   --  When set to 0, texture coordinates will match geometry exactly with no tiling.
   procedure Set_Path_U_Distance (Self : Godot.CSGPolygon3D.CSGPolygon3D; Distance : Float);

   --  When mode is MODE_PATH, this is the distance along the path, in meters, the texture coordinates will tile.
   --  When set to 0, texture coordinates will match geometry exactly with no tiling.
   function Get_Path_U_Distance (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   --  When mode is MODE_PATH, if true the ends of the path are joined, by adding an extrusion between the last
   --  and first points of the path.
   procedure Set_Path_Joined (Self : Godot.CSGPolygon3D.CSGPolygon3D; Enable : Boolean);

   --  When mode is MODE_PATH, if true the ends of the path are joined, by adding an extrusion between the last
   --  and first points of the path.
   function Is_Path_Joined (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   --  Material to use for the resulting mesh. The UV maps the top half of the material to the extruded shape (U
   --  along the length of the extrusions and V around the outline of the polygon), the bottom-left quarter to
   --  the front end face, and the bottom-right quarter to the back end face.
   procedure Set_Material (Self : Godot.CSGPolygon3D.CSGPolygon3D; Material_Value : Godot.Material.Material'Class);

   --  Material to use for the resulting mesh. The UV maps the top half of the material to the extruded shape (U
   --  along the length of the extrusions and V around the outline of the polygon), the bottom-left quarter to
   --  the front end face, and the bottom-right quarter to the back end face.
   function Get_Material (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.Material.Material'Class;

   --  If true, applies smooth shading to the extrusions.
   procedure Set_Smooth_Faces (Self : Godot.CSGPolygon3D.CSGPolygon3D; Smooth_Faces : Boolean);

   --  If true, applies smooth shading to the extrusions.
   function Get_Smooth_Faces (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   --  Make Extended, an Ada type derived from CSGPolygon3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CSGPolygon3D.CSGPolygon3D with private;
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
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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
        (Extended, Name, "CSGPolygon3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CSGPolygon3D;
