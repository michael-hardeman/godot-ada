--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.SkeletonModifier3D;
limited with Godot.Curve;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.BoneTwistDisperser3D is

   --  A node that propagates and disperses the child bone's twist to the parent bones.
   --
   --  This BoneTwistDisperser3D allows for smooth twist interpolation between multiple bones by dispersing the
   --  end bone's twist to the parents. This only changes the twist without changing the global position of each
   --  joint.
   --  This is useful for smoothly twisting bones in combination with CopyTransformModifier3D and IK.
   --  Note: If an extracted twist is greater than 180 degrees, flipping occurs. This is similar to
   --  ConvertTransformModifier3D.
   --  Note: Most methods in this class take an index parameter. This parameter specifies which setting list
   --  entry to return if the IK has multiple entries (e.g. settings/<index>/root_bone_name).
   type BoneTwistDisperser3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   type DisperseMode is
      --  Assign amounts so that they monotonically increase from 0.0 to 1.0, ensuring all weights are equal.
      --  For example, with five joints, the amounts would be 0.2, 0.4, 0.6, 0.8, and 1.0 starting from the
      --  root bone.
     (DISPERSE_MODE_EVEN,
      --  Assign amounts so that they monotonically increase from 0.0 to 1.0, based on the length of the bones
      --  between joint segments. See also Set_Weight_Position.
      DISPERSE_MODE_WEIGHTED,
      --  You can assign arbitrary amounts to the joint list. See also Set_Joint_Twist_Amount.
      --  When Is_End_Bone_Extended is false, a child of the reference bone exists solely to determine the
      --  twist axis, so its custom amount has absolutely no effect at all.
      DISPERSE_MODE_CUSTOM);
   for DisperseMode use
     (DISPERSE_MODE_EVEN => 0,
      DISPERSE_MODE_WEIGHTED => 1,
      DISPERSE_MODE_CUSTOM => 2);
   for DisperseMode'Size use 64;

   --  A new BoneTwistDisperser3D, like BoneTwistDisperser3D.new () in GDScript.
   function Create return BoneTwistDisperser3D'Class;

   --  The number of settings.
   procedure Set_Setting_Count (Self : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D; Count : Integer);

   --  The number of settings.
   function Get_Setting_Count (Self : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D) return Integer;

   --  Clears all settings.
   procedure Clear_Settings (Self : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D);

   --  If true, the solver retrieves the bone axis from the bone pose every frame.
   --  If false, the solver retrieves the bone axis from the bone rest and caches it.
   procedure Set_Mutable_Bone_Axes (Self : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D; Enabled : Boolean);

   --  If true, the solver retrieves the bone axis from the bone pose every frame.
   --  If false, the solver retrieves the bone axis from the bone rest and caches it.
   function Are_Bone_Axes_Mutable (Self : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D) return Boolean;

   --  Sets the root bone name of the bone chain.
   procedure Set_Root_Bone_Name
     (Self      : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   --  Returns the root bone name of the bone chain.
   function Get_Root_Bone_Name
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer) return Godot.GString;

   --  Sets the root bone index of the bone chain.
   procedure Set_Root_Bone
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer;
      Bone  : Integer);

   --  Returns the root bone index of the bone chain.
   function Get_Root_Bone (Self : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D; Index : Integer) return Integer;

   --  Sets the end bone name of the bone chain.
   --  Note: The end bone must be a child of the root bone.
   procedure Set_End_Bone_Name
     (Self      : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   --  Returns the end bone name of the bone chain.
   function Get_End_Bone_Name
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer) return Godot.GString;

   --  Sets the end bone index of the bone chain.
   procedure Set_End_Bone
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer;
      Bone  : Integer);

   --  Returns the end bone index of the bone chain.
   function Get_End_Bone (Self : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D; Index : Integer) return Integer;

   --  Returns the reference bone name to extract twist of the setting at Index.
   --  This bone is either the end of the chain or its parent, depending on Is_End_Bone_Extended.
   function Get_Reference_Bone_Name
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer) return Godot.GString;

   --  Returns the reference bone to extract twist of the setting at Index.
   --  This bone is either the end of the chain or its parent, depending on Is_End_Bone_Extended.
   function Get_Reference_Bone
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer) return Integer;

   --  If Enabled is true, the end bone is extended to have a tail.
   --  If Enabled is false, Get_Reference_Bone becomes a parent of the end bone and it uses the vector to the end
   --  bone as a twist axis.
   procedure Set_Extend_End_Bone
     (Self    : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the end bone is extended to have a tail.
   function Is_End_Bone_Extended
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer) return Boolean;

   --  Sets the end bone tail direction of the bone chain when Is_End_Bone_Extended is true.
   procedure Set_End_Bone_Direction
     (Self           : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index          : Integer;
      Bone_Direction : Godot.SkeletonModifier3D.BoneDirection);

   --  Returns the tail direction of the end bone of the bone chain when Is_End_Bone_Extended is true.
   function Get_End_Bone_Direction
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer) return Godot.SkeletonModifier3D.BoneDirection;

   --  If Enabled is true, it extracts the twist amount from the difference between the bone rest and the current
   --  bone pose.
   --  If Enabled is false, it extracts the twist amount from the difference between Get_Twist_From and the
   --  current bone pose. See also Set_Twist_From.
   procedure Set_Twist_From_Rest
     (Self    : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if extracting the twist amount from the difference between the bone rest and the current bone
   --  pose.
   function Is_Twist_From_Rest
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer) return Boolean;

   --  Sets the rotation to an arbitrary state before twisting for the current bone pose to extract the twist
   --  when Is_Twist_From_Rest is false.
   --  In other words, by calling Set_Twist_From by SkeletonModifier3D.modification_processed of a specific
   --  SkeletonModifier3D, you can extract only the twists generated by modifiers processed after that but before
   --  this BoneTwistDisperser3D.
   procedure Set_Twist_From
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer;
      From  : Godot.Quaternion);

   --  Returns the rotation to an arbitrary state before twisting for the current bone pose to extract the twist
   --  when Is_Twist_From_Rest is false.
   function Get_Twist_From
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer) return Godot.Quaternion;

   --  Sets whether to use automatic amount assignment or to allow manual assignment.
   procedure Set_Disperse_Mode
     (Self          : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index         : Integer;
      Disperse_Mode : Godot.BoneTwistDisperser3D.DisperseMode);

   --  Returns whether to use automatic amount assignment or to allow manual assignment.
   function Get_Disperse_Mode
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer) return Godot.BoneTwistDisperser3D.DisperseMode;

   --  Sets the position at which to divide the segment between joints for weight assignment when
   --  Get_Disperse_Mode is DISPERSE_MODE_WEIGHTED.
   --  For example, when Weight_Position is 0.5, if two bone segments with a length of 1.0 exist between three
   --  joints, weights are assigned to each joint from root to end at ratios of 0.5, 1.0, and 0.5. Then amounts
   --  become 0.25, 0.75, and 1.0 respectively.
   procedure Set_Weight_Position
     (Self            : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index           : Integer;
      Weight_Position : Float);

   --  Returns the position at which to divide the segment between joints for weight assignment when
   --  Get_Disperse_Mode is DISPERSE_MODE_WEIGHTED.
   function Get_Weight_Position
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer) return Float;

   --  Sets the damping curve when Get_Disperse_Mode is DISPERSE_MODE_CUSTOM.
   procedure Set_Damping_Curve
     (Self        : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   --  Returns the damping curve when Get_Disperse_Mode is DISPERSE_MODE_CUSTOM.
   function Get_Damping_Curve
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   --  Returns the bone name at Joint in the bone chain's joint list.
   function Get_Joint_Bone_Name
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer;
      Joint : Integer) return Godot.GString;

   --  Returns the bone index at Joint in the bone chain's joint list.
   function Get_Joint_Bone
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer;
      Joint : Integer) return Integer;

   --  Returns the twist amount at Joint in the bone chain's joint list when Get_Disperse_Mode is
   --  DISPERSE_MODE_CUSTOM.
   function Get_Joint_Twist_Amount
     (Self  : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index : Integer;
      Joint : Integer) return Float;

   --  Sets the twist amount at Joint in the bone chain's joint list when Get_Disperse_Mode is
   --  DISPERSE_MODE_CUSTOM.
   procedure Set_Joint_Twist_Amount
     (Self         : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D;
      Index        : Integer;
      Joint        : Integer;
      Twist_Amount : Float);

   --  Returns the joint count of the bone chain's joint list.
   function Get_Joint_Count (Self : Godot.BoneTwistDisperser3D.BoneTwistDisperser3D; Index : Integer) return Integer;

   --  Make Extended, an Ada type derived from BoneTwistDisperser3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.BoneTwistDisperser3D.BoneTwistDisperser3D with private;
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
        (Extended, Name, "BoneTwistDisperser3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.BoneTwistDisperser3D;
