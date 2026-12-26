--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
limited with Godot.AudioStreamPlayback;

package Godot.AudioStreamPlaylist is

   type AudioStreamPlaylist is new Godot.AudioStream.AudioStream with null record;

   MAX_STREAMS : constant := 64;

   --  A new AudioStreamPlaylist, like AudioStreamPlaylist.new () in GDScript.
   function Create return AudioStreamPlaylist'Class;

   procedure Set_Stream_Count (Self : Godot.AudioStreamPlaylist.AudioStreamPlaylist; Stream_Count : Integer);

   function Get_Stream_Count (Self : Godot.AudioStreamPlaylist.AudioStreamPlaylist) return Integer;

   function Get_Bpm (Self : Godot.AudioStreamPlaylist.AudioStreamPlaylist) return Long_Float;

   procedure Set_List_Stream
     (Self         : Godot.AudioStreamPlaylist.AudioStreamPlaylist;
      Stream_Index : Integer;
      Audio_Stream : Godot.AudioStream.AudioStream'Class);

   function Get_List_Stream
     (Self         : Godot.AudioStreamPlaylist.AudioStreamPlaylist;
      Stream_Index : Integer) return Godot.AudioStream.AudioStream'Class;

   procedure Set_Shuffle (Self : Godot.AudioStreamPlaylist.AudioStreamPlaylist; Shuffle : Boolean);

   function Get_Shuffle (Self : Godot.AudioStreamPlaylist.AudioStreamPlaylist) return Boolean;

   procedure Set_Fade_Time (Self : Godot.AudioStreamPlaylist.AudioStreamPlaylist; Dec : Float);

   function Get_Fade_Time (Self : Godot.AudioStreamPlaylist.AudioStreamPlaylist) return Float;

   procedure Set_Loop (Self : Godot.AudioStreamPlaylist.AudioStreamPlaylist; Loop_Value : Boolean);

   function Has_Loop (Self : Godot.AudioStreamPlaylist.AudioStreamPlaylist) return Boolean;

   --  Make Extended, an Ada type derived from AudioStreamPlaylist, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamPlaylist.AudioStreamPlaylist with private;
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

end Godot.AudioStreamPlaylist;
