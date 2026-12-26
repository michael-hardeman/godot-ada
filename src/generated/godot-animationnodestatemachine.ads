--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationRootNode;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Signals;
limited with Godot.AnimationNodeStateMachineTransition;

package Godot.AnimationNodeStateMachine is

   type AnimationNodeStateMachine is new Godot.AnimationRootNode.AnimationRootNode with null record;

   type StateMachineType is
     (STATE_MACHINE_TYPE_ROOT,
      STATE_MACHINE_TYPE_NESTED,
      STATE_MACHINE_TYPE_GROUPED);
   for StateMachineType use
     (STATE_MACHINE_TYPE_ROOT => 0,
      STATE_MACHINE_TYPE_NESTED => 1,
      STATE_MACHINE_TYPE_GROUPED => 2);
   for StateMachineType'Size use 64;

   --  A new AnimationNodeStateMachine, like AnimationNodeStateMachine.new () in GDScript.
   function Create return AnimationNodeStateMachine'Class;

   procedure Add_Node
     (Self     : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name     : Godot.StringName;
      Node     : Godot.AnimationNode.AnimationNode'Class;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Replace_Node
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name : Godot.StringName;
      Node : Godot.AnimationNode.AnimationNode'Class);

   function Get_Node
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name : Godot.StringName) return Godot.AnimationNode.AnimationNode'Class;

   procedure Remove_Node (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine; Name : Godot.StringName);

   procedure Rename_Node
     (Self     : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name     : Godot.StringName;
      New_Name : Godot.StringName);

   function Has_Node
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name : Godot.StringName) return Boolean;

   function Get_Node_Name
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Node : Godot.AnimationNode.AnimationNode'Class) return Godot.StringName;

   --  Godot types: the result is Array[StringName].
   function Get_Node_List (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine) return Godot.GArray;

   procedure Set_Node_Position
     (Self     : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name     : Godot.StringName;
      Position : Godot.Vector2);

   function Get_Node_Position
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name : Godot.StringName) return Godot.Vector2;

   function Has_Transition
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      From : Godot.StringName;
      To   : Godot.StringName) return Boolean;

   procedure Add_Transition
     (Self       : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      From       : Godot.StringName;
      To         : Godot.StringName;
      Transition : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition'Class);

   function Get_Transition
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Idx  : Integer) return Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition'Class;

   function Get_Transition_From
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Idx  : Integer) return Godot.StringName;

   function Get_Transition_To
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Idx  : Integer) return Godot.StringName;

   function Get_Transition_Count (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine) return Integer;

   procedure Remove_Transition_By_Index
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Idx  : Integer);

   procedure Remove_Transition
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      From : Godot.StringName;
      To   : Godot.StringName);

   procedure Set_Graph_Offset
     (Self   : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Offset : Godot.Vector2);

   function Get_Graph_Offset (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine) return Godot.Vector2;

   procedure Set_State_Machine_Type
     (Self               : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      State_Machine_Type : Godot.AnimationNodeStateMachine.StateMachineType);

   function Get_State_Machine_Type
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine)
     return Godot.AnimationNodeStateMachine.StateMachineType;

   procedure Set_Allow_Transition_To_Self
     (Self   : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Enable : Boolean);

   function Is_Allow_Transition_To_Self
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine) return Boolean;

   procedure Set_Reset_Ends (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine; Enable : Boolean);

   function Are_Ends_Reset (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine) return Boolean;

   --  Make Extended, an Ada type derived from AnimationNodeStateMachine, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeStateMachine.AnimationNodeStateMachine with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Child_Nodes :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Get_Parameter_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Child_By_Name :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.AnimationNode.AnimationNode'Class := null;
      Get_Parameter_Default_Value :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Godot.Variant := null;
      Is_Parameter_Read_Only :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Boolean := null;
      Process :
        access function
          (Self                : in out Extended;
           Time                : Long_Float;
           Seek                : Boolean;
           Is_External_Seeking : Boolean;
           Test_Only           : Boolean)
          return Long_Float := null;
      Get_Caption :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Has_Filter :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "AnimationNodeStateMachine", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AnimationNodeStateMachine;
