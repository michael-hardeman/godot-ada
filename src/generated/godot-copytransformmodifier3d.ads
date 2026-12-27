--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.BoneConstraint3D;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.CopyTransformModifier3D is

   --  A SkeletonModifier3D that apply transform to the bone which copied from reference.
   --
   --  Apply the copied transform of the bone set by BoneConstraint3D.Set_Reference_Bone to the bone set by
   --  BoneConstraint3D.Set_Apply_Bone with processing it with some masks and options.
   --  There are 4 ways to apply the transform, depending on the combination of Set_Relative and Set_Additive.
   --  Relative + Additive:
   --  - Extract reference pose relative to the rest and add it to the apply bone's pose.
   --  Relative + Not Additive:
   --  - Extract reference pose relative to the rest and add it to the apply bone's rest.
   --  Not Relative + Additive:
   --  - Extract reference pose absolutely and add it to the apply bone's pose.
   --  Not Relative + Not Additive:
   --  - Extract reference pose absolutely and the apply bone's pose is replaced with it.
   --  Note: The relative and global options are only available when BoneConstraint3D.Get_Reference_Type is
   --  BoneConstraint3D.REFERENCE_TYPE_BONE. See also BoneConstraint3D.ReferenceType.
   type CopyTransformModifier3D is new Godot.BoneConstraint3D.BoneConstraint3D with null record;

   type TransformFlag is new Interfaces.Unsigned_64;
   --  If set, allows to copy the position.
   TRANSFORM_FLAG_POSITION : constant TransformFlag := 1;
   --  If set, allows to copy the rotation.
   TRANSFORM_FLAG_ROTATION : constant TransformFlag := 2;
   --  If set, allows to copy the scale.
   TRANSFORM_FLAG_SCALE    : constant TransformFlag := 4;
   --  If set, allows to copy the position/rotation/scale.
   TRANSFORM_FLAG_ALL      : constant TransformFlag := 7;

   type AxisFlag is new Interfaces.Unsigned_64;
   --  If set, allows to process the X-axis.
   AXIS_FLAG_X   : constant AxisFlag := 1;
   --  If set, allows to process the Y-axis.
   AXIS_FLAG_Y   : constant AxisFlag := 2;
   --  If set, allows to process the Z-axis.
   AXIS_FLAG_Z   : constant AxisFlag := 4;
   --  If set, allows to process the all axes.
   AXIS_FLAG_ALL : constant AxisFlag := 7;

   --  A new CopyTransformModifier3D, like CopyTransformModifier3D.new () in GDScript.
   function Create return CopyTransformModifier3D'Class;

   --  Sets the flags to process the transform operations. If the flag is valid, the transform operation is
   --  processed.
   --  Note: If the rotation is valid for only one axis, it respects the roll of the valid axis. If the rotation
   --  is valid for two axes, it discards the roll of the invalid axis.
   procedure Set_Copy_Flags
     (Self       : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index      : Integer;
      Copy_Flags : Godot.CopyTransformModifier3D.TransformFlag);

   --  Returns the copy flags of the setting at Index.
   function Get_Copy_Flags
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Godot.CopyTransformModifier3D.TransformFlag;

   --  Sets the flags to copy axes. If the flag is valid, the axis is copied.
   procedure Set_Axis_Flags
     (Self       : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index      : Integer;
      Axis_Flags : Godot.CopyTransformModifier3D.AxisFlag);

   --  Returns the axis flags of the setting at Index.
   function Get_Axis_Flags
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Godot.CopyTransformModifier3D.AxisFlag;

   --  Sets the flags to inverte axes. If the flag is valid, the axis is copied.
   --  Note: An inverted scale means an inverse number, not a negative scale. For example, inverting 2.0 means
   --  0.5.
   --  Note: An inverted rotation flips the elements of the quaternion. For example, a two-axis inversion will
   --  flip the roll of each axis, and a three-axis inversion will flip the final orientation. However, be aware
   --  that flipping only one axis may cause unintended rotation by the unflipped axes, due to the
   --  characteristics of the quaternion.
   procedure Set_Invert_Flags
     (Self       : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index      : Integer;
      Axis_Flags : Godot.CopyTransformModifier3D.AxisFlag);

   --  Returns the invert flags of the setting at Index.
   function Get_Invert_Flags
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Godot.CopyTransformModifier3D.AxisFlag;

   --  If Enabled is true, the position will be copied.
   procedure Set_Copy_Position
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the copy flags has the flag for the position in the setting at Index. See also
   --  Set_Copy_Flags.
   function Is_Position_Copying
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   --  If Enabled is true, the rotation will be copied.
   procedure Set_Copy_Rotation
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the copy flags has the flag for the rotation in the setting at Index. See also
   --  Set_Copy_Flags.
   function Is_Rotation_Copying
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   --  If Enabled is true, the scale will be copied.
   procedure Set_Copy_Scale
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the copy flags has the flag for the scale in the setting at Index. See also
   --  Set_Copy_Flags.
   function Is_Scale_Copying
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   --  If Enabled is true, the X-axis will be copied.
   procedure Set_Axis_X_Enabled
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the enable flags has the flag for the X-axis in the setting at Index. See also
   --  Set_Axis_Flags.
   function Is_Axis_X_Enabled
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   --  If Enabled is true, the Y-axis will be copied.
   procedure Set_Axis_Y_Enabled
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the enable flags has the flag for the Y-axis in the setting at Index. See also
   --  Set_Axis_Flags.
   function Is_Axis_Y_Enabled
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   --  If Enabled is true, the Z-axis will be copied.
   procedure Set_Axis_Z_Enabled
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the enable flags has the flag for the Z-axis in the setting at Index. See also
   --  Set_Axis_Flags.
   function Is_Axis_Z_Enabled
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   --  If Enabled is true, the X-axis will be inverted.
   procedure Set_Axis_X_Inverted
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the invert flags has the flag for the X-axis in the setting at Index. See also
   --  Set_Invert_Flags.
   function Is_Axis_X_Inverted
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   --  If Enabled is true, the Y-axis will be inverted.
   procedure Set_Axis_Y_Inverted
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the invert flags has the flag for the Y-axis in the setting at Index. See also
   --  Set_Invert_Flags.
   function Is_Axis_Y_Inverted
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   --  If Enabled is true, the Z-axis will be inverted.
   procedure Set_Axis_Z_Inverted
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the invert flags has the flag for the Z-axis in the setting at Index. See also
   --  Set_Invert_Flags.
   function Is_Axis_Z_Inverted
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   --  Sets the global option in the setting at Index to Enabled.
   --  If Enabled is true, the global pose of the reference bone is extracted and applied so that the global pose
   --  of the apply bone coincides with it.
   --  If Enabled is false, the local pose of the reference bone is extracted and applied to the local pose of
   --  the apply bone.
   --  Note: If the parent of the reference bone has a non-uniform scale, the reference bone is sheared as seen
   --  from global space. Since the local pose cannot bring in the shear, the scale may not be applied as
   --  intended.
   procedure Set_Global
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the global option is enabled in the setting at Index.
   function Is_Global (Self : Godot.CopyTransformModifier3D.CopyTransformModifier3D; Index : Integer) return Boolean;

   --  Sets relative option in the setting at Index to Enabled.
   --  If Enabled is true, the extracted and applying transform is relative to the rest.
   --  If Enabled is false, the extracted transform is absolute.
   procedure Set_Relative
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the relative option is enabled in the setting at Index.
   function Is_Relative
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   --  Sets additive option in the setting at Index to Enabled. This mainly affects the process of applying
   --  transform to the BoneConstraint3D.Set_Apply_Bone.
   --  If Enabled is true, the processed transform is added to the pose of the current apply bone.
   --  If Enabled is false, the pose of the current apply bone is replaced with the processed transform. However,
   --  if set Set_Relative to true, the transform is relative to rest.
   procedure Set_Additive
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the additive option is enabled in the setting at Index.
   function Is_Additive
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   --  Make Extended, an Ada type derived from CopyTransformModifier3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CopyTransformModifier3D.CopyTransformModifier3D with private;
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
      --  Override this virtual method to implement a custom skeleton modifier. You should do things like get
      --  the Skeleton3D's current pose and apply the pose here. (Godot's _process_modification_with_delta; in
      --  full: Godot.SkeletonModifier3D.Extension)
      Process_Modification_With_Delta :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Override this virtual method to implement a custom skeleton modifier. You should do things like get
      --  the Skeleton3D's current pose and apply the pose here. (Godot's _process_modification; in full:
      --  Godot.SkeletonModifier3D.Extension)
      Process_Modification :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the skeleton is changed. (Godot's _skeleton_changed; in full:
      --  Godot.SkeletonModifier3D.Extension)
      Skeleton_Changed :
        access procedure
          (Self         : in out Extended;
           Old_Skeleton : Godot.Skeleton3D.Skeleton3D'Class;
           New_Skeleton : Godot.Skeleton3D.Skeleton3D'Class) := null;
      --  Called when bone names and indices need to be validated, such as when entering the scene tree or
      --  changing skeleton. (Godot's _validate_bone_names; in full: Godot.SkeletonModifier3D.Extension)
      Validate_Bone_Names :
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
        (Extended, Name, "CopyTransformModifier3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CopyTransformModifier3D;
