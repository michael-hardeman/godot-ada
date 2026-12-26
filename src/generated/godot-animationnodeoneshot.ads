--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationNodeSync;
limited with Godot.Curve;

package Godot.AnimationNodeOneShot is

   type AnimationNodeOneShot is new Godot.AnimationNodeSync.AnimationNodeSync with null record;

   type OneShotRequest is
     (ONE_SHOT_REQUEST_NONE,
      ONE_SHOT_REQUEST_FIRE,
      ONE_SHOT_REQUEST_ABORT,
      ONE_SHOT_REQUEST_FADE_OUT);
   for OneShotRequest use
     (ONE_SHOT_REQUEST_NONE => 0,
      ONE_SHOT_REQUEST_FIRE => 1,
      ONE_SHOT_REQUEST_ABORT => 2,
      ONE_SHOT_REQUEST_FADE_OUT => 3);
   for OneShotRequest'Size use 64;

   type MixMode is
     (MIX_MODE_BLEND,
      MIX_MODE_ADD);
   for MixMode use
     (MIX_MODE_BLEND => 0,
      MIX_MODE_ADD => 1);
   for MixMode'Size use 64;

   --  A new AnimationNodeOneShot, like AnimationNodeOneShot.new () in GDScript.
   function Create return AnimationNodeOneShot'Class;

   procedure Set_Fadein_Time (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot; Time : Long_Float);

   function Get_Fadein_Time (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot) return Long_Float;

   procedure Set_Fadein_Curve
     (Self        : Godot.AnimationNodeOneShot.AnimationNodeOneShot;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Fadein_Curve (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot) return Godot.Curve.Curve'Class;

   procedure Set_Fadeout_Time (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot; Time : Long_Float);

   function Get_Fadeout_Time (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot) return Long_Float;

   procedure Set_Fadeout_Curve
     (Self        : Godot.AnimationNodeOneShot.AnimationNodeOneShot;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Fadeout_Curve (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot) return Godot.Curve.Curve'Class;

   procedure Set_Break_Loop_At_End (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot; Enable : Boolean);

   function Is_Loop_Broken_At_End (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot) return Boolean;

   procedure Set_Abort_On_Reset (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot; Enable : Boolean);

   function Is_Aborted_On_Reset (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot) return Boolean;

   procedure Set_Autorestart (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot; Active : Boolean);

   function Has_Autorestart (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot) return Boolean;

   procedure Set_Autorestart_Delay (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot; Time : Long_Float);

   function Get_Autorestart_Delay (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot) return Long_Float;

   procedure Set_Autorestart_Random_Delay (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot; Time : Long_Float);

   function Get_Autorestart_Random_Delay (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot) return Long_Float;

   procedure Set_Mix_Mode
     (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot;
      Mode : Godot.AnimationNodeOneShot.MixMode);

   function Get_Mix_Mode
     (Self : Godot.AnimationNodeOneShot.AnimationNodeOneShot) return Godot.AnimationNodeOneShot.MixMode;

   --  Make Extended, an Ada type derived from AnimationNodeOneShot, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeOneShot.AnimationNodeOneShot with private;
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

end Godot.AnimationNodeOneShot;
