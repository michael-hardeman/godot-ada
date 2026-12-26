--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
with Godot.Global_Scope;
limited with Godot.AudioStreamPlayback;

package Godot.AudioStreamWAV is

   type AudioStreamWAV is new Godot.AudioStream.AudioStream with null record;

   type Format is
     (FORMAT_8_BITS,
      FORMAT_16_BITS,
      FORMAT_IMA_ADPCM,
      FORMAT_QOA);
   for Format use
     (FORMAT_8_BITS => 0,
      FORMAT_16_BITS => 1,
      FORMAT_IMA_ADPCM => 2,
      FORMAT_QOA => 3);
   for Format'Size use 64;

   type LoopMode is
     (LOOP_DISABLED,
      LOOP_FORWARD,
      LOOP_PINGPONG,
      LOOP_BACKWARD);
   for LoopMode use
     (LOOP_DISABLED => 0,
      LOOP_FORWARD => 1,
      LOOP_PINGPONG => 2,
      LOOP_BACKWARD => 3);
   for LoopMode'Size use 64;

   --  A new AudioStreamWAV, like AudioStreamWAV.new () in GDScript.
   function Create return AudioStreamWAV'Class;

   function Load_From_Buffer
     (Stream_Data : Godot.PackedByteArray;
      Options     : Godot.Dictionary := Godot.Empty) return Godot.AudioStreamWAV.AudioStreamWAV'Class;

   function Load_From_File
     (Path    : Godot.GString;
      Options : Godot.Dictionary := Godot.Empty) return Godot.AudioStreamWAV.AudioStreamWAV'Class;

   procedure Set_Data (Self : Godot.AudioStreamWAV.AudioStreamWAV; Data : Godot.PackedByteArray);

   function Get_Data (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.PackedByteArray;

   procedure Set_Format (Self : Godot.AudioStreamWAV.AudioStreamWAV; Format_Value : Godot.AudioStreamWAV.Format);

   function Get_Format (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.AudioStreamWAV.Format;

   procedure Set_Loop_Mode (Self : Godot.AudioStreamWAV.AudioStreamWAV; Loop_Mode : Godot.AudioStreamWAV.LoopMode);

   function Get_Loop_Mode (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.AudioStreamWAV.LoopMode;

   procedure Set_Loop_Begin (Self : Godot.AudioStreamWAV.AudioStreamWAV; Loop_Begin : Integer);

   function Get_Loop_Begin (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Integer;

   procedure Set_Loop_End (Self : Godot.AudioStreamWAV.AudioStreamWAV; Loop_End : Integer);

   function Get_Loop_End (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Integer;

   procedure Set_Mix_Rate (Self : Godot.AudioStreamWAV.AudioStreamWAV; Mix_Rate : Integer);

   function Get_Mix_Rate (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Integer;

   procedure Set_Stereo (Self : Godot.AudioStreamWAV.AudioStreamWAV; Stereo : Boolean);

   function Is_Stereo (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Boolean;

   procedure Set_Tags (Self : Godot.AudioStreamWAV.AudioStreamWAV; Tags : Godot.Dictionary);

   function Get_Tags (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.Dictionary;

   function Save_To_Wav
     (Self : Godot.AudioStreamWAV.AudioStreamWAV;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Make Extended, an Ada type derived from AudioStreamWAV, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamWAV.AudioStreamWAV with private;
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

end Godot.AudioStreamWAV;
