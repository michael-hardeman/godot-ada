--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.CollisionObject3D;
limited with Godot.InputEvent;

package Godot.RayCast3D is

   --  A ray in 3D space, used to find the first collision object it intersects.
   --
   --  A raycast represents a ray from its origin to its target_position that finds the closest object along its
   --  path, if it intersects any.
   --  RayCast3D can ignore some objects by adding them to an exception list, by making its detection reporting
   --  ignore Area3Ds (collide_with_areas) or PhysicsBody3Ds (collide_with_bodies), or by configuring physics
   --  layers.
   --  RayCast3D calculates intersection every physics frame, and it holds the result until the next physics
   --  frame. For an immediate raycast, or if you want to configure a RayCast3D multiple times within the same
   --  physics frame, use Force_Raycast_Update.
   --  To sweep over a region of 3D space, you can approximate the region with multiple RayCast3Ds or use
   --  ShapeCast3D.
   type RayCast3D is new Godot.Node3D.Node3D with null record;

   --  A new RayCast3D, like RayCast3D.new () in GDScript.
   function Create return RayCast3D'Class;

   --  If true, collisions will be reported.
   procedure Set_Enabled (Self : Godot.RayCast3D.RayCast3D; Enabled : Boolean);

   --  If true, collisions will be reported.
   function Is_Enabled (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   --  The ray's destination point, relative to this raycast's Node3D.position.
   procedure Set_Target_Position (Self : Godot.RayCast3D.RayCast3D; Local_Point : Godot.Vector3);

   --  The ray's destination point, relative to this raycast's Node3D.position.
   function Get_Target_Position (Self : Godot.RayCast3D.RayCast3D) return Godot.Vector3;

   --  Returns whether any object is intersecting with the ray's vector (considering the vector length).
   function Is_Colliding (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   --  Updates the collision information for the ray immediately, without waiting for the next _physics_process
   --  call. Use this method, for example, when the ray or its parent has changed state.
   --  Note: enabled does not need to be true for this to work.
   procedure Force_Raycast_Update (Self : Godot.RayCast3D.RayCast3D);

   --  Returns the first object that the ray intersects, or null if no object is intersecting the ray (i.e.
   --  Is_Colliding returns false).
   --  Note: This object is not guaranteed to be a CollisionObject3D. For example, if the ray intersects a
   --  CSGShape3D or a GridMap, the method will return a CSGShape3D or GridMap instance.
   function Get_Collider (Self : Godot.RayCast3D.RayCast3D) return Godot.Object.Object'Class;

   --  Returns the RID of the first object that the ray intersects, or an empty RID if no object is intersecting
   --  the ray (i.e. Is_Colliding returns false).
   function Get_Collider_Rid (Self : Godot.RayCast3D.RayCast3D) return Godot.RID;

   --  Returns the shape ID of the first object that the ray intersects, or 0 if no object is intersecting the
   --  ray (i.e. Is_Colliding returns false).
   --  To get the intersected shape node, for a CollisionObject3D target, use:
   --
   --    var target = get_collider() # A CollisionObject3D.
   --    var shape_id = get_collider_shape() # The shape index in the collider.
   --    var owner_id = target.shape_find_owner(shape_id) # The owner ID in the collider.
   --    var shape = target.shape_owner_get_owner(owner_id)
   function Get_Collider_Shape (Self : Godot.RayCast3D.RayCast3D) return Integer;

   --  Returns the collision point at which the ray intersects the closest object, in the global coordinate
   --  system. If hit_from_inside is true and the ray starts inside of a collision shape, this function will
   --  return the origin point of the ray.
   --  Note: Check that Is_Colliding returns true before calling this method to ensure the returned point is
   --  valid and up-to-date.
   function Get_Collision_Point (Self : Godot.RayCast3D.RayCast3D) return Godot.Vector3;

   --  Returns the normal of the intersecting object's shape at the collision point, or Vector3(0, 0, 0) if the
   --  ray starts inside the shape and hit_from_inside is true.
   --  Note: Check that Is_Colliding returns true before calling this method to ensure the returned normal is
   --  valid and up-to-date.
   function Get_Collision_Normal (Self : Godot.RayCast3D.RayCast3D) return Godot.Vector3;

   --  Returns the collision object's face index at the collision point, or -1 if the shape intersecting the ray
   --  is not a ConcavePolygonShape3D.
   function Get_Collision_Face_Index (Self : Godot.RayCast3D.RayCast3D) return Integer;

   --  Adds a collision exception so the ray does not report collisions with the specified RID.
   procedure Add_Exception_Rid (Self : Godot.RayCast3D.RayCast3D; Rid_Value : Godot.RID);

   --  Adds a collision exception so the ray does not report collisions with the specified Node.
   procedure Add_Exception (Self : Godot.RayCast3D.RayCast3D; Node : Godot.CollisionObject3D.CollisionObject3D'Class);

   --  Removes a collision exception so the ray can report collisions with the specified RID.
   procedure Remove_Exception_Rid (Self : Godot.RayCast3D.RayCast3D; Rid_Value : Godot.RID);

   --  Removes a collision exception so the ray can report collisions with the specified Node.
   procedure Remove_Exception
     (Self : Godot.RayCast3D.RayCast3D;
      Node : Godot.CollisionObject3D.CollisionObject3D'Class);

   --  Removes all collision exceptions for this ray.
   procedure Clear_Exceptions (Self : Godot.RayCast3D.RayCast3D);

   --  The ray's collision mask. Only objects in at least one collision layer enabled in the mask will be
   --  detected. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   procedure Set_Collision_Mask (Self : Godot.RayCast3D.RayCast3D; Mask : Interfaces.Unsigned_32);

   --  The ray's collision mask. Only objects in at least one collision layer enabled in the mask will be
   --  detected. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   function Get_Collision_Mask (Self : Godot.RayCast3D.RayCast3D) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the collision_mask, given a Layer_Number
   --  between 1 and 32.
   procedure Set_Collision_Mask_Value
     (Self         : Godot.RayCast3D.RayCast3D;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the collision_mask is enabled, given a Layer_Number between
   --  1 and 32.
   function Get_Collision_Mask_Value (Self : Godot.RayCast3D.RayCast3D; Layer_Number : Integer) return Boolean;

   --  If true, this raycast will not report collisions with its parent node. This property only has an effect if
   --  the parent node is a CollisionObject3D. See also Node.Get_Parent and Add_Exception.
   procedure Set_Exclude_Parent_Body (Self : Godot.RayCast3D.RayCast3D; Mask : Boolean);

   --  If true, this raycast will not report collisions with its parent node. This property only has an effect if
   --  the parent node is a CollisionObject3D. See also Node.Get_Parent and Add_Exception.
   function Get_Exclude_Parent_Body (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   --  If true, collisions with Area3Ds will be reported.
   procedure Set_Collide_With_Areas (Self : Godot.RayCast3D.RayCast3D; Enable : Boolean);

   --  If true, collisions with Area3Ds will be reported.
   function Is_Collide_With_Areas_Enabled (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   --  If true, collisions with PhysicsBody3Ds will be reported.
   procedure Set_Collide_With_Bodies (Self : Godot.RayCast3D.RayCast3D; Enable : Boolean);

   --  If true, collisions with PhysicsBody3Ds will be reported.
   function Is_Collide_With_Bodies_Enabled (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   --  If true, the ray will detect a hit when starting inside shapes. In this case the collision normal will be
   --  Vector3(0, 0, 0). Does not affect shapes with no volume like concave polygon or heightmap.
   procedure Set_Hit_From_Inside (Self : Godot.RayCast3D.RayCast3D; Enable : Boolean);

   --  If true, the ray will detect a hit when starting inside shapes. In this case the collision normal will be
   --  Vector3(0, 0, 0). Does not affect shapes with no volume like concave polygon or heightmap.
   function Is_Hit_From_Inside_Enabled (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   --  If true, the ray will hit back faces with concave polygon shapes with back face enabled or heightmap
   --  shapes.
   procedure Set_Hit_Back_Faces (Self : Godot.RayCast3D.RayCast3D; Enable : Boolean);

   --  If true, the ray will hit back faces with concave polygon shapes with back face enabled or heightmap
   --  shapes.
   function Is_Hit_Back_Faces_Enabled (Self : Godot.RayCast3D.RayCast3D) return Boolean;

   --  The custom color to use to draw the shape in the editor and at run-time if Visible Collision Shapes is
   --  enabled in the Debug menu. This color will be highlighted at run-time if the RayCast3D is colliding with
   --  something.
   --  If set to Color(0.0, 0.0, 0.0) (by default), the color set in
   --  ProjectSettings.debug/shapes/collision/shape_color is used.
   procedure Set_Debug_Shape_Custom_Color (Self : Godot.RayCast3D.RayCast3D; Debug_Shape_Custom_Color : Godot.Color);

   --  The custom color to use to draw the shape in the editor and at run-time if Visible Collision Shapes is
   --  enabled in the Debug menu. This color will be highlighted at run-time if the RayCast3D is colliding with
   --  something.
   --  If set to Color(0.0, 0.0, 0.0) (by default), the color set in
   --  ProjectSettings.debug/shapes/collision/shape_color is used.
   function Get_Debug_Shape_Custom_Color (Self : Godot.RayCast3D.RayCast3D) return Godot.Color;

   --  If set to 1, a line is used as the debug shape. Otherwise, a truncated pyramid is drawn to represent the
   --  RayCast3D. Requires Visible Collision Shapes to be enabled in the Debug menu for the debug shape to be
   --  visible at run-time.
   procedure Set_Debug_Shape_Thickness (Self : Godot.RayCast3D.RayCast3D; Debug_Shape_Thickness : Integer);

   --  If set to 1, a line is used as the debug shape. Otherwise, a truncated pyramid is drawn to represent the
   --  RayCast3D. Requires Visible Collision Shapes to be enabled in the Debug menu for the debug shape to be
   --  visible at run-time.
   function Get_Debug_Shape_Thickness (Self : Godot.RayCast3D.RayCast3D) return Integer;

   --  Make Extended, an Ada type derived from RayCast3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RayCast3D.RayCast3D with private;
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
        (Extended, Name, "RayCast3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.RayCast3D;
