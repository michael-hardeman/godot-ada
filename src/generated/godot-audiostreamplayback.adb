--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioSamplePlayback;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AudioStreamPlayback;

package body Godot.AudioStreamPlayback is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioStreamPlayback.AudioStreamPlayback do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioStreamPlayback'Class is
   begin
      return AudioStreamPlayback'Class (Runtime.Construct_Object ("AudioStreamPlayback", AudioStreamPlayback'Tag));
   end Create;

   Set_Sample_Playback_Bind : Runtime.Method_Cache;

   procedure Set_Sample_Playback
     (Self            : Godot.AudioStreamPlayback.AudioStreamPlayback;
      Playback_Sample : Godot.AudioSamplePlayback.AudioSamplePlayback'Class) is
      Playback_Sample_Argument : aliased constant System.Address := Godot.Handle (Playback_Sample);
   begin
      Runtime.Call (Set_Sample_Playback_Bind, "AudioStreamPlayback", "set_sample_playback", 3195455091,
         Runtime.Not_Null (Godot.Handle (Self)), [Playback_Sample_Argument'Address], System.Null_Address);
   end Set_Sample_Playback;

   Get_Sample_Playback_Bind : Runtime.Method_Cache;

   function Get_Sample_Playback
     (Self : Godot.AudioStreamPlayback.AudioStreamPlayback)
     return Godot.AudioSamplePlayback.AudioSamplePlayback'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Sample_Playback_Bind, "AudioStreamPlayback", "get_sample_playback", 3482738536,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioSamplePlayback.AudioSamplePlayback'Class (Runtime.Wrap (Result,
         Godot.AudioSamplePlayback.AudioSamplePlayback'Tag, Owned => True));
   end Get_Sample_Playback;

   Mix_Audio_Bind : Runtime.Method_Cache;

   function Mix_Audio
     (Self       : Godot.AudioStreamPlayback.AudioStreamPlayback;
      Rate_Scale : Float;
      Frames     : Integer) return Godot.PackedVector2Array is
      Rate_Scale_Argument : aliased constant Long_Float := Long_Float (Rate_Scale);
      Frames_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frames);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Mix_Audio_Bind, "AudioStreamPlayback", "mix_audio", 3341291446,
         Runtime.Not_Null (Godot.Handle (Self)), [Rate_Scale_Argument'Address, Frames_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Mix_Audio;

   Start_Bind : Runtime.Method_Cache;

   procedure Start (Self : Godot.AudioStreamPlayback.AudioStreamPlayback; From_Pos : Long_Float := 0.0) is
      From_Pos_Argument : aliased constant Long_Float := From_Pos;
   begin
      Runtime.Call (Start_Bind, "AudioStreamPlayback", "start", 1958160172, Runtime.Not_Null (Godot.Handle (Self)),
         [From_Pos_Argument'Address], System.Null_Address);
   end Start;

   Seek_Bind : Runtime.Method_Cache;

   procedure Seek (Self : Godot.AudioStreamPlayback.AudioStreamPlayback; Time : Long_Float := 0.0) is
      Time_Argument : aliased constant Long_Float := Time;
   begin
      Runtime.Call (Seek_Bind, "AudioStreamPlayback", "seek", 1958160172, Runtime.Not_Null (Godot.Handle (Self)),
         [Time_Argument'Address], System.Null_Address);
   end Seek;

   Stop_Bind : Runtime.Method_Cache;

   procedure Stop (Self : Godot.AudioStreamPlayback.AudioStreamPlayback) is
   begin
      Runtime.Call (Stop_Bind, "AudioStreamPlayback", "stop", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Stop;

   Get_Loop_Count_Bind : Runtime.Method_Cache;

   function Get_Loop_Count (Self : Godot.AudioStreamPlayback.AudioStreamPlayback) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Loop_Count_Bind, "AudioStreamPlayback", "get_loop_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Loop_Count;

   Get_Playback_Position_Bind : Runtime.Method_Cache;

   function Get_Playback_Position (Self : Godot.AudioStreamPlayback.AudioStreamPlayback) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Playback_Position_Bind, "AudioStreamPlayback", "get_playback_position", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Playback_Position;

   Is_Playing_Bind : Runtime.Method_Cache;

   function Is_Playing (Self : Godot.AudioStreamPlayback.AudioStreamPlayback) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Playing_Bind, "AudioStreamPlayback", "is_playing", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Playing;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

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
      Start_Callback :
        access procedure
          (Self     : in out Extended;
           From_Pos : Long_Float) := Start;
      procedure Start_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Start
          (Extended, Start_Callback);
      Stop_Callback :
        access procedure
          (Self : in out Extended) := Stop;
      procedure Stop_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Stop
          (Extended, Stop_Callback);
      Is_Playing_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Playing;
      procedure Is_Playing_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Is_Playing
          (Extended, Is_Playing_Callback);
      Get_Loop_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Loop_Count;
      procedure Get_Loop_Count_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Get_Loop_Count
          (Extended, Get_Loop_Count_Callback);
      Get_Playback_Position_Callback :
        access function
          (Self : in out Extended)
          return Long_Float := Get_Playback_Position;
      procedure Get_Playback_Position_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Get_Playback_Position
          (Extended, Get_Playback_Position_Callback);
      Seek_Callback :
        access procedure
          (Self     : in out Extended;
           Position : Long_Float) := Seek;
      procedure Seek_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Seek
          (Extended, Seek_Callback);
      Mix_Callback :
        access function
          (Self       : in out Extended;
           Buffer     : System.Address;
           Rate_Scale : Float;
           Frames     : Integer)
          return Integer := Mix;
      procedure Mix_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Mix
          (Extended, Mix_Callback);
      Tag_Used_Streams_Callback :
        access procedure
          (Self : in out Extended) := Tag_Used_Streams;
      procedure Tag_Used_Streams_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Tag_Used_Streams
          (Extended, Tag_Used_Streams_Callback);
      Set_Parameter_Callback :
        access procedure
          (Self  : in out Extended;
           Name  : Godot.StringName;
           Value : Godot.Variant) := Set_Parameter;
      procedure Set_Parameter_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Set_Parameter
          (Extended, Set_Parameter_Callback);
      Get_Parameter_Callback :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.Variant := Get_Parameter;
      procedure Get_Parameter_Thunk
        is new Godot.Virtuals.AudioStreamPlayback.Get_Parameter
          (Extended, Get_Parameter_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "AudioStreamPlayback", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Start /= null then
            Registry.Add_Virtual (Class, "_start", Start_Thunk'Unrestricted_Access);
         end if;
         if Stop /= null then
            Registry.Add_Virtual (Class, "_stop", Stop_Thunk'Unrestricted_Access);
         end if;
         if Is_Playing /= null then
            Registry.Add_Virtual (Class, "_is_playing", Is_Playing_Thunk'Unrestricted_Access);
         end if;
         if Get_Loop_Count /= null then
            Registry.Add_Virtual (Class, "_get_loop_count", Get_Loop_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Playback_Position /= null then
            Registry.Add_Virtual (Class, "_get_playback_position", Get_Playback_Position_Thunk'Unrestricted_Access);
         end if;
         if Seek /= null then
            Registry.Add_Virtual (Class, "_seek", Seek_Thunk'Unrestricted_Access);
         end if;
         if Mix /= null then
            Registry.Add_Virtual (Class, "_mix", Mix_Thunk'Unrestricted_Access);
         end if;
         if Tag_Used_Streams /= null then
            Registry.Add_Virtual (Class, "_tag_used_streams", Tag_Used_Streams_Thunk'Unrestricted_Access);
         end if;
         if Set_Parameter /= null then
            Registry.Add_Virtual (Class, "_set_parameter", Set_Parameter_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter /= null then
            Registry.Add_Virtual (Class, "_get_parameter", Get_Parameter_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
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

      package body Typed_Property is

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
         begin
            Add_Property
              (Property, Kind, Get_Thunk'Unrestricted_Access, Set_Thunk'Unrestricted_Access, Hint, Hint_String,
               Usage);
         end Add;

      end Typed_Property;

      package body Function_0 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Call (Self));
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS, Result => Result_Kind);
         end Add;

      end Function_0;

      package body Function_1 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)], Result => Result_Kind);
         end Add;

      end Function_1;

      package body Function_2 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)],
              Result => Result_Kind);
         end Add;

      end Function_2;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add;

      end Procedure_0;

      package body Procedure_1 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)]);
         end Add;

      end Procedure_1;

      package body Procedure_2 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)]);
         end Add;

      end Procedure_2;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AudioStreamPlayback", Godot.AudioStreamPlayback.AudioStreamPlayback'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.AudioStreamPlayback;
