--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffectInstance;
with Godot.Callables;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AudioEffect;
with Godot.Virtuals.Resource;

package body Godot.AudioEffectChorus is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectChorus.AudioEffectChorus do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AudioEffectChorus'Class is
   begin
      return AudioEffectChorus'Class (Runtime.Construct_Object ("AudioEffectChorus", AudioEffectChorus'Tag));
   end Create;

   Set_Voice_Count_Bind : Runtime.Method_Cache;

   procedure Set_Voice_Count (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voices : Integer) is
      Voices_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voices);
   begin
      Runtime.Call (Set_Voice_Count_Bind, "AudioEffectChorus", "set_voice_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Voices_Argument'Address], System.Null_Address);
   end Set_Voice_Count;

   Get_Voice_Count_Bind : Runtime.Method_Cache;

   function Get_Voice_Count (Self : Godot.AudioEffectChorus.AudioEffectChorus) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Voice_Count_Bind, "AudioEffectChorus", "get_voice_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Voice_Count;

   Set_Voice_Delay_Ms_Bind : Runtime.Method_Cache;

   procedure Set_Voice_Delay_Ms
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Delay_Ms  : Float) is
      Voice_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voice_Idx);
      Delay_Ms_Argument : aliased constant Long_Float := Long_Float (Delay_Ms);
   begin
      Runtime.Call (Set_Voice_Delay_Ms_Bind, "AudioEffectChorus", "set_voice_delay_ms", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Voice_Idx_Argument'Address, Delay_Ms_Argument'Address],
         System.Null_Address);
   end Set_Voice_Delay_Ms;

   Get_Voice_Delay_Ms_Bind : Runtime.Method_Cache;

   function Get_Voice_Delay_Ms (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float is
      Voice_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voice_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Voice_Delay_Ms_Bind, "AudioEffectChorus", "get_voice_delay_ms", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Voice_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Voice_Delay_Ms;

   Set_Voice_Rate_Hz_Bind : Runtime.Method_Cache;

   procedure Set_Voice_Rate_Hz
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Rate_Hz   : Float) is
      Voice_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voice_Idx);
      Rate_Hz_Argument : aliased constant Long_Float := Long_Float (Rate_Hz);
   begin
      Runtime.Call (Set_Voice_Rate_Hz_Bind, "AudioEffectChorus", "set_voice_rate_hz", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Voice_Idx_Argument'Address, Rate_Hz_Argument'Address],
         System.Null_Address);
   end Set_Voice_Rate_Hz;

   Get_Voice_Rate_Hz_Bind : Runtime.Method_Cache;

   function Get_Voice_Rate_Hz (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float is
      Voice_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voice_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Voice_Rate_Hz_Bind, "AudioEffectChorus", "get_voice_rate_hz", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Voice_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Voice_Rate_Hz;

   Set_Voice_Depth_Ms_Bind : Runtime.Method_Cache;

   procedure Set_Voice_Depth_Ms
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Depth_Ms  : Float) is
      Voice_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voice_Idx);
      Depth_Ms_Argument : aliased constant Long_Float := Long_Float (Depth_Ms);
   begin
      Runtime.Call (Set_Voice_Depth_Ms_Bind, "AudioEffectChorus", "set_voice_depth_ms", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Voice_Idx_Argument'Address, Depth_Ms_Argument'Address],
         System.Null_Address);
   end Set_Voice_Depth_Ms;

   Get_Voice_Depth_Ms_Bind : Runtime.Method_Cache;

   function Get_Voice_Depth_Ms (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float is
      Voice_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voice_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Voice_Depth_Ms_Bind, "AudioEffectChorus", "get_voice_depth_ms", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Voice_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Voice_Depth_Ms;

   Set_Voice_Level_Db_Bind : Runtime.Method_Cache;

   procedure Set_Voice_Level_Db
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Level_Db  : Float) is
      Voice_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voice_Idx);
      Level_Db_Argument : aliased constant Long_Float := Long_Float (Level_Db);
   begin
      Runtime.Call (Set_Voice_Level_Db_Bind, "AudioEffectChorus", "set_voice_level_db", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Voice_Idx_Argument'Address, Level_Db_Argument'Address],
         System.Null_Address);
   end Set_Voice_Level_Db;

   Get_Voice_Level_Db_Bind : Runtime.Method_Cache;

   function Get_Voice_Level_Db (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float is
      Voice_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voice_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Voice_Level_Db_Bind, "AudioEffectChorus", "get_voice_level_db", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Voice_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Voice_Level_Db;

   Set_Voice_Cutoff_Hz_Bind : Runtime.Method_Cache;

   procedure Set_Voice_Cutoff_Hz
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Cutoff_Hz : Float) is
      Voice_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voice_Idx);
      Cutoff_Hz_Argument : aliased constant Long_Float := Long_Float (Cutoff_Hz);
   begin
      Runtime.Call (Set_Voice_Cutoff_Hz_Bind, "AudioEffectChorus", "set_voice_cutoff_hz", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Voice_Idx_Argument'Address, Cutoff_Hz_Argument'Address],
         System.Null_Address);
   end Set_Voice_Cutoff_Hz;

   Get_Voice_Cutoff_Hz_Bind : Runtime.Method_Cache;

   function Get_Voice_Cutoff_Hz (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float is
      Voice_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voice_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Voice_Cutoff_Hz_Bind, "AudioEffectChorus", "get_voice_cutoff_hz", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Voice_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Voice_Cutoff_Hz;

   Set_Voice_Pan_Bind : Runtime.Method_Cache;

   procedure Set_Voice_Pan
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Pan       : Float) is
      Voice_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voice_Idx);
      Pan_Argument : aliased constant Long_Float := Long_Float (Pan);
   begin
      Runtime.Call (Set_Voice_Pan_Bind, "AudioEffectChorus", "set_voice_pan", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Voice_Idx_Argument'Address, Pan_Argument'Address],
         System.Null_Address);
   end Set_Voice_Pan;

   Get_Voice_Pan_Bind : Runtime.Method_Cache;

   function Get_Voice_Pan (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float is
      Voice_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Voice_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Voice_Pan_Bind, "AudioEffectChorus", "get_voice_pan", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Voice_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Voice_Pan;

   Set_Wet_Bind : Runtime.Method_Cache;

   procedure Set_Wet (Self : Godot.AudioEffectChorus.AudioEffectChorus; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Wet_Bind, "AudioEffectChorus", "set_wet", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Wet;

   Get_Wet_Bind : Runtime.Method_Cache;

   function Get_Wet (Self : Godot.AudioEffectChorus.AudioEffectChorus) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Wet_Bind, "AudioEffectChorus", "get_wet", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Wet;

   Set_Dry_Bind : Runtime.Method_Cache;

   procedure Set_Dry (Self : Godot.AudioEffectChorus.AudioEffectChorus; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Dry_Bind, "AudioEffectChorus", "set_dry", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Dry;

   Get_Dry_Bind : Runtime.Method_Cache;

   function Get_Dry (Self : Godot.AudioEffectChorus.AudioEffectChorus) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Dry_Bind, "AudioEffectChorus", "get_dry", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Dry;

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
      Instantiate_Callback :
        access function
          (Self : in out Extended)
          return Godot.AudioEffectInstance.AudioEffectInstance'Class := Instantiate;
      procedure Instantiate_Thunk
        is new Godot.Virtuals.AudioEffect.Instantiate
          (Extended, Instantiate_Callback);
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
         Class := Registry.New_Class (Name, "AudioEffectChorus", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Instantiate /= null then
            Registry.Add_Virtual (Class, "_instantiate", Instantiate_Thunk'Unrestricted_Access);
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
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True, Result => Result);
      end Add_Method;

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

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AudioEffectChorus", Godot.AudioEffectChorus.AudioEffectChorus'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.AudioEffectChorus;
