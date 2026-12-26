--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AwaitTweener;
with Godot.CallbackTweener;
with Godot.IntervalTweener;
with Godot.MethodTweener;
with Godot.Node;
with Godot.PropertyTweener;
with Godot.Runtime;
with Godot.SubtweenTweener;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.Tween is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Tween.Tween do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Tween'Class is
   begin
      return Tween'Class (Runtime.Construct_Object ("Tween", Tween'Tag));
   end Create;

   Tween_Property_Bind : Runtime.Method_Cache;

   function Tween_Property
     (Self         : Godot.Tween.Tween;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.NodePath;
      Final_Val    : Godot.Variant;
      Duration     : Long_Float) return Godot.PropertyTweener.PropertyTweener'Class is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Duration_Argument : aliased constant Long_Float := Duration;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Tween_Property_Bind, "Tween", "tween_property", 4049770449,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Property.Value.Native'Address,
         Final_Val.Value.Native'Address, Duration_Argument'Address], Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end Tween_Property;

   Tween_Interval_Bind : Runtime.Method_Cache;

   function Tween_Interval
     (Self : Godot.Tween.Tween;
      Time : Long_Float) return Godot.IntervalTweener.IntervalTweener'Class is
      Time_Argument : aliased constant Long_Float := Time;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Tween_Interval_Bind, "Tween", "tween_interval", 413360199, Runtime.Not_Null (Godot.Handle (Self)),
         [Time_Argument'Address], Result'Address);
      return Godot.IntervalTweener.IntervalTweener'Class (Runtime.Wrap (Result,
         Godot.IntervalTweener.IntervalTweener'Tag, Owned => True));
   end Tween_Interval;

   Tween_Callback_Bind : Runtime.Method_Cache;

   function Tween_Callback
     (Self     : Godot.Tween.Tween;
      Callback : Godot.Callable) return Godot.CallbackTweener.CallbackTweener'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Tween_Callback_Bind, "Tween", "tween_callback", 1540176488,
         Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address], Result'Address);
      return Godot.CallbackTweener.CallbackTweener'Class (Runtime.Wrap (Result,
         Godot.CallbackTweener.CallbackTweener'Tag, Owned => True));
   end Tween_Callback;

   Tween_Method_Bind : Runtime.Method_Cache;

   function Tween_Method
     (Self     : Godot.Tween.Tween;
      Method   : Godot.Callable;
      From     : Godot.Variant;
      To       : Godot.Variant;
      Duration : Long_Float) return Godot.MethodTweener.MethodTweener'Class is
      Duration_Argument : aliased constant Long_Float := Duration;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Tween_Method_Bind, "Tween", "tween_method", 2337877153, Runtime.Not_Null (Godot.Handle (Self)),
         [Method.Value.Native'Address, From.Value.Native'Address, To.Value.Native'Address, Duration_Argument'Address],
         Result'Address);
      return Godot.MethodTweener.MethodTweener'Class (Runtime.Wrap (Result, Godot.MethodTweener.MethodTweener'Tag,
         Owned => True));
   end Tween_Method;

   Tween_Subtween_Bind : Runtime.Method_Cache;

   function Tween_Subtween
     (Self     : Godot.Tween.Tween;
      Subtween : Godot.Tween.Tween'Class) return Godot.SubtweenTweener.SubtweenTweener'Class is
      Subtween_Argument : aliased constant System.Address := Godot.Handle (Subtween);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Tween_Subtween_Bind, "Tween", "tween_subtween", 1567358477,
         Runtime.Not_Null (Godot.Handle (Self)), [Subtween_Argument'Address], Result'Address);
      return Godot.SubtweenTweener.SubtweenTweener'Class (Runtime.Wrap (Result,
         Godot.SubtweenTweener.SubtweenTweener'Tag, Owned => True));
   end Tween_Subtween;

   Tween_Await_Bind : Runtime.Method_Cache;

   function Tween_Await
     (Self         : Godot.Tween.Tween;
      Signal_Value : Godot.Signal) return Godot.AwaitTweener.AwaitTweener'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Tween_Await_Bind, "Tween", "tween_await", 2242837462, Runtime.Not_Null (Godot.Handle (Self)),
         [Signal_Value.Value.Native'Address], Result'Address);
      return Godot.AwaitTweener.AwaitTweener'Class (Runtime.Wrap (Result, Godot.AwaitTweener.AwaitTweener'Tag,
         Owned => True));
   end Tween_Await;

   Custom_Step_Bind : Runtime.Method_Cache;

   function Custom_Step (Self : Godot.Tween.Tween; Delta_Value : Long_Float) return Boolean is
      Delta_Value_Argument : aliased constant Long_Float := Delta_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Custom_Step_Bind, "Tween", "custom_step", 330693286, Runtime.Not_Null (Godot.Handle (Self)),
         [Delta_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Custom_Step;

   Stop_Bind : Runtime.Method_Cache;

   procedure Stop (Self : Godot.Tween.Tween) is
   begin
      Runtime.Call (Stop_Bind, "Tween", "stop", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Stop;

   Pause_Bind : Runtime.Method_Cache;

   procedure Pause (Self : Godot.Tween.Tween) is
   begin
      Runtime.Call (Pause_Bind, "Tween", "pause", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Pause;

   Play_Bind : Runtime.Method_Cache;

   procedure Play (Self : Godot.Tween.Tween) is
   begin
      Runtime.Call (Play_Bind, "Tween", "play", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Play;

   Kill_Bind : Runtime.Method_Cache;

   procedure Kill (Self : Godot.Tween.Tween) is
   begin
      Runtime.Call (Kill_Bind, "Tween", "kill", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Kill;

   Get_Total_Elapsed_Time_Bind : Runtime.Method_Cache;

   function Get_Total_Elapsed_Time (Self : Godot.Tween.Tween) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Total_Elapsed_Time_Bind, "Tween", "get_total_elapsed_time", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Total_Elapsed_Time;

   Has_Tweeners_Bind : Runtime.Method_Cache;

   function Has_Tweeners (Self : Godot.Tween.Tween) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Tweeners_Bind, "Tween", "has_tweeners", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Tweeners;

   Is_Running_Bind : Runtime.Method_Cache;

   function Is_Running (Self : Godot.Tween.Tween) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Running_Bind, "Tween", "is_running", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Running;

   Is_Valid_Bind : Runtime.Method_Cache;

   function Is_Valid (Self : Godot.Tween.Tween) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Valid_Bind, "Tween", "is_valid", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid;

   Bind_Node_Bind : Runtime.Method_Cache;

   function Bind_Node (Self : Godot.Tween.Tween; Node_Value : Godot.Node.Node'Class) return Godot.Tween.Tween'Class is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Bind_Node_Bind, "Tween", "bind_node", 2946786331, Runtime.Not_Null (Godot.Handle (Self)),
         [Node_Value_Argument'Address], Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Bind_Node;

   Set_Process_Mode_Bind : Runtime.Method_Cache;

   function Set_Process_Mode
     (Self : Godot.Tween.Tween;
      Mode : Godot.Tween.TweenProcessMode) return Godot.Tween.Tween'Class is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.TweenProcessMode'Enum_Rep (Mode);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Process_Mode_Bind, "Tween", "set_process_mode", 855258840,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Set_Process_Mode;

   Set_Pause_Mode_Bind : Runtime.Method_Cache;

   function Set_Pause_Mode
     (Self : Godot.Tween.Tween;
      Mode : Godot.Tween.TweenPauseMode) return Godot.Tween.Tween'Class is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.TweenPauseMode'Enum_Rep (Mode);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Pause_Mode_Bind, "Tween", "set_pause_mode", 3363368837,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Set_Pause_Mode;

   Set_Ignore_Time_Scale_Bind : Runtime.Method_Cache;

   function Set_Ignore_Time_Scale (Self : Godot.Tween.Tween; Ignore : Boolean := True) return Godot.Tween.Tween'Class is
      Ignore_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Ignore);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Ignore_Time_Scale_Bind, "Tween", "set_ignore_time_scale", 1942052223,
         Runtime.Not_Null (Godot.Handle (Self)), [Ignore_Argument'Address], Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Set_Ignore_Time_Scale;

   Set_Parallel_Bind : Runtime.Method_Cache;

   function Set_Parallel (Self : Godot.Tween.Tween; Parallel_Value : Boolean := True) return Godot.Tween.Tween'Class is
      Parallel_Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Parallel_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Parallel_Bind, "Tween", "set_parallel", 1942052223, Runtime.Not_Null (Godot.Handle (Self)),
         [Parallel_Value_Argument'Address], Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Set_Parallel;

   Set_Loops_Bind : Runtime.Method_Cache;

   function Set_Loops (Self : Godot.Tween.Tween; Loops : Integer := 0) return Godot.Tween.Tween'Class is
      Loops_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Loops);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Loops_Bind, "Tween", "set_loops", 2670836414, Runtime.Not_Null (Godot.Handle (Self)),
         [Loops_Argument'Address], Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Set_Loops;

   Get_Loops_Left_Bind : Runtime.Method_Cache;

   function Get_Loops_Left (Self : Godot.Tween.Tween) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Loops_Left_Bind, "Tween", "get_loops_left", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Loops_Left;

   Set_Speed_Scale_Bind : Runtime.Method_Cache;

   function Set_Speed_Scale (Self : Godot.Tween.Tween; Speed : Float) return Godot.Tween.Tween'Class is
      Speed_Argument : aliased constant Long_Float := Long_Float (Speed);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Speed_Scale_Bind, "Tween", "set_speed_scale", 3961971106,
         Runtime.Not_Null (Godot.Handle (Self)), [Speed_Argument'Address], Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Set_Speed_Scale;

   Set_Trans_Bind : Runtime.Method_Cache;

   function Set_Trans (Self : Godot.Tween.Tween; Trans : Godot.Tween.TransitionType) return Godot.Tween.Tween'Class is
      Trans_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.TransitionType'Enum_Rep (Trans);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Trans_Bind, "Tween", "set_trans", 3965963875, Runtime.Not_Null (Godot.Handle (Self)),
         [Trans_Argument'Address], Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Set_Trans;

   Set_Ease_Bind : Runtime.Method_Cache;

   function Set_Ease (Self : Godot.Tween.Tween; Ease : Godot.Tween.EaseType) return Godot.Tween.Tween'Class is
      Ease_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.EaseType'Enum_Rep (Ease);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Ease_Bind, "Tween", "set_ease", 1208117252, Runtime.Not_Null (Godot.Handle (Self)),
         [Ease_Argument'Address], Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Set_Ease;

   Parallel_Value_Bind : Runtime.Method_Cache;

   function Parallel_Value (Self : Godot.Tween.Tween) return Godot.Tween.Tween'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Parallel_Value_Bind, "Tween", "parallel", 3426978995, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Parallel_Value;

   Chain_Bind : Runtime.Method_Cache;

   function Chain (Self : Godot.Tween.Tween) return Godot.Tween.Tween'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Chain_Bind, "Tween", "chain", 3426978995, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Tween.Tween'Class (Runtime.Wrap (Result, Godot.Tween.Tween'Tag, Owned => True));
   end Chain;

   Interpolate_Value_Bind : Runtime.Method_Cache;

   function Interpolate_Value
     (Initial_Value : Godot.Variant;
      Delta_Value   : Godot.Variant;
      Elapsed_Time  : Long_Float;
      Duration      : Long_Float;
      Trans_Type    : Godot.Tween.TransitionType;
      Ease_Type     : Godot.Tween.EaseType) return Godot.Variant is
      Elapsed_Time_Argument : aliased constant Long_Float := Elapsed_Time;
      Duration_Argument : aliased constant Long_Float := Duration;
      Trans_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.TransitionType'Enum_Rep (Trans_Type);
      Ease_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.EaseType'Enum_Rep (Ease_Type);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Interpolate_Value_Bind, "Tween", "interpolate_value", 3452526450, System.Null_Address,
         [Initial_Value.Value.Native'Address, Delta_Value.Value.Native'Address, Elapsed_Time_Argument'Address,
         Duration_Argument'Address, Trans_Type_Argument'Address, Ease_Type_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Interpolate_Value;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "Tween", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("Tween", Godot.Tween.Tween'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Tween;
