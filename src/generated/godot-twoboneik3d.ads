--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.IKModifier3D;
with Godot.Properties;
with Godot.Signals;
with Godot.SkeletonModifier3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.TwoBoneIK3D is

   --  Rotation based intersection of two circles inverse kinematics solver.
   --
   --  This IKModifier3D requires a pole target. It provides deterministic results by constructing a plane from
   --  each joint and pole target and finding the intersection of two circles (disks in 3D).
   --  This IK can handle twist by setting the pole direction. If there are more than one bone between each set
   --  bone, their rotations are ignored, and the straight line connecting the root-middle and middle-end joints
   --  are treated as virtual bones.
   --  Note: All the methods in this class take an index parameter. This parameter specifies which setting list
   --  entry to return if the IK has multiple entries (e.g. settings/<index>/root_bone_name).
   type TwoBoneIK3D is new Godot.IKModifier3D.IKModifier3D with null record;

   --  A new TwoBoneIK3D, like TwoBoneIK3D.new () in GDScript.
   function Create return TwoBoneIK3D'Class;

   --  Sets the target node that the end bone is trying to reach.
   procedure Set_Target_Node
     (Self        : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index       : Integer;
      Target_Node : Godot.NodePath);

   --  Returns the target node that the end bone is trying to reach.
   function Get_Target_Node (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.NodePath;

   --  Sets the pole target node that constructs a plane which the joints are all on and the pole is trying to
   --  direct.
   procedure Set_Pole_Node
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Pole_Node : Godot.NodePath);

   --  Returns the pole target node that constructs a plane which the joints are all on and the pole is trying to
   --  direct.
   function Get_Pole_Node (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.NodePath;

   --  Sets the root bone name.
   procedure Set_Root_Bone_Name
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   --  Returns the root bone name.
   function Get_Root_Bone_Name (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.GString;

   --  Sets the root bone index.
   procedure Set_Root_Bone
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer;
      Bone  : Integer);

   --  Returns the root bone index.
   function Get_Root_Bone (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Integer;

   --  Sets the middle bone name.
   --  Note: The middle bone must be a child of the root bone.
   procedure Set_Middle_Bone_Name
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   --  Returns the middle bone name.
   function Get_Middle_Bone_Name (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.GString;

   --  Sets the middle bone index.
   procedure Set_Middle_Bone
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer;
      Bone  : Integer);

   --  Returns the middle bone index.
   function Get_Middle_Bone (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Integer;

   --  Sets the pole direction.
   --  The pole is on the middle bone and will direct to the pole target.
   --  The rotation axis is a vector that is orthogonal to this and the forward vector.
   --  Note: The pole direction and the forward vector shouldn't be colinear to avoid unintended rotation.
   procedure Set_Pole_Direction
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Direction : Godot.SkeletonModifier3D.SecondaryDirection);

   --  Returns the pole direction.
   function Get_Pole_Direction
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer) return Godot.SkeletonModifier3D.SecondaryDirection;

   --  Sets the pole direction vector.
   --  This vector is normalized by an internal process.
   --  If the vector length is 0, it is considered synonymous with SkeletonModifier3D.SECONDARY_DIRECTION_NONE.
   procedure Set_Pole_Direction_Vector
     (Self   : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index  : Integer;
      Vector : Godot.Vector3);

   --  Returns the pole direction vector.
   --  If Get_Pole_Direction is SkeletonModifier3D.SECONDARY_DIRECTION_NONE, this method returns Vector3(0, 0,
   --  0).
   function Get_Pole_Direction_Vector (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.Vector3;

   --  Sets the end bone name.
   --  Note: The end bone must be a child of the middle bone.
   procedure Set_End_Bone_Name
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   --  Returns the end bone name.
   function Get_End_Bone_Name (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.GString;

   --  Sets the end bone index.
   procedure Set_End_Bone
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer;
      Bone  : Integer);

   --  Returns the end bone index.
   function Get_End_Bone (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Integer;

   --  If Enabled is true, the end bone is extended from the middle bone as a virtual bone.
   procedure Set_Use_Virtual_End
     (Self    : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the end bone is extended from the middle bone as a virtual bone.
   function Is_Using_Virtual_End (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Boolean;

   --  If Enabled is true, the end bone is extended to have a tail.
   procedure Set_Extend_End_Bone
     (Self    : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the end bone is extended to have a tail.
   function Is_End_Bone_Extended (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Boolean;

   --  Sets the end bone tail direction when Is_End_Bone_Extended is true.
   procedure Set_End_Bone_Direction
     (Self           : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index          : Integer;
      Bone_Direction : Godot.SkeletonModifier3D.BoneDirection);

   --  Returns the end bone's tail direction when Is_End_Bone_Extended is true.
   function Get_End_Bone_Direction
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer) return Godot.SkeletonModifier3D.BoneDirection;

   --  Sets the end bone tail length when Is_End_Bone_Extended is true.
   procedure Set_End_Bone_Length
     (Self   : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index  : Integer;
      Length : Float);

   --  Returns the end bone tail length of the bone chain when Is_End_Bone_Extended is true.
   function Get_End_Bone_Length (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Float;

   --  Make Extended, an Ada type derived from TwoBoneIK3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TwoBoneIK3D.TwoBoneIK3D with private;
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
        (Extended, Name, "TwoBoneIK3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TwoBoneIK3D;
