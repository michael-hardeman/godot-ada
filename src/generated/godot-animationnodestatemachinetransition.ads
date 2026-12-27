--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Curve;

package Godot.AnimationNodeStateMachineTransition is

   --  A transition within an AnimationNodeStateMachine connecting two AnimationRootNodes.
   --
   --  The path generated when using AnimationNodeStateMachinePlayback.Travel is limited to the nodes connected
   --  by AnimationNodeStateMachineTransition.
   --  You can set the timing and conditions of the transition in detail.
   type AnimationNodeStateMachineTransition is new Godot.Resource.Resource with null record;

   type SwitchMode is
      --  Switch to the next state immediately. The current state will end and blend into the beginning of the
      --  new one.
     (SWITCH_MODE_IMMEDIATE,
      --  Switch to the next state immediately, but will seek the new state to the playback position of the
      --  old state.
      SWITCH_MODE_SYNC,
      --  Wait for the current state playback to end, then switch to the beginning of the next state
      --  animation.
      SWITCH_MODE_AT_END);
   for SwitchMode use
     (SWITCH_MODE_IMMEDIATE => 0,
      SWITCH_MODE_SYNC => 1,
      SWITCH_MODE_AT_END => 2);
   for SwitchMode'Size use 64;

   type AdvanceMode is
      --  Don't use this transition.
     (ADVANCE_MODE_DISABLED,
      --  Only use this transition during AnimationNodeStateMachinePlayback.Travel.
      ADVANCE_MODE_ENABLED,
      --  Automatically use this transition if the advance_condition and advance_expression checks are true
      --  (if assigned).
      ADVANCE_MODE_AUTO);
   for AdvanceMode use
     (ADVANCE_MODE_DISABLED => 0,
      ADVANCE_MODE_ENABLED => 1,
      ADVANCE_MODE_AUTO => 2);
   for AdvanceMode'Size use 64;

   --  A new AnimationNodeStateMachineTransition, like AnimationNodeStateMachineTransition.new () in GDScript.
   function Create return AnimationNodeStateMachineTransition'Class;

   --  The transition type.
   procedure Set_Switch_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Mode : Godot.AnimationNodeStateMachineTransition.SwitchMode);

   --  The transition type.
   function Get_Switch_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition)
     return Godot.AnimationNodeStateMachineTransition.SwitchMode;

   --  Determines whether the transition should be disabled, enabled when using
   --  AnimationNodeStateMachinePlayback.Travel, or traversed automatically if the advance_condition and
   --  advance_expression checks are true (if assigned).
   procedure Set_Advance_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Mode : Godot.AnimationNodeStateMachineTransition.AdvanceMode);

   --  Determines whether the transition should be disabled, enabled when using
   --  AnimationNodeStateMachinePlayback.Travel, or traversed automatically if the advance_condition and
   --  advance_expression checks are true (if assigned).
   function Get_Advance_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition)
     return Godot.AnimationNodeStateMachineTransition.AdvanceMode;

   --  Turn on auto advance when this condition is set. The provided name will become a boolean parameter on the
   --  AnimationTree that can be controlled from code (see Using AnimationTree
   --  ($DOCS_URL/tutorials/animation/animation_tree.html#controlling-from-code)). For example, if
   --  AnimationTree.tree_root is an AnimationNodeStateMachine and advance_condition is set to "idle":
   --
   --    $animation_tree.set("parameters/conditions/idle", is_on_floor and (linear_velocity.x == 0))
   procedure Set_Advance_Condition
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Name : Godot.StringName);

   --  Turn on auto advance when this condition is set. The provided name will become a boolean parameter on the
   --  AnimationTree that can be controlled from code (see Using AnimationTree
   --  ($DOCS_URL/tutorials/animation/animation_tree.html#controlling-from-code)). For example, if
   --  AnimationTree.tree_root is an AnimationNodeStateMachine and advance_condition is set to "idle":
   --
   --    $animation_tree.set("parameters/conditions/idle", is_on_floor and (linear_velocity.x == 0))
   function Get_Advance_Condition
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Godot.StringName;

   --  The time to cross-fade between this state and the next.
   --  Note: AnimationNodeStateMachine transitions the current state immediately after the start of the fading.
   --  The precise remaining time can only be inferred from the main animation. When AnimationNodeOutput is
   --  considered as the most upstream, so the xfade_time is not scaled depending on the downstream delta. See
   --  also AnimationNodeOneShot.fadeout_time.
   procedure Set_Xfade_Time
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Secs : Float);

   --  The time to cross-fade between this state and the next.
   --  Note: AnimationNodeStateMachine transitions the current state immediately after the start of the fading.
   --  The precise remaining time can only be inferred from the main animation. When AnimationNodeOutput is
   --  considered as the most upstream, so the xfade_time is not scaled depending on the downstream delta. See
   --  also AnimationNodeOneShot.fadeout_time.
   function Get_Xfade_Time
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Float;

   --  Ease curve for better control over cross-fade between this state and the next. Should be a unit Curve.
   procedure Set_Xfade_Curve
     (Self        : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Curve_Value : Godot.Curve.Curve'Class);

   --  Ease curve for better control over cross-fade between this state and the next. Should be a unit Curve.
   function Get_Xfade_Curve
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition)
     return Godot.Curve.Curve'Class;

   --  If true, breaks the loop at the end of the loop cycle for transition, even if the animation is looping.
   procedure Set_Break_Loop_At_End
     (Self   : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Enable : Boolean);

   --  If true, breaks the loop at the end of the loop cycle for transition, even if the animation is looping.
   function Is_Loop_Broken_At_End
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Boolean;

   --  If true, the destination animation is played back from the beginning when switched.
   procedure Set_Reset
     (Self  : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Reset : Boolean);

   --  If true, the destination animation is played back from the beginning when switched.
   function Is_Reset
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Boolean;

   --  Lower priority transitions are preferred when travelling through the tree via
   --  AnimationNodeStateMachinePlayback.Travel or advance_mode is set to ADVANCE_MODE_AUTO.
   procedure Set_Priority
     (Self     : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Priority : Integer);

   --  Lower priority transitions are preferred when travelling through the tree via
   --  AnimationNodeStateMachinePlayback.Travel or advance_mode is set to ADVANCE_MODE_AUTO.
   function Get_Priority
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Integer;

   --  Use an expression as a condition for state machine transitions. It is possible to create complex animation
   --  advance conditions for switching between states and gives much greater flexibility for creating complex
   --  state machines by directly interfacing with the script code.
   procedure Set_Advance_Expression
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Text : Godot.GString);

   --  Use an expression as a condition for state machine transitions. It is possible to create complex animation
   --  advance conditions for switching between states and gives much greater flexibility for creating complex
   --  state machines by directly interfacing with the script code.
   function Get_Advance_Expression
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Godot.GString;

   --  Make Extended, an Ada type derived from AnimationNodeStateMachineTransition, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition with private;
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
        (Extended, Name, "AnimationNodeStateMachineTransition", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual,
          Icon, Image,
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

end Godot.AnimationNodeStateMachineTransition;
