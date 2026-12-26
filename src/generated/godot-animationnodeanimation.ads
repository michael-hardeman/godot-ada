--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationRootNode;
limited with Godot.Animation;

package Godot.AnimationNodeAnimation is

   type AnimationNodeAnimation is new Godot.AnimationRootNode.AnimationRootNode with null record;

   type PlayMode is
     (PLAY_MODE_FORWARD,
      PLAY_MODE_BACKWARD);
   for PlayMode use
     (PLAY_MODE_FORWARD => 0,
      PLAY_MODE_BACKWARD => 1);
   for PlayMode'Size use 64;

   --  A new AnimationNodeAnimation, like AnimationNodeAnimation.new () in GDScript.
   function Create return AnimationNodeAnimation'Class;

   procedure Set_Animation (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation; Name : Godot.StringName);

   function Get_Animation (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Godot.StringName;

   procedure Set_Play_Mode
     (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation;
      Mode : Godot.AnimationNodeAnimation.PlayMode);

   function Get_Play_Mode
     (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Godot.AnimationNodeAnimation.PlayMode;

   procedure Set_Advance_On_Start
     (Self             : Godot.AnimationNodeAnimation.AnimationNodeAnimation;
      Advance_On_Start : Boolean);

   function Is_Advance_On_Start (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Boolean;

   procedure Set_Use_Custom_Timeline
     (Self                : Godot.AnimationNodeAnimation.AnimationNodeAnimation;
      Use_Custom_Timeline : Boolean);

   function Is_Using_Custom_Timeline (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Boolean;

   procedure Set_Timeline_Length
     (Self            : Godot.AnimationNodeAnimation.AnimationNodeAnimation;
      Timeline_Length : Long_Float);

   function Get_Timeline_Length (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Long_Float;

   procedure Set_Stretch_Time_Scale
     (Self               : Godot.AnimationNodeAnimation.AnimationNodeAnimation;
      Stretch_Time_Scale : Boolean);

   function Is_Stretching_Time_Scale (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Boolean;

   procedure Set_Start_Offset (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation; Start_Offset : Long_Float);

   function Get_Start_Offset (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Long_Float;

   procedure Set_Loop_Mode
     (Self      : Godot.AnimationNodeAnimation.AnimationNodeAnimation;
      Loop_Mode : Godot.Animation.LoopMode);

   function Get_Loop_Mode
     (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Godot.Animation.LoopMode;

   --  Make Extended, an Ada type derived from AnimationNodeAnimation, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeAnimation.AnimationNodeAnimation with private;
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

end Godot.AnimationNodeAnimation;
