--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.AnimationNodeStateMachinePlayback is

   type AnimationNodeStateMachinePlayback is new Godot.Resource.Resource with null record;

   --  A new AnimationNodeStateMachinePlayback, like AnimationNodeStateMachinePlayback.new () in GDScript.
   function Create return AnimationNodeStateMachinePlayback'Class;

   procedure Travel
     (Self              : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback;
      To_Node           : Godot.StringName;
      Reset_On_Teleport : Boolean := True);

   procedure Start
     (Self  : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback;
      Node  : Godot.StringName;
      Reset : Boolean := True);

   procedure Next (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback);

   procedure Stop (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback);

   function Is_Playing
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Boolean;

   function Get_Current_Node
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Godot.StringName;

   function Get_Current_Play_Position
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Float;

   function Get_Current_Length
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Float;

   function Get_Fading_From_Node
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Godot.StringName;

   function Get_Fading_From_Play_Position
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Float;

   function Get_Fading_From_Length
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Float;

   function Get_Fading_Position
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Float;

   function Get_Fading_Length
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Float;

   function Get_Travel_Path
     (Self : Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback) return Godot.GArray;

   --  Make Extended, an Ada type derived from AnimationNodeStateMachinePlayback, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeStateMachinePlayback.AnimationNodeStateMachinePlayback with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.AnimationNodeStateMachinePlayback;
