--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationNodeSync;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Curve;

package Godot.AnimationNodeTransition is

   --  A transition within an AnimationTree connecting two AnimationNodes.
   --
   --  Simple state machine for cases which don't require a more advanced AnimationNodeStateMachine. Animations
   --  can be connected to the inputs and transition times can be specified.
   --  After setting the request and changing the animation playback, the transition node automatically clears
   --  the request on the next process frame by setting its transition_request value to empty.
   --  Note: When using a cross-fade, current_state and current_index change to the next state immediately after
   --  the cross-fade begins.
   --
   --    # Play child animation connected to "state_2" port.
   --    animation_tree.set("parameters/Transition/transition_request", "state_2")
   --    # Alternative syntax (same result as above).
   --    animation_tree["parameters/Transition/transition_request"] = "state_2"
   --
   --    # Get current state name (read-only).
   --    animation_tree.get("parameters/Transition/current_state")
   --    # Alternative syntax (same result as above).
   --    animation_tree["parameters/Transition/current_state"]
   --
   --    # Get current state index (read-only).
   --    animation_tree.get("parameters/Transition/current_index")
   --    # Alternative syntax (same result as above).
   --    animation_tree["parameters/Transition/current_index"]
   --
   --  Optionally, signals can be used by setting an AnimationNodeObserverTransition through AnimationTree.
   --
   --    var observer = animation_tree.get("parameters/Transition/observer")
   --    observer.state_started.connect(on_state_started)
   type AnimationNodeTransition is new Godot.AnimationNodeSync.AnimationNodeSync with null record;

   --  A new AnimationNodeTransition, like AnimationNodeTransition.new () in GDScript.
   function Create return AnimationNodeTransition'Class;

   --  The number of enabled input ports for this animation node.
   procedure Set_Input_Count (Self : Godot.AnimationNodeTransition.AnimationNodeTransition; Input_Count : Integer);

   --  Enables or disables auto-advance for the given Input index. If enabled, state changes to the next input
   --  after playing the animation once. If enabled for the last input state, it loops to the first.
   procedure Set_Input_As_Auto_Advance
     (Self   : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input  : Integer;
      Enable : Boolean);

   --  Returns true if auto-advance is enabled for the given Input index.
   function Is_Input_Set_As_Auto_Advance
     (Self  : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input : Integer) return Boolean;

   --  If true, breaks the loop at the end of the loop cycle for transition, even if the animation is looping.
   procedure Set_Input_Break_Loop_At_End
     (Self   : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input  : Integer;
      Enable : Boolean);

   --  Returns whether the animation breaks the loop at the end of the loop cycle for transition.
   function Is_Input_Loop_Broken_At_End
     (Self  : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input : Integer) return Boolean;

   --  If true, the destination animation is restarted when the animation transitions.
   procedure Set_Input_Reset
     (Self   : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input  : Integer;
      Enable : Boolean);

   --  Returns whether the animation restarts when the animation transitions from the other animation.
   function Is_Input_Reset
     (Self  : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input : Integer) return Boolean;

   --  Cross-fading time (in seconds) between each animation connected to the inputs.
   --  Note: AnimationNodeTransition transitions the current state immediately after the start of the fading. The
   --  precise remaining time can only be inferred from the main animation. When AnimationNodeOutput is
   --  considered as the most upstream, so the xfade_time is not scaled depending on the downstream delta. See
   --  also AnimationNodeOneShot.fadeout_time.
   procedure Set_Xfade_Time (Self : Godot.AnimationNodeTransition.AnimationNodeTransition; Time : Long_Float);

   --  Cross-fading time (in seconds) between each animation connected to the inputs.
   --  Note: AnimationNodeTransition transitions the current state immediately after the start of the fading. The
   --  precise remaining time can only be inferred from the main animation. When AnimationNodeOutput is
   --  considered as the most upstream, so the xfade_time is not scaled depending on the downstream delta. See
   --  also AnimationNodeOneShot.fadeout_time.
   function Get_Xfade_Time (Self : Godot.AnimationNodeTransition.AnimationNodeTransition) return Long_Float;

   --  Determines how cross-fading between animations is eased. If empty, the transition will be linear. Should
   --  be a unit Curve.
   procedure Set_Xfade_Curve
     (Self        : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Curve_Value : Godot.Curve.Curve'Class);

   --  Determines how cross-fading between animations is eased. If empty, the transition will be linear. Should
   --  be a unit Curve.
   function Get_Xfade_Curve
     (Self : Godot.AnimationNodeTransition.AnimationNodeTransition) return Godot.Curve.Curve'Class;

   --  If true, allows transition to the self state. When the reset option is enabled in input, the animation is
   --  restarted. If false, nothing happens on the transition to the self state.
   procedure Set_Allow_Transition_To_Self
     (Self   : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Enable : Boolean);

   --  If true, allows transition to the self state. When the reset option is enabled in input, the animation is
   --  restarted. If false, nothing happens on the transition to the self state.
   function Is_Allow_Transition_To_Self (Self : Godot.AnimationNodeTransition.AnimationNodeTransition) return Boolean;

   --  Make Extended, an Ada type derived from AnimationNodeTransition, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeTransition.AnimationNodeTransition with private;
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
      --  When inheriting from AnimationRootNode, implement this virtual method to return all child animation
      --  nodes in order as a name: node dictionary. (Godot's _get_child_nodes; in full:
      --  Godot.AnimationNode.Extension)
      Get_Child_Nodes :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return a list of the
      --  properties on this animation node. Parameters are custom local memory used for your animation nodes,
      --  given a resource can be reused in multiple trees. Format is similar to Object.Get_Property_List.
      --  (Godot's _get_parameter_list; in full: Godot.AnimationNode.Extension)
      Get_Parameter_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return a child animation
      --  node by its Name. (Godot's _get_child_by_name; in full: Godot.AnimationNode.Extension)
      Get_Child_By_Name :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.AnimationNode.AnimationNode'Class := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return the default value of
      --  a Parameter. Parameters are custom local memory used for your animation nodes, given a resource can
      --  be reused in multiple trees. (Godot's _get_parameter_default_value; in full:
      --  Godot.AnimationNode.Extension)
      Get_Parameter_Default_Value :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Godot.Variant := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return whether the
      --  Parameter is read-only. Parameters are custom local memory used for your animation nodes, given a
      --  resource can be reused in multiple trees. (Godot's _is_parameter_read_only; in full:
      --  Godot.AnimationNode.Extension)
      Is_Parameter_Read_Only :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Boolean := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to run some code when this
      --  animation node is processed. The Time parameter is a relative delta, unless Seek is true, in which
      --  case it is absolute. (Godot's _process; in full: Godot.AnimationNode.Extension)
      Process :
        access function
          (Self                : in out Extended;
           Time                : Long_Float;
           Seek                : Boolean;
           Is_External_Seeking : Boolean;
           Test_Only           : Boolean)
          return Long_Float := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to override the text caption
      --  for this animation node. (Godot's _get_caption; in full: Godot.AnimationNode.Extension)
      Get_Caption :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return whether the blend
      --  tree editor should display filter editing on this animation node. (Godot's _has_filter; in full:
      --  Godot.AnimationNode.Extension)
      Has_Filter :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "AnimationNodeTransition", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AnimationNodeTransition;
