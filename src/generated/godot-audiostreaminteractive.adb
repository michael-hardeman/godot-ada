--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStreamPlayback;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AudioStream;
with Godot.Virtuals.Resource;

package body Godot.AudioStreamInteractive is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioStreamInteractive.AudioStreamInteractive do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioStreamInteractive'Class is
   begin
      return AudioStreamInteractive'Class (Runtime.Construct_Object ("AudioStreamInteractive",
        AudioStreamInteractive'Tag));
   end Create;

   Set_Clip_Count_Bind : Runtime.Method_Cache;

   procedure Set_Clip_Count (Self : Godot.AudioStreamInteractive.AudioStreamInteractive; Clip_Count : Integer) is
      Clip_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Clip_Count);
   begin
      Runtime.Call (Set_Clip_Count_Bind, "AudioStreamInteractive", "set_clip_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Clip_Count_Argument'Address], System.Null_Address);
   end Set_Clip_Count;

   Get_Clip_Count_Bind : Runtime.Method_Cache;

   function Get_Clip_Count (Self : Godot.AudioStreamInteractive.AudioStreamInteractive) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Clip_Count_Bind, "AudioStreamInteractive", "get_clip_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Clip_Count;

   Set_Initial_Clip_Bind : Runtime.Method_Cache;

   procedure Set_Initial_Clip (Self : Godot.AudioStreamInteractive.AudioStreamInteractive; Clip_Index : Integer) is
      Clip_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Clip_Index);
   begin
      Runtime.Call (Set_Initial_Clip_Bind, "AudioStreamInteractive", "set_initial_clip", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Clip_Index_Argument'Address], System.Null_Address);
   end Set_Initial_Clip;

   Get_Initial_Clip_Bind : Runtime.Method_Cache;

   function Get_Initial_Clip (Self : Godot.AudioStreamInteractive.AudioStreamInteractive) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Initial_Clip_Bind, "AudioStreamInteractive", "get_initial_clip", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Initial_Clip;

   Set_Clip_Name_Bind : Runtime.Method_Cache;

   procedure Set_Clip_Name
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer;
      Name       : Godot.StringName) is
      Clip_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Clip_Index);
   begin
      Runtime.Call (Set_Clip_Name_Bind, "AudioStreamInteractive", "set_clip_name", 3780747571,
         Runtime.Not_Null (Godot.Handle (Self)), [Clip_Index_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Set_Clip_Name;

   Get_Clip_Name_Bind : Runtime.Method_Cache;

   function Get_Clip_Name
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer) return Godot.StringName is
      Clip_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Clip_Index);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Clip_Name_Bind, "AudioStreamInteractive", "get_clip_name", 659327637,
         Runtime.Not_Null (Godot.Handle (Self)), [Clip_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Clip_Name;

   Set_Clip_Stream_Bind : Runtime.Method_Cache;

   procedure Set_Clip_Stream
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer;
      Stream     : Godot.AudioStream.AudioStream'Class) is
      Clip_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Clip_Index);
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
   begin
      Runtime.Call (Set_Clip_Stream_Bind, "AudioStreamInteractive", "set_clip_stream", 111075094,
         Runtime.Not_Null (Godot.Handle (Self)), [Clip_Index_Argument'Address, Stream_Argument'Address],
         System.Null_Address);
   end Set_Clip_Stream;

   Get_Clip_Stream_Bind : Runtime.Method_Cache;

   function Get_Clip_Stream
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer) return Godot.AudioStream.AudioStream'Class is
      Clip_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Clip_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Clip_Stream_Bind, "AudioStreamInteractive", "get_clip_stream", 2739380747,
         Runtime.Not_Null (Godot.Handle (Self)), [Clip_Index_Argument'Address], Result'Address);
      return Godot.AudioStream.AudioStream'Class (Runtime.Wrap (Result, Godot.AudioStream.AudioStream'Tag,
         Owned => True));
   end Get_Clip_Stream;

   Set_Clip_Auto_Advance_Bind : Runtime.Method_Cache;

   procedure Set_Clip_Auto_Advance
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer;
      Mode       : Godot.AudioStreamInteractive.AutoAdvanceMode) is
      Clip_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Clip_Index);
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioStreamInteractive.AutoAdvanceMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Clip_Auto_Advance_Bind, "AudioStreamInteractive", "set_clip_auto_advance", 57217598,
         Runtime.Not_Null (Godot.Handle (Self)), [Clip_Index_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Set_Clip_Auto_Advance;

   Get_Clip_Auto_Advance_Bind : Runtime.Method_Cache;

   function Get_Clip_Auto_Advance
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer) return Godot.AudioStreamInteractive.AutoAdvanceMode is
      Clip_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Clip_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Clip_Auto_Advance_Bind, "AudioStreamInteractive", "get_clip_auto_advance", 1778634807,
         Runtime.Not_Null (Godot.Handle (Self)), [Clip_Index_Argument'Address], Result'Address);
      return Godot.AudioStreamInteractive.AutoAdvanceMode'Enum_Val (Result);
   end Get_Clip_Auto_Advance;

   Set_Clip_Auto_Advance_Next_Clip_Bind : Runtime.Method_Cache;

   procedure Set_Clip_Auto_Advance_Next_Clip
     (Self                   : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index             : Integer;
      Auto_Advance_Next_Clip : Integer) is
      Clip_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Clip_Index);
      Auto_Advance_Next_Clip_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Auto_Advance_Next_Clip);
   begin
      Runtime.Call (Set_Clip_Auto_Advance_Next_Clip_Bind, "AudioStreamInteractive", "set_clip_auto_advance_next_clip",
         3937882851, Runtime.Not_Null (Godot.Handle (Self)), [Clip_Index_Argument'Address,
         Auto_Advance_Next_Clip_Argument'Address], System.Null_Address);
   end Set_Clip_Auto_Advance_Next_Clip;

   Get_Clip_Auto_Advance_Next_Clip_Bind : Runtime.Method_Cache;

   function Get_Clip_Auto_Advance_Next_Clip
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer) return Integer is
      Clip_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Clip_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Clip_Auto_Advance_Next_Clip_Bind, "AudioStreamInteractive", "get_clip_auto_advance_next_clip",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Clip_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Clip_Auto_Advance_Next_Clip;

   Add_Transition_Bind : Runtime.Method_Cache;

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
      Hold_Previous   : Boolean := False) is
      From_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Clip);
      To_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Clip);
      From_Time_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioStreamInteractive.TransitionFromTime'Enum_Rep (From_Time);
      To_Time_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioStreamInteractive.TransitionToTime'Enum_Rep (To_Time);
      Fade_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioStreamInteractive.FadeMode'Enum_Rep (Fade_Mode);
      Fade_Beats_Argument : aliased constant Long_Float := Long_Float (Fade_Beats);
      Use_Filler_Clip_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Filler_Clip);
      Filler_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Filler_Clip);
      Hold_Previous_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hold_Previous);
   begin
      Runtime.Call (Add_Transition_Bind, "AudioStreamInteractive", "add_transition", 1630280552,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Clip_Argument'Address, To_Clip_Argument'Address,
         From_Time_Argument'Address, To_Time_Argument'Address, Fade_Mode_Argument'Address,
         Fade_Beats_Argument'Address, Use_Filler_Clip_Argument'Address, Filler_Clip_Argument'Address,
         Hold_Previous_Argument'Address], System.Null_Address);
   end Add_Transition;

   Has_Transition_Bind : Runtime.Method_Cache;

   function Has_Transition
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Boolean is
      From_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Clip);
      To_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Clip);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Transition_Bind, "AudioStreamInteractive", "has_transition", 2522259332,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Clip_Argument'Address, To_Clip_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Has_Transition;

   Erase_Transition_Bind : Runtime.Method_Cache;

   procedure Erase_Transition
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) is
      From_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Clip);
      To_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Clip);
   begin
      Runtime.Call (Erase_Transition_Bind, "AudioStreamInteractive", "erase_transition", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Clip_Argument'Address, To_Clip_Argument'Address],
         System.Null_Address);
   end Erase_Transition;

   Get_Transition_List_Bind : Runtime.Method_Cache;

   function Get_Transition_List
     (Self : Godot.AudioStreamInteractive.AudioStreamInteractive) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Transition_List_Bind, "AudioStreamInteractive", "get_transition_list", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Transition_List;

   Get_Transition_From_Time_Bind : Runtime.Method_Cache;

   function Get_Transition_From_Time
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Godot.AudioStreamInteractive.TransitionFromTime is
      From_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Clip);
      To_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Clip);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Transition_From_Time_Bind, "AudioStreamInteractive", "get_transition_from_time", 3453338158,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Clip_Argument'Address, To_Clip_Argument'Address],
         Result'Address);
      return Godot.AudioStreamInteractive.TransitionFromTime'Enum_Val (Result);
   end Get_Transition_From_Time;

   Get_Transition_To_Time_Bind : Runtime.Method_Cache;

   function Get_Transition_To_Time
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Godot.AudioStreamInteractive.TransitionToTime is
      From_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Clip);
      To_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Clip);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Transition_To_Time_Bind, "AudioStreamInteractive", "get_transition_to_time", 1369651373,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Clip_Argument'Address, To_Clip_Argument'Address],
         Result'Address);
      return Godot.AudioStreamInteractive.TransitionToTime'Enum_Val (Result);
   end Get_Transition_To_Time;

   Get_Transition_Fade_Mode_Bind : Runtime.Method_Cache;

   function Get_Transition_Fade_Mode
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Godot.AudioStreamInteractive.FadeMode is
      From_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Clip);
      To_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Clip);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Transition_Fade_Mode_Bind, "AudioStreamInteractive", "get_transition_fade_mode", 4065396087,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Clip_Argument'Address, To_Clip_Argument'Address],
         Result'Address);
      return Godot.AudioStreamInteractive.FadeMode'Enum_Val (Result);
   end Get_Transition_Fade_Mode;

   Get_Transition_Fade_Beats_Bind : Runtime.Method_Cache;

   function Get_Transition_Fade_Beats
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Float is
      From_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Clip);
      To_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Clip);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Transition_Fade_Beats_Bind, "AudioStreamInteractive", "get_transition_fade_beats", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Clip_Argument'Address, To_Clip_Argument'Address],
         Result'Address);
      return Float (Result);
   end Get_Transition_Fade_Beats;

   Is_Transition_Using_Filler_Clip_Bind : Runtime.Method_Cache;

   function Is_Transition_Using_Filler_Clip
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Boolean is
      From_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Clip);
      To_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Clip);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Transition_Using_Filler_Clip_Bind, "AudioStreamInteractive", "is_transition_using_filler_clip",
         2522259332, Runtime.Not_Null (Godot.Handle (Self)), [From_Clip_Argument'Address, To_Clip_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Transition_Using_Filler_Clip;

   Get_Transition_Filler_Clip_Bind : Runtime.Method_Cache;

   function Get_Transition_Filler_Clip
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Integer is
      From_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Clip);
      To_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Clip);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Transition_Filler_Clip_Bind, "AudioStreamInteractive", "get_transition_filler_clip",
         3175239445, Runtime.Not_Null (Godot.Handle (Self)), [From_Clip_Argument'Address, To_Clip_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Get_Transition_Filler_Clip;

   Is_Transition_Holding_Previous_Bind : Runtime.Method_Cache;

   function Is_Transition_Holding_Previous
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Boolean is
      From_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Clip);
      To_Clip_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Clip);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Transition_Holding_Previous_Bind, "AudioStreamInteractive", "is_transition_holding_previous",
         2522259332, Runtime.Not_Null (Godot.Handle (Self)), [From_Clip_Argument'Address, To_Clip_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Transition_Holding_Previous;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Instantiate_Playback_Callback :
        access function
          (Self : in out Extended)
          return Godot.AudioStreamPlayback.AudioStreamPlayback'Class := Instantiate_Playback;
      procedure Instantiate_Playback_Thunk
        is new Godot.Virtuals.AudioStream.Instantiate_Playback
          (Extended, Instantiate_Playback_Callback);
      Get_Stream_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Stream_Name;
      procedure Get_Stream_Name_Thunk
        is new Godot.Virtuals.AudioStream.Get_Stream_Name
          (Extended, Get_Stream_Name_Callback);
      Get_Length_Callback :
        access function
          (Self : in out Extended)
          return Long_Float := Get_Length;
      procedure Get_Length_Thunk
        is new Godot.Virtuals.AudioStream.Get_Length
          (Extended, Get_Length_Callback);
      Is_Monophonic_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Monophonic;
      procedure Is_Monophonic_Thunk
        is new Godot.Virtuals.AudioStream.Is_Monophonic
          (Extended, Is_Monophonic_Callback);
      Get_Bpm_Callback :
        access function
          (Self : in out Extended)
          return Long_Float := Get_Bpm;
      procedure Get_Bpm_Thunk
        is new Godot.Virtuals.AudioStream.Get_Bpm
          (Extended, Get_Bpm_Callback);
      Get_Beat_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Beat_Count;
      procedure Get_Beat_Count_Thunk
        is new Godot.Virtuals.AudioStream.Get_Beat_Count
          (Extended, Get_Beat_Count_Callback);
      Get_Tags_Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := Get_Tags;
      procedure Get_Tags_Thunk
        is new Godot.Virtuals.AudioStream.Get_Tags
          (Extended, Get_Tags_Callback);
      Get_Parameter_List_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Parameter_List;
      procedure Get_Parameter_List_Thunk
        is new Godot.Virtuals.AudioStream.Get_Parameter_List
          (Extended, Get_Parameter_List_Callback);
      Has_Loop_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Loop;
      procedure Has_Loop_Thunk
        is new Godot.Virtuals.AudioStream.Has_Loop
          (Extended, Has_Loop_Callback);
      Get_Bar_Beats_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Bar_Beats;
      procedure Get_Bar_Beats_Thunk
        is new Godot.Virtuals.AudioStream.Get_Bar_Beats
          (Extended, Get_Bar_Beats_Callback);
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "AudioStreamInteractive", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Instantiate_Playback /= null then
            Registry.Add_Virtual (Class, "_instantiate_playback", Instantiate_Playback_Thunk'Unrestricted_Access);
         end if;
         if Get_Stream_Name /= null then
            Registry.Add_Virtual (Class, "_get_stream_name", Get_Stream_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Length /= null then
            Registry.Add_Virtual (Class, "_get_length", Get_Length_Thunk'Unrestricted_Access);
         end if;
         if Is_Monophonic /= null then
            Registry.Add_Virtual (Class, "_is_monophonic", Is_Monophonic_Thunk'Unrestricted_Access);
         end if;
         if Get_Bpm /= null then
            Registry.Add_Virtual (Class, "_get_bpm", Get_Bpm_Thunk'Unrestricted_Access);
         end if;
         if Get_Beat_Count /= null then
            Registry.Add_Virtual (Class, "_get_beat_count", Get_Beat_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Tags /= null then
            Registry.Add_Virtual (Class, "_get_tags", Get_Tags_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_List /= null then
            Registry.Add_Virtual (Class, "_get_parameter_list", Get_Parameter_List_Thunk'Unrestricted_Access);
         end if;
         if Has_Loop /= null then
            Registry.Add_Virtual (Class, "_has_loop", Has_Loop_Thunk'Unrestricted_Access);
         end if;
         if Get_Bar_Beats /= null then
            Registry.Add_Virtual (Class, "_get_bar_beats", Get_Bar_Beats_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AudioStreamInteractive", Godot.AudioStreamInteractive.AudioStreamInteractive'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AudioStreamInteractive;
