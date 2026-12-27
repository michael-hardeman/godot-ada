--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.SkeletonModifier3D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;
limited with Godot.SkeletonProfile;

package Godot.RetargetModifier3D is

   --  A modifier to transfer parent skeleton poses (or global poses) to child skeletons in model space with
   --  different rests.
   --
   --  Retrieves the pose (or global pose) relative to the parent Skeleton's rest in model space and transfers it
   --  to the child Skeleton.
   --  This modifier rewrites the pose of the child skeleton directly in the parent skeleton's update process.
   --  This means that it overwrites the mapped bone pose set in the normal process on the target skeleton. If
   --  you want to set the target skeleton bone pose after retargeting, you will need to add a SkeletonModifier3D
   --  child to the target skeleton and thereby modify the pose.
   --  Note: When the use_global_pose is enabled, even if it is an unmapped bone, it can cause visual problems
   --  because the global pose is applied ignoring the parent bone's pose if it has mapped bone children. See
   --  also use_global_pose.
   type RetargetModifier3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   type TransformFlag is new Interfaces.Unsigned_64;
   --  If set, allows to retarget the position.
   TRANSFORM_FLAG_POSITION : constant TransformFlag := 1;
   --  If set, allows to retarget the rotation.
   TRANSFORM_FLAG_ROTATION : constant TransformFlag := 2;
   --  If set, allows to retarget the scale.
   TRANSFORM_FLAG_SCALE    : constant TransformFlag := 4;
   --  If set, allows to retarget the position/rotation/scale.
   TRANSFORM_FLAG_ALL      : constant TransformFlag := 7;

   --  A new RetargetModifier3D, like RetargetModifier3D.new () in GDScript.
   function Create return RetargetModifier3D'Class;

   --  SkeletonProfile for retargeting bones with names matching the bone list.
   procedure Set_Profile
     (Self    : Godot.RetargetModifier3D.RetargetModifier3D;
      Profile : Godot.SkeletonProfile.SkeletonProfile'Class);

   --  SkeletonProfile for retargeting bones with names matching the bone list.
   function Get_Profile
     (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Godot.SkeletonProfile.SkeletonProfile'Class;

   --  If true, copies Skeleton3D.Get_Bone_Skin_Scale of the source skeleton's bones to the child skeletons'
   --  mapped bones.
   --  If false, the skin scale of the child skeletons' mapped bones are reset to Vector3(1, 1, 1) once and will
   --  not be overwritten after that.
   --  Note: If you want to use Skeleton3D.Set_Bone_Skin_Scale on a child skeleton's mapped bone, set this to
   --  false. Even if you are not using Skeleton3D.Set_Bone_Skin_Scale with parent skeleton, Vector3(1, 1, 1)
   --  will always be set for the child skeletons' mapped bones.
   procedure Set_Copy_Bone_Skin_Scale (Self : Godot.RetargetModifier3D.RetargetModifier3D; Enabled : Boolean);

   --  If true, copies Skeleton3D.Get_Bone_Skin_Scale of the source skeleton's bones to the child skeletons'
   --  mapped bones.
   --  If false, the skin scale of the child skeletons' mapped bones are reset to Vector3(1, 1, 1) once and will
   --  not be overwritten after that.
   --  Note: If you want to use Skeleton3D.Set_Bone_Skin_Scale on a child skeleton's mapped bone, set this to
   --  false. Even if you are not using Skeleton3D.Set_Bone_Skin_Scale with parent skeleton, Vector3(1, 1, 1)
   --  will always be set for the child skeletons' mapped bones.
   function Is_Copying_Bone_Skin_Scale (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Boolean;

   --  If false, in case the target skeleton has fewer bones than the source skeleton, the source bone parent's
   --  transform will be ignored.
   --  Instead, it is possible to retarget between models with different body shapes, and position, rotation, and
   --  scale can be retargeted separately.
   --  If true, retargeting is performed taking into account global pose.
   --  In case the target skeleton has fewer bones than the source skeleton, the source bone parent's transform
   --  is taken into account. However, bone length between skeletons must match exactly, if not, the bones will
   --  be forced to expand or shrink.
   --  This is useful for using dummy bone with length 0 to match postures when retargeting between models with
   --  different number of bones.
   procedure Set_Use_Global_Pose (Self : Godot.RetargetModifier3D.RetargetModifier3D; Use_Global_Pose : Boolean);

   --  If false, in case the target skeleton has fewer bones than the source skeleton, the source bone parent's
   --  transform will be ignored.
   --  Instead, it is possible to retarget between models with different body shapes, and position, rotation, and
   --  scale can be retargeted separately.
   --  If true, retargeting is performed taking into account global pose.
   --  In case the target skeleton has fewer bones than the source skeleton, the source bone parent's transform
   --  is taken into account. However, bone length between skeletons must match exactly, if not, the bones will
   --  be forced to expand or shrink.
   --  This is useful for using dummy bone with length 0 to match postures when retargeting between models with
   --  different number of bones.
   function Is_Using_Global_Pose (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Boolean;

   --  Flags to control the process of the transform elements individually when use_global_pose is disabled.
   procedure Set_Enable_Flags
     (Self         : Godot.RetargetModifier3D.RetargetModifier3D;
      Enable_Flags : Godot.RetargetModifier3D.TransformFlag);

   --  Flags to control the process of the transform elements individually when use_global_pose is disabled.
   function Get_Enable_Flags
     (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Godot.RetargetModifier3D.TransformFlag;

   --  Sets TRANSFORM_FLAG_POSITION into enable.
   procedure Set_Position_Enabled (Self : Godot.RetargetModifier3D.RetargetModifier3D; Enabled : Boolean);

   --  Returns true if enable has TRANSFORM_FLAG_POSITION.
   function Is_Position_Enabled (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Boolean;

   --  Sets TRANSFORM_FLAG_ROTATION into enable.
   procedure Set_Rotation_Enabled (Self : Godot.RetargetModifier3D.RetargetModifier3D; Enabled : Boolean);

   --  Returns true if enable has TRANSFORM_FLAG_ROTATION.
   function Is_Rotation_Enabled (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Boolean;

   --  Sets TRANSFORM_FLAG_SCALE into enable.
   procedure Set_Scale_Enabled (Self : Godot.RetargetModifier3D.RetargetModifier3D; Enabled : Boolean);

   --  Returns true if enable has TRANSFORM_FLAG_SCALE.
   function Is_Scale_Enabled (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Boolean;

   --  Make Extended, an Ada type derived from RetargetModifier3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RetargetModifier3D.RetargetModifier3D with private;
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
        (Extended, Name, "RetargetModifier3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.RetargetModifier3D;
