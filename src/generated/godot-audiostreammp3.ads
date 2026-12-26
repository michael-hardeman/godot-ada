--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
limited with Godot.AudioStreamPlayback;

package Godot.AudioStreamMP3 is

   type AudioStreamMP3 is new Godot.AudioStream.AudioStream with null record;

   --  A new AudioStreamMP3, like AudioStreamMP3.new () in GDScript.
   function Create return AudioStreamMP3'Class;

   function Load_From_Buffer (Stream_Data : Godot.PackedByteArray) return Godot.AudioStreamMP3.AudioStreamMP3'Class;

   function Load_From_File (Path : Godot.GString) return Godot.AudioStreamMP3.AudioStreamMP3'Class;

   procedure Set_Data (Self : Godot.AudioStreamMP3.AudioStreamMP3; Data : Godot.PackedByteArray);

   function Get_Data (Self : Godot.AudioStreamMP3.AudioStreamMP3) return Godot.PackedByteArray;

   procedure Set_Loop (Self : Godot.AudioStreamMP3.AudioStreamMP3; Enable : Boolean);

   function Has_Loop (Self : Godot.AudioStreamMP3.AudioStreamMP3) return Boolean;

   procedure Set_Loop_Offset (Self : Godot.AudioStreamMP3.AudioStreamMP3; Seconds : Long_Float);

   function Get_Loop_Offset (Self : Godot.AudioStreamMP3.AudioStreamMP3) return Long_Float;

   procedure Set_Bpm (Self : Godot.AudioStreamMP3.AudioStreamMP3; Bpm : Long_Float);

   function Get_Bpm (Self : Godot.AudioStreamMP3.AudioStreamMP3) return Long_Float;

   procedure Set_Beat_Count (Self : Godot.AudioStreamMP3.AudioStreamMP3; Count : Integer);

   function Get_Beat_Count (Self : Godot.AudioStreamMP3.AudioStreamMP3) return Integer;

   procedure Set_Bar_Beats (Self : Godot.AudioStreamMP3.AudioStreamMP3; Count : Integer);

   function Get_Bar_Beats (Self : Godot.AudioStreamMP3.AudioStreamMP3) return Integer;

   --  Make Extended, an Ada type derived from AudioStreamMP3, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamMP3.AudioStreamMP3 with private;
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

end Godot.AudioStreamMP3;
