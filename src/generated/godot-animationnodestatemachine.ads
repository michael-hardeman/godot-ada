--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationRootNode;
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
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeStateMachine.AnimationNodeStateMachine with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AnimationNodeStateMachine;
