--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Texture2D;

package Godot.VideoStreamPlayback is

   type VideoStreamPlayback is new Godot.Resource.Resource with null record;

   --  A new VideoStreamPlayback, like VideoStreamPlayback.new () in GDScript.
   function Create return VideoStreamPlayback'Class;

   function Mix_Audio
     (Self       : Godot.VideoStreamPlayback.VideoStreamPlayback;
      Num_Frames : Integer;
      Buffer     : Godot.PackedFloat32Array := Godot.Empty;
      Offset     : Integer := 0) return Integer;

   --  Make Extended, an Ada type derived from VideoStreamPlayback, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Stop :
        access procedure
          (Self : in out Extended) := null;
      Play :
        access procedure
          (Self : in out Extended) := null;
      Is_Playing :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Set_Paused :
        access procedure
          (Self   : in out Extended;
           Paused : Boolean) := null;
      Is_Paused :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Length :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      Get_Playback_Position :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      Seek :
        access procedure
          (Self : in out Extended;
           Time : Long_Float) := null;
      Set_Audio_Track :
        access procedure
          (Self : in out Extended;
           Idx  : Integer) := null;
      Get_Texture :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := null;
      Update :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Get_Channels :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Mix_Rate :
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

end Godot.VideoStreamPlayback;
