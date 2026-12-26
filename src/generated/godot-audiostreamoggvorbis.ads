--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
limited with Godot.AudioStreamPlayback;
limited with Godot.OggPacketSequence;

package Godot.AudioStreamOggVorbis is

   type AudioStreamOggVorbis is new Godot.AudioStream.AudioStream with null record;

   --  A new AudioStreamOggVorbis, like AudioStreamOggVorbis.new () in GDScript.
   function Create return AudioStreamOggVorbis'Class;

   function Load_From_Buffer
     (Stream_Data : Godot.PackedByteArray) return Godot.AudioStreamOggVorbis.AudioStreamOggVorbis'Class;

   function Load_From_File (Path : Godot.GString) return Godot.AudioStreamOggVorbis.AudioStreamOggVorbis'Class;

   procedure Set_Packet_Sequence
     (Self            : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis;
      Packet_Sequence : Godot.OggPacketSequence.OggPacketSequence'Class);

   function Get_Packet_Sequence
     (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Godot.OggPacketSequence.OggPacketSequence'Class;

   procedure Set_Loop (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis; Enable : Boolean);

   function Has_Loop (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Boolean;

   procedure Set_Loop_Offset (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis; Seconds : Long_Float);

   function Get_Loop_Offset (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Long_Float;

   procedure Set_Bpm (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis; Bpm : Long_Float);

   function Get_Bpm (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Long_Float;

   procedure Set_Beat_Count (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis; Count : Integer);

   function Get_Beat_Count (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Integer;

   procedure Set_Bar_Beats (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis; Count : Integer);

   function Get_Bar_Beats (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Integer;

   procedure Set_Tags (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis; Tags : Godot.Dictionary);

   function Get_Tags (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Godot.Dictionary;

   --  Make Extended, an Ada type derived from AudioStreamOggVorbis, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamOggVorbis.AudioStreamOggVorbis with private;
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

end Godot.AudioStreamOggVorbis;
