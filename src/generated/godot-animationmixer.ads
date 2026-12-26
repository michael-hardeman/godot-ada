--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Node;
with Interfaces;
limited with Godot.Animation;
limited with Godot.AnimationLibrary;
limited with Godot.InputEvent;
limited with Godot.Tween;

package Godot.AnimationMixer is

   type AnimationMixer is new Godot.Node.Node with null record;

   type AnimationCallbackModeProcess is
     (ANIMATION_CALLBACK_MODE_PROCESS_PHYSICS,
      ANIMATION_CALLBACK_MODE_PROCESS_IDLE,
      ANIMATION_CALLBACK_MODE_PROCESS_MANUAL);
   for AnimationCallbackModeProcess use
     (ANIMATION_CALLBACK_MODE_PROCESS_PHYSICS => 0,
      ANIMATION_CALLBACK_MODE_PROCESS_IDLE => 1,
      ANIMATION_CALLBACK_MODE_PROCESS_MANUAL => 2);
   for AnimationCallbackModeProcess'Size use 64;

   type AnimationCallbackModeMethod is
     (ANIMATION_CALLBACK_MODE_METHOD_DEFERRED,
      ANIMATION_CALLBACK_MODE_METHOD_IMMEDIATE);
   for AnimationCallbackModeMethod use
     (ANIMATION_CALLBACK_MODE_METHOD_DEFERRED => 0,
      ANIMATION_CALLBACK_MODE_METHOD_IMMEDIATE => 1);
   for AnimationCallbackModeMethod'Size use 64;

   type AnimationCallbackModeDiscrete is
     (ANIMATION_CALLBACK_MODE_DISCRETE_DOMINANT,
      ANIMATION_CALLBACK_MODE_DISCRETE_RECESSIVE,
      ANIMATION_CALLBACK_MODE_DISCRETE_FORCE_CONTINUOUS);
   for AnimationCallbackModeDiscrete use
     (ANIMATION_CALLBACK_MODE_DISCRETE_DOMINANT => 0,
      ANIMATION_CALLBACK_MODE_DISCRETE_RECESSIVE => 1,
      ANIMATION_CALLBACK_MODE_DISCRETE_FORCE_CONTINUOUS => 2);
   for AnimationCallbackModeDiscrete'Size use 64;

   function Add_Animation_Library
     (Self    : Godot.AnimationMixer.AnimationMixer;
      Name    : Godot.StringName;
      Library : Godot.AnimationLibrary.AnimationLibrary'Class) return Godot.Global_Scope.Error;

   procedure Remove_Animation_Library (Self : Godot.AnimationMixer.AnimationMixer; Name : Godot.StringName);

   procedure Rename_Animation_Library
     (Self    : Godot.AnimationMixer.AnimationMixer;
      Name    : Godot.StringName;
      Newname : Godot.StringName);

   function Has_Animation_Library
     (Self : Godot.AnimationMixer.AnimationMixer;
      Name : Godot.StringName) return Boolean;

   function Get_Animation_Library
     (Self : Godot.AnimationMixer.AnimationMixer;
      Name : Godot.StringName) return Godot.AnimationLibrary.AnimationLibrary'Class;

   function Get_Animation_Library_List (Self : Godot.AnimationMixer.AnimationMixer) return Godot.GArray;

   function Has_Animation (Self : Godot.AnimationMixer.AnimationMixer; Name : Godot.StringName) return Boolean;

   function Get_Animation
     (Self : Godot.AnimationMixer.AnimationMixer;
      Name : Godot.StringName) return Godot.Animation.Animation'Class;

   function Get_Animation_List (Self : Godot.AnimationMixer.AnimationMixer) return Godot.PackedStringArray;

   procedure Set_Active (Self : Godot.AnimationMixer.AnimationMixer; Active : Boolean);

   function Is_Active (Self : Godot.AnimationMixer.AnimationMixer) return Boolean;

   procedure Set_Deterministic (Self : Godot.AnimationMixer.AnimationMixer; Deterministic : Boolean);

   function Is_Deterministic (Self : Godot.AnimationMixer.AnimationMixer) return Boolean;

   procedure Set_Root_Node (Self : Godot.AnimationMixer.AnimationMixer; Path : Godot.NodePath);

   function Get_Root_Node (Self : Godot.AnimationMixer.AnimationMixer) return Godot.NodePath;

   procedure Set_Callback_Mode_Process
     (Self : Godot.AnimationMixer.AnimationMixer;
      Mode : Godot.AnimationMixer.AnimationCallbackModeProcess);

   function Get_Callback_Mode_Process
     (Self : Godot.AnimationMixer.AnimationMixer) return Godot.AnimationMixer.AnimationCallbackModeProcess;

   procedure Set_Callback_Mode_Method
     (Self : Godot.AnimationMixer.AnimationMixer;
      Mode : Godot.AnimationMixer.AnimationCallbackModeMethod);

   function Get_Callback_Mode_Method
     (Self : Godot.AnimationMixer.AnimationMixer) return Godot.AnimationMixer.AnimationCallbackModeMethod;

   procedure Set_Callback_Mode_Discrete
     (Self : Godot.AnimationMixer.AnimationMixer;
      Mode : Godot.AnimationMixer.AnimationCallbackModeDiscrete);

   function Get_Callback_Mode_Discrete
     (Self : Godot.AnimationMixer.AnimationMixer) return Godot.AnimationMixer.AnimationCallbackModeDiscrete;

   procedure Set_Audio_Max_Polyphony (Self : Godot.AnimationMixer.AnimationMixer; Max_Polyphony : Integer);

   function Get_Audio_Max_Polyphony (Self : Godot.AnimationMixer.AnimationMixer) return Integer;

   procedure Set_Root_Motion_Track (Self : Godot.AnimationMixer.AnimationMixer; Path : Godot.NodePath);

   function Get_Root_Motion_Track (Self : Godot.AnimationMixer.AnimationMixer) return Godot.NodePath;

   procedure Set_Root_Motion_Local (Self : Godot.AnimationMixer.AnimationMixer; Enabled : Boolean);

   function Is_Root_Motion_Local (Self : Godot.AnimationMixer.AnimationMixer) return Boolean;

   function Get_Root_Motion_Position (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Vector3;

   function Get_Root_Motion_Rotation (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Quaternion;

   function Get_Root_Motion_Scale (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Vector3;

   function Get_Root_Motion_Position_Accumulator (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Vector3;

   function Get_Root_Motion_Rotation_Accumulator (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Quaternion;

   function Get_Root_Motion_Scale_Accumulator (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Vector3;

   procedure Clear_Caches (Self : Godot.AnimationMixer.AnimationMixer);

   procedure Advance (Self : Godot.AnimationMixer.AnimationMixer; Delta_Value : Long_Float);

   procedure Capture
     (Self       : Godot.AnimationMixer.AnimationMixer;
      Name       : Godot.StringName;
      Duration   : Long_Float;
      Trans_Type : Godot.Tween.TransitionType;
      Ease_Type  : Godot.Tween.EaseType);

   procedure Set_Reset_On_Save_Enabled (Self : Godot.AnimationMixer.AnimationMixer; Enabled : Boolean);

   function Is_Reset_On_Save_Enabled (Self : Godot.AnimationMixer.AnimationMixer) return Boolean;

   function Find_Animation
     (Self            : Godot.AnimationMixer.AnimationMixer;
      Animation_Value : Godot.Animation.Animation'Class) return Godot.StringName;

   function Find_Animation_Library
     (Self            : Godot.AnimationMixer.AnimationMixer;
      Animation_Value : Godot.Animation.Animation'Class) return Godot.StringName;

   --  Make Extended, an Ada type derived from AnimationMixer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationMixer.AnimationMixer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Post_Process_Key_Value :
        access function
          (Self            : in out Extended;
           Animation_Value : Godot.Animation.Animation'Class;
           Track           : Integer;
           Value           : Godot.Variant;
           Object_Id       : Interfaces.Unsigned_64;
           Object_Sub_Idx  : Integer)
          return Godot.Variant := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AnimationMixer;
