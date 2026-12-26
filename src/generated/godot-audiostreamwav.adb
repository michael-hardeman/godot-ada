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

package body Godot.AudioStreamWAV is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioStreamWAV.AudioStreamWAV do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioStreamWAV'Class is
   begin
      return AudioStreamWAV'Class (Runtime.Construct_Object ("AudioStreamWAV", AudioStreamWAV'Tag));
   end Create;

   Load_From_Buffer_Bind : Runtime.Method_Cache;

   function Load_From_Buffer
     (Stream_Data : Godot.PackedByteArray;
      Options     : Godot.Dictionary := Godot.Empty) return Godot.AudioStreamWAV.AudioStreamWAV'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Load_From_Buffer_Bind, "AudioStreamWAV", "load_from_buffer", 4266838938, System.Null_Address,
         [Stream_Data.Value.Native'Address, Options.Value.Native'Address], Result'Address);
      return Godot.AudioStreamWAV.AudioStreamWAV'Class (Runtime.Wrap (Result, Godot.AudioStreamWAV.AudioStreamWAV'Tag,
         Owned => True));
   end Load_From_Buffer;

   Load_From_File_Bind : Runtime.Method_Cache;

   function Load_From_File
     (Path    : Godot.GString;
      Options : Godot.Dictionary := Godot.Empty) return Godot.AudioStreamWAV.AudioStreamWAV'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Load_From_File_Bind, "AudioStreamWAV", "load_from_file", 4015802384, System.Null_Address,
         [Path.Value.Native'Address, Options.Value.Native'Address], Result'Address);
      return Godot.AudioStreamWAV.AudioStreamWAV'Class (Runtime.Wrap (Result, Godot.AudioStreamWAV.AudioStreamWAV'Tag,
         Owned => True));
   end Load_From_File;

   Set_Data_Bind : Runtime.Method_Cache;

   procedure Set_Data (Self : Godot.AudioStreamWAV.AudioStreamWAV; Data : Godot.PackedByteArray) is
   begin
      Runtime.Call (Set_Data_Bind, "AudioStreamWAV", "set_data", 2971499966, Runtime.Not_Null (Godot.Handle (Self)),
         [Data.Value.Native'Address], System.Null_Address);
   end Set_Data;

   Get_Data_Bind : Runtime.Method_Cache;

   function Get_Data (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Data_Bind, "AudioStreamWAV", "get_data", 2362200018, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Data;

   Set_Format_Bind : Runtime.Method_Cache;

   procedure Set_Format (Self : Godot.AudioStreamWAV.AudioStreamWAV; Format_Value : Godot.AudioStreamWAV.Format) is
      Format_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioStreamWAV.Format'Enum_Rep (Format_Value);
   begin
      Runtime.Call (Set_Format_Bind, "AudioStreamWAV", "set_format", 60648488, Runtime.Not_Null (Godot.Handle (Self)),
         [Format_Value_Argument'Address], System.Null_Address);
   end Set_Format;

   Get_Format_Bind : Runtime.Method_Cache;

   function Get_Format (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.AudioStreamWAV.Format is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Format_Bind, "AudioStreamWAV", "get_format", 3151724922,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioStreamWAV.Format'Enum_Val (Result);
   end Get_Format;

   Set_Loop_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Loop_Mode (Self : Godot.AudioStreamWAV.AudioStreamWAV; Loop_Mode : Godot.AudioStreamWAV.LoopMode) is
      Loop_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.AudioStreamWAV.LoopMode'Enum_Rep (Loop_Mode);
   begin
      Runtime.Call (Set_Loop_Mode_Bind, "AudioStreamWAV", "set_loop_mode", 2444882972,
         Runtime.Not_Null (Godot.Handle (Self)), [Loop_Mode_Argument'Address], System.Null_Address);
   end Set_Loop_Mode;

   Get_Loop_Mode_Bind : Runtime.Method_Cache;

   function Get_Loop_Mode (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.AudioStreamWAV.LoopMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Loop_Mode_Bind, "AudioStreamWAV", "get_loop_mode", 393560655,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioStreamWAV.LoopMode'Enum_Val (Result);
   end Get_Loop_Mode;

   Set_Loop_Begin_Bind : Runtime.Method_Cache;

   procedure Set_Loop_Begin (Self : Godot.AudioStreamWAV.AudioStreamWAV; Loop_Begin : Integer) is
      Loop_Begin_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Loop_Begin);
   begin
      Runtime.Call (Set_Loop_Begin_Bind, "AudioStreamWAV", "set_loop_begin", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Loop_Begin_Argument'Address], System.Null_Address);
   end Set_Loop_Begin;

   Get_Loop_Begin_Bind : Runtime.Method_Cache;

   function Get_Loop_Begin (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Loop_Begin_Bind, "AudioStreamWAV", "get_loop_begin", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Loop_Begin;

   Set_Loop_End_Bind : Runtime.Method_Cache;

   procedure Set_Loop_End (Self : Godot.AudioStreamWAV.AudioStreamWAV; Loop_End : Integer) is
      Loop_End_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Loop_End);
   begin
      Runtime.Call (Set_Loop_End_Bind, "AudioStreamWAV", "set_loop_end", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Loop_End_Argument'Address], System.Null_Address);
   end Set_Loop_End;

   Get_Loop_End_Bind : Runtime.Method_Cache;

   function Get_Loop_End (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Loop_End_Bind, "AudioStreamWAV", "get_loop_end", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Loop_End;

   Set_Mix_Rate_Bind : Runtime.Method_Cache;

   procedure Set_Mix_Rate (Self : Godot.AudioStreamWAV.AudioStreamWAV; Mix_Rate : Integer) is
      Mix_Rate_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mix_Rate);
   begin
      Runtime.Call (Set_Mix_Rate_Bind, "AudioStreamWAV", "set_mix_rate", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Mix_Rate_Argument'Address], System.Null_Address);
   end Set_Mix_Rate;

   Get_Mix_Rate_Bind : Runtime.Method_Cache;

   function Get_Mix_Rate (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mix_Rate_Bind, "AudioStreamWAV", "get_mix_rate", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Mix_Rate;

   Set_Stereo_Bind : Runtime.Method_Cache;

   procedure Set_Stereo (Self : Godot.AudioStreamWAV.AudioStreamWAV; Stereo : Boolean) is
      Stereo_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Stereo);
   begin
      Runtime.Call (Set_Stereo_Bind, "AudioStreamWAV", "set_stereo", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Stereo_Argument'Address], System.Null_Address);
   end Set_Stereo;

   Is_Stereo_Bind : Runtime.Method_Cache;

   function Is_Stereo (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Stereo_Bind, "AudioStreamWAV", "is_stereo", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Stereo;

   Set_Tags_Bind : Runtime.Method_Cache;

   procedure Set_Tags (Self : Godot.AudioStreamWAV.AudioStreamWAV; Tags : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Tags_Bind, "AudioStreamWAV", "set_tags", 4155329257, Runtime.Not_Null (Godot.Handle (Self)),
         [Tags.Value.Native'Address], System.Null_Address);
   end Set_Tags;

   Get_Tags_Bind : Runtime.Method_Cache;

   function Get_Tags (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Tags_Bind, "AudioStreamWAV", "get_tags", 3102165223, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tags;

   Save_To_Wav_Bind : Runtime.Method_Cache;

   function Save_To_Wav
     (Self : Godot.AudioStreamWAV.AudioStreamWAV;
      Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_To_Wav_Bind, "AudioStreamWAV", "save_to_wav", 166001499,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_To_Wav;

   procedure Save_To_Wav (Self : Godot.AudioStreamWAV.AudioStreamWAV; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save_To_Wav (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "AudioStreamWAV.save_to_wav: " & Status_Of_Call'Image;
      end if;
   end Save_To_Wav;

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
         Class := Registry.New_Class (Name, "AudioStreamWAV", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("AudioStreamWAV", Godot.AudioStreamWAV.AudioStreamWAV'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AudioStreamWAV;
