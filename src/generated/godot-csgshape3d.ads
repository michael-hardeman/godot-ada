--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.GeometryInstance3D;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.ArrayMesh;
limited with Godot.ConcavePolygonShape3D;
limited with Godot.InputEvent;

package Godot.CSGShape3D is

   --  The CSG base class.
   --
   --  This is the CSG base class that provides CSG operation support to the various CSG nodes in Godot.
   --  Performance: CSG nodes are only intended for prototyping as they have a significant CPU performance cost.
   --  Consider baking final CSG operation results into static geometry that replaces the CSG nodes.
   --  Individual CSG root node results can be baked to nodes with static resources with the editor menu that
   --  appears when a CSG root node is selected.
   --  Individual CSG root nodes can also be baked to static resources with scripts by calling Bake_Static_Mesh
   --  for the visual mesh or Bake_Collision_Shape for the physics collision.
   --  Entire scenes of CSG nodes can be baked to static geometry and exported with the editor glTF scene
   --  exporter: Scene > Export As... > glTF 2.0 Scene...
   type CSGShape3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   type Operation is
      --  Geometry of both primitives is merged, intersecting geometry is removed.
     (OPERATION_UNION,
      --  Only intersecting geometry remains, the rest is removed.
      OPERATION_INTERSECTION,
      --  The second shape is subtracted from the first, leaving a dent with its shape.
      OPERATION_SUBTRACTION);
   for Operation use
     (OPERATION_UNION => 0,
      OPERATION_INTERSECTION => 1,
      OPERATION_SUBTRACTION => 2);
   for Operation'Size use 64;

   --  Returns true if this is a root shape and is thus the object that is rendered.
   function Is_Root_Shape (Self : Godot.CSGShape3D.CSGShape3D) return Boolean;

   --  The operation that is performed on this shape. This is ignored for the first CSG child node as the
   --  operation is between this node and the previous child of this nodes parent.
   procedure Set_Operation (Self : Godot.CSGShape3D.CSGShape3D; Operation_Value : Godot.CSGShape3D.Operation);

   --  The operation that is performed on this shape. This is ignored for the first CSG child node as the
   --  operation is between this node and the previous child of this nodes parent.
   function Get_Operation (Self : Godot.CSGShape3D.CSGShape3D) return Godot.CSGShape3D.Operation;

   --  This property does nothing.
   procedure Set_Snap (Self : Godot.CSGShape3D.CSGShape3D; Snap : Float);

   --  This property does nothing.
   function Get_Snap (Self : Godot.CSGShape3D.CSGShape3D) return Float;

   --  Adds a collision shape to the physics engine for our CSG shape. This will always act like a static body.
   --  Note that the collision shape is still active even if the CSG shape itself is hidden. See also
   --  collision_mask and collision_priority.
   procedure Set_Use_Collision (Self : Godot.CSGShape3D.CSGShape3D; Operation : Boolean);

   --  Adds a collision shape to the physics engine for our CSG shape. This will always act like a static body.
   --  Note that the collision shape is still active even if the CSG shape itself is hidden. See also
   --  collision_mask and collision_priority.
   function Is_Using_Collision (Self : Godot.CSGShape3D.CSGShape3D) return Boolean;

   --  The physics layers this area is in.
   --  Collidable objects can exist in any of 32 different layers. These layers work like a tagging system, and
   --  are not visual. A collidable can use these layers to select with which objects it can collide, using the
   --  collision_mask property.
   --  A contact is detected if object A is in any of the layers that object B scans, or object B is in any layer
   --  scanned by object A. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   procedure Set_Collision_Layer (Self : Godot.CSGShape3D.CSGShape3D; Layer : Interfaces.Unsigned_32);

   --  The physics layers this area is in.
   --  Collidable objects can exist in any of 32 different layers. These layers work like a tagging system, and
   --  are not visual. A collidable can use these layers to select with which objects it can collide, using the
   --  collision_mask property.
   --  A contact is detected if object A is in any of the layers that object B scans, or object B is in any layer
   --  scanned by object A. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   function Get_Collision_Layer (Self : Godot.CSGShape3D.CSGShape3D) return Interfaces.Unsigned_32;

   --  The physics layers this CSG shape scans for collisions. Only effective if use_collision is true. See
   --  Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   procedure Set_Collision_Mask (Self : Godot.CSGShape3D.CSGShape3D; Mask : Interfaces.Unsigned_32);

   --  The physics layers this CSG shape scans for collisions. Only effective if use_collision is true. See
   --  Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   function Get_Collision_Mask (Self : Godot.CSGShape3D.CSGShape3D) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the collision_mask, given a Layer_Number
   --  between 1 and 32.
   procedure Set_Collision_Mask_Value
     (Self         : Godot.CSGShape3D.CSGShape3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the collision_mask is enabled, given a Layer_Number between
   --  1 and 32.
   function Get_Collision_Mask_Value (Self : Godot.CSGShape3D.CSGShape3D; Layer_Number : Integer) return Boolean;

   --  Based on Value, enables or disables the specified layer in the collision_layer, given a Layer_Number
   --  between 1 and 32.
   procedure Set_Collision_Layer_Value
     (Self         : Godot.CSGShape3D.CSGShape3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the collision_layer is enabled, given a Layer_Number between
   --  1 and 32.
   function Get_Collision_Layer_Value (Self : Godot.CSGShape3D.CSGShape3D; Layer_Number : Integer) return Boolean;

   --  The priority used to solve colliding when occurring penetration. Only effective if use_collision is true.
   --  The higher the priority is, the lower the penetration into the object will be. This can for example be
   --  used to prevent the player from breaking through the boundaries of a level.
   procedure Set_Collision_Priority (Self : Godot.CSGShape3D.CSGShape3D; Priority : Float);

   --  The priority used to solve colliding when occurring penetration. Only effective if use_collision is true.
   --  The higher the priority is, the lower the penetration into the object will be. This can for example be
   --  used to prevent the player from breaking through the boundaries of a level.
   function Get_Collision_Priority (Self : Godot.CSGShape3D.CSGShape3D) return Float;

   --  Returns a baked physics ConcavePolygonShape3D of this node's CSG operation result. Returns an empty shape
   --  if the node is not a CSG root node or has no valid geometry.
   --  Performance: If the CSG operation results in a very detailed geometry with many faces physics performance
   --  will be very slow. Concave shapes should in general only be used for static level geometry and not with
   --  dynamic objects that are moving.
   --  Note: CSG mesh data updates are deferred, which means they are updated with a delay of one rendered frame.
   --  To avoid getting an empty shape or outdated mesh data, make sure to call await get_tree().process_frame
   --  before using Bake_Collision_Shape in Node.Ready or after changing properties on the CSGShape3D.
   function Bake_Collision_Shape
     (Self : Godot.CSGShape3D.CSGShape3D) return Godot.ConcavePolygonShape3D.ConcavePolygonShape3D'Class;

   --  Calculate tangents for the CSG shape which allows the use of normal and height maps. This is only applied
   --  on the root shape, this setting is ignored on any child. Setting this to false can speed up shape
   --  generation slightly.
   procedure Set_Calculate_Tangents (Self : Godot.CSGShape3D.CSGShape3D; Enabled : Boolean);

   --  Calculate tangents for the CSG shape which allows the use of normal and height maps. This is only applied
   --  on the root shape, this setting is ignored on any child. Setting this to false can speed up shape
   --  generation slightly.
   function Is_Calculating_Tangents (Self : Godot.CSGShape3D.CSGShape3D) return Boolean;

   --  Returns an Array with two elements, the first is the Transform3D of this node and the second is the root
   --  Mesh of this node. Only works when this node is the root shape.
   --  Note: CSG mesh data updates are deferred, which means they are updated with a delay of one rendered frame.
   --  To avoid getting an empty shape or outdated mesh data, make sure to call await get_tree().process_frame
   --  before using Get_Meshes in Node.Ready or after changing properties on the CSGShape3D.
   function Get_Meshes (Self : Godot.CSGShape3D.CSGShape3D) return Godot.GArray;

   --  Returns a baked static ArrayMesh of this node's CSG operation result. Materials from involved CSG nodes
   --  are added as extra mesh surfaces. Returns an empty mesh if the node is not a CSG root node or has no valid
   --  geometry.
   --  Note: CSG mesh data updates are deferred, which means they are updated with a delay of one rendered frame.
   --  To avoid getting an empty mesh or outdated mesh data, make sure to call await get_tree().process_frame
   --  before using Bake_Static_Mesh in Node.Ready or after changing properties on the CSGShape3D.
   function Bake_Static_Mesh (Self : Godot.CSGShape3D.CSGShape3D) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Enables automatic smoothing. This overrides any smoothing on the CSG node and instead uses smoothing_angle
   --  to calculate normals based on the angle between faces.
   --  Children of a CSGCombiner3D node will be treated as a single mesh.
   procedure Set_Autosmooth (Self : Godot.CSGShape3D.CSGShape3D; Autosmooth : Boolean);

   --  Enables automatic smoothing. This overrides any smoothing on the CSG node and instead uses smoothing_angle
   --  to calculate normals based on the angle between faces.
   --  Children of a CSGCombiner3D node will be treated as a single mesh.
   function Is_Autosmooth (Self : Godot.CSGShape3D.CSGShape3D) return Boolean;

   --  When autosmooth is enabled, faces with an angle between them greater than this will be smoothed, while
   --  faces with a smaller angle will remain sharp.
   --  Note: An angle lower than 0.1 will cause all smoothing to be disabled, this can be used to increase
   --  performance.
   procedure Set_Smoothing_Angle (Self : Godot.CSGShape3D.CSGShape3D; Smoothing_Angle : Float);

   --  When autosmooth is enabled, faces with an angle between them greater than this will be smoothed, while
   --  faces with a smaller angle will remain sharp.
   --  Note: An angle lower than 0.1 will cause all smoothing to be disabled, this can be used to increase
   --  performance.
   function Get_Smoothing_Angle (Self : Godot.CSGShape3D.CSGShape3D) return Float;

   --  Make Extended, an Ada type derived from CSGShape3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CSGShape3D.CSGShape3D with private;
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
        (Extended, Name, "CSGShape3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CSGShape3D;
