--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationNodeSync;
limited with Godot.Curve;

package Godot.AnimationNodeTransition is

   type AnimationNodeTransition is new Godot.AnimationNodeSync.AnimationNodeSync with null record;

   --  A new AnimationNodeTransition, like AnimationNodeTransition.new () in GDScript.
   function Create return AnimationNodeTransition'Class;

   procedure Set_Input_Count (Self : Godot.AnimationNodeTransition.AnimationNodeTransition; Input_Count : Integer);

   procedure Set_Input_As_Auto_Advance
     (Self   : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input  : Integer;
      Enable : Boolean);

   function Is_Input_Set_As_Auto_Advance
     (Self  : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input : Integer) return Boolean;

   procedure Set_Input_Break_Loop_At_End
     (Self   : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input  : Integer;
      Enable : Boolean);

   function Is_Input_Loop_Broken_At_End
     (Self  : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input : Integer) return Boolean;

   procedure Set_Input_Reset
     (Self   : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input  : Integer;
      Enable : Boolean);

   function Is_Input_Reset
     (Self  : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input : Integer) return Boolean;

   procedure Set_Xfade_Time (Self : Godot.AnimationNodeTransition.AnimationNodeTransition; Time : Long_Float);

   function Get_Xfade_Time (Self : Godot.AnimationNodeTransition.AnimationNodeTransition) return Long_Float;

   procedure Set_Xfade_Curve
     (Self        : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Xfade_Curve
     (Self : Godot.AnimationNodeTransition.AnimationNodeTransition) return Godot.Curve.Curve'Class;

   procedure Set_Allow_Transition_To_Self
     (Self   : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Enable : Boolean);

   function Is_Allow_Transition_To_Self (Self : Godot.AnimationNodeTransition.AnimationNodeTransition) return Boolean;

   --  Make Extended, an Ada type derived from AnimationNodeTransition, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeTransition.AnimationNodeTransition with private;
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

end Godot.AnimationNodeTransition;
