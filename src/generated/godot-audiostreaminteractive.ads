--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
limited with Godot.AudioStreamPlayback;

package Godot.AudioStreamInteractive is

   type AudioStreamInteractive is new Godot.AudioStream.AudioStream with null record;

   CLIP_ANY : constant := -1;

   type TransitionFromTime is
     (TRANSITION_FROM_TIME_IMMEDIATE,
      TRANSITION_FROM_TIME_NEXT_BEAT,
      TRANSITION_FROM_TIME_NEXT_BAR,
      TRANSITION_FROM_TIME_END);
   for TransitionFromTime use
     (TRANSITION_FROM_TIME_IMMEDIATE => 0,
      TRANSITION_FROM_TIME_NEXT_BEAT => 1,
      TRANSITION_FROM_TIME_NEXT_BAR => 2,
      TRANSITION_FROM_TIME_END => 3);
   for TransitionFromTime'Size use 64;

   type TransitionToTime is
     (TRANSITION_TO_TIME_SAME_POSITION,
      TRANSITION_TO_TIME_START,
      TRANSITION_TO_TIME_PREVIOUS_POSITION);
   for TransitionToTime use
     (TRANSITION_TO_TIME_SAME_POSITION => 0,
      TRANSITION_TO_TIME_START => 1,
      TRANSITION_TO_TIME_PREVIOUS_POSITION => 2);
   for TransitionToTime'Size use 64;

   type FadeMode is
     (FADE_DISABLED,
      FADE_IN,
      FADE_OUT,
      FADE_CROSS,
      FADE_AUTOMATIC);
   for FadeMode use
     (FADE_DISABLED => 0,
      FADE_IN => 1,
      FADE_OUT => 2,
      FADE_CROSS => 3,
      FADE_AUTOMATIC => 4);
   for FadeMode'Size use 64;

   type AutoAdvanceMode is
     (AUTO_ADVANCE_DISABLED,
      AUTO_ADVANCE_ENABLED,
      AUTO_ADVANCE_RETURN_TO_HOLD);
   for AutoAdvanceMode use
     (AUTO_ADVANCE_DISABLED => 0,
      AUTO_ADVANCE_ENABLED => 1,
      AUTO_ADVANCE_RETURN_TO_HOLD => 2);
   for AutoAdvanceMode'Size use 64;

   --  A new AudioStreamInteractive, like AudioStreamInteractive.new () in GDScript.
   function Create return AudioStreamInteractive'Class;

   procedure Set_Clip_Count (Self : Godot.AudioStreamInteractive.AudioStreamInteractive; Clip_Count : Integer);

   function Get_Clip_Count (Self : Godot.AudioStreamInteractive.AudioStreamInteractive) return Integer;

   procedure Set_Initial_Clip (Self : Godot.AudioStreamInteractive.AudioStreamInteractive; Clip_Index : Integer);

   function Get_Initial_Clip (Self : Godot.AudioStreamInteractive.AudioStreamInteractive) return Integer;

   procedure Set_Clip_Name
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer;
      Name       : Godot.StringName);

   function Get_Clip_Name
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer) return Godot.StringName;

   procedure Set_Clip_Stream
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer;
      Stream     : Godot.AudioStream.AudioStream'Class);

   function Get_Clip_Stream
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer) return Godot.AudioStream.AudioStream'Class;

   procedure Set_Clip_Auto_Advance
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer;
      Mode       : Godot.AudioStreamInteractive.AutoAdvanceMode);

   function Get_Clip_Auto_Advance
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer) return Godot.AudioStreamInteractive.AutoAdvanceMode;

   procedure Set_Clip_Auto_Advance_Next_Clip
     (Self                   : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index             : Integer;
      Auto_Advance_Next_Clip : Integer);

   function Get_Clip_Auto_Advance_Next_Clip
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer) return Integer;

   procedure Add_Transition
     (Self            : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip       : Integer;
      To_Clip         : Integer;
      From_Time       : Godot.AudioStreamInteractive.TransitionFromTime;
      To_Time         : Godot.AudioStreamInteractive.TransitionToTime;
      Fade_Mode       : Godot.AudioStreamInteractive.FadeMode;
      Fade_Beats      : Float;
      Use_Filler_Clip : Boolean := False;
      Filler_Clip     : Integer := -1;
      Hold_Previous   : Boolean := False);

   function Has_Transition
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Boolean;

   procedure Erase_Transition
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer);

   function Get_Transition_List
     (Self : Godot.AudioStreamInteractive.AudioStreamInteractive) return Godot.PackedInt32Array;

   function Get_Transition_From_Time
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Godot.AudioStreamInteractive.TransitionFromTime;

   function Get_Transition_To_Time
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Godot.AudioStreamInteractive.TransitionToTime;

   function Get_Transition_Fade_Mode
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Godot.AudioStreamInteractive.FadeMode;

   function Get_Transition_Fade_Beats
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Float;

   function Is_Transition_Using_Filler_Clip
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Boolean;

   function Get_Transition_Filler_Clip
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Integer;

   function Is_Transition_Holding_Previous
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Boolean;

   --  Make Extended, an Ada type derived from AudioStreamInteractive, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamInteractive.AudioStreamInteractive with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Instantiate_Playback :
        access function
          (Self : in out Extended)
          return Godot.AudioStreamPlayback.AudioStreamPlayback'Class := null;
      Get_Stream_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Length :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      Is_Monophonic :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Bpm :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      Get_Beat_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Tags :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Get_Parameter_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Has_Loop :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Bar_Beats :
        access function
          (Self : in out Extended)
          return Integer := null;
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

end Godot.AudioStreamInteractive;
