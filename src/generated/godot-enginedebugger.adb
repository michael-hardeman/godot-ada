--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EngineProfiler;
with Godot.Runtime;
with Godot.ScriptLanguage;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.EngineDebugger is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EngineDebugger.EngineDebugger do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return EngineDebugger is
   begin
      return EngineDebugger (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "EngineDebugger"), EngineDebugger'Tag,
        Owned => False));
   end Singleton;

   function Create return EngineDebugger'Class is
   begin
      return EngineDebugger'Class (Runtime.Construct_Object ("EngineDebugger", EngineDebugger'Tag));
   end Create;

   Is_Active_Bind : Runtime.Method_Cache;

   function Is_Active (Self : Godot.EngineDebugger.EngineDebugger) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Active_Bind, "EngineDebugger", "is_active", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Active;

   Register_Profiler_Bind : Runtime.Method_Cache;

   procedure Register_Profiler
     (Self     : Godot.EngineDebugger.EngineDebugger;
      Name     : Godot.StringName;
      Profiler : Godot.EngineProfiler.EngineProfiler'Class) is
      Profiler_Argument : aliased constant System.Address := Godot.Handle (Profiler);
   begin
      Runtime.Call (Register_Profiler_Bind, "EngineDebugger", "register_profiler", 3651669560,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Profiler_Argument'Address],
         System.Null_Address);
   end Register_Profiler;

   Unregister_Profiler_Bind : Runtime.Method_Cache;

   procedure Unregister_Profiler (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) is
   begin
      Runtime.Call (Unregister_Profiler_Bind, "EngineDebugger", "unregister_profiler", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Unregister_Profiler;

   Is_Profiling_Bind : Runtime.Method_Cache;

   function Is_Profiling (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Profiling_Bind, "EngineDebugger", "is_profiling", 2041966384,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Profiling;

   Has_Profiler_Bind : Runtime.Method_Cache;

   function Has_Profiler (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Profiler_Bind, "EngineDebugger", "has_profiler", 2041966384,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Profiler;

   Profiler_Add_Frame_Data_Bind : Runtime.Method_Cache;

   procedure Profiler_Add_Frame_Data
     (Self : Godot.EngineDebugger.EngineDebugger;
      Name : Godot.StringName;
      Data : Godot.GArray) is
   begin
      Runtime.Call (Profiler_Add_Frame_Data_Bind, "EngineDebugger", "profiler_add_frame_data", 1895267858,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Data.Value.Native'Address],
         System.Null_Address);
   end Profiler_Add_Frame_Data;

   Profiler_Enable_Bind : Runtime.Method_Cache;

   procedure Profiler_Enable
     (Self      : Godot.EngineDebugger.EngineDebugger;
      Name      : Godot.StringName;
      Enable    : Boolean;
      Arguments : Godot.GArray := Godot.Empty) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Profiler_Enable_Bind, "EngineDebugger", "profiler_enable", 3192561009,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Enable_Argument'Address,
         Arguments.Value.Native'Address], System.Null_Address);
   end Profiler_Enable;

   Register_Message_Capture_Bind : Runtime.Method_Cache;

   procedure Register_Message_Capture
     (Self           : Godot.EngineDebugger.EngineDebugger;
      Name           : Godot.StringName;
      Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Register_Message_Capture_Bind, "EngineDebugger", "register_message_capture", 1874754934,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Callable_Value.Value.Native'Address],
         System.Null_Address);
   end Register_Message_Capture;

   Unregister_Message_Capture_Bind : Runtime.Method_Cache;

   procedure Unregister_Message_Capture (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) is
   begin
      Runtime.Call (Unregister_Message_Capture_Bind, "EngineDebugger", "unregister_message_capture", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Unregister_Message_Capture;

   Has_Capture_Bind : Runtime.Method_Cache;

   function Has_Capture (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Capture_Bind, "EngineDebugger", "has_capture", 2041966384,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Capture;

   Line_Poll_Bind : Runtime.Method_Cache;

   procedure Line_Poll (Self : Godot.EngineDebugger.EngineDebugger) is
   begin
      Runtime.Call (Line_Poll_Bind, "EngineDebugger", "line_poll", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Line_Poll;

   Send_Message_Bind : Runtime.Method_Cache;

   procedure Send_Message
     (Self    : Godot.EngineDebugger.EngineDebugger;
      Message : Godot.GString;
      Data    : Godot.GArray) is
   begin
      Runtime.Call (Send_Message_Bind, "EngineDebugger", "send_message", 1209351045,
         Runtime.Not_Null (Godot.Handle (Self)), [Message.Value.Native'Address, Data.Value.Native'Address],
         System.Null_Address);
   end Send_Message;

   Debug_Bind : Runtime.Method_Cache;

   procedure Debug
     (Self                : Godot.EngineDebugger.EngineDebugger;
      Can_Continue        : Boolean := True;
      Is_Error_Breakpoint : Boolean := False) is
      Can_Continue_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Can_Continue);
      Is_Error_Breakpoint_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Error_Breakpoint);
   begin
      Runtime.Call (Debug_Bind, "EngineDebugger", "debug", 2751962654, Runtime.Not_Null (Godot.Handle (Self)),
         [Can_Continue_Argument'Address, Is_Error_Breakpoint_Argument'Address], System.Null_Address);
   end Debug;

   Script_Debug_Bind : Runtime.Method_Cache;

   procedure Script_Debug
     (Self                : Godot.EngineDebugger.EngineDebugger;
      Language            : Godot.ScriptLanguage.ScriptLanguage'Class;
      Can_Continue        : Boolean := True;
      Is_Error_Breakpoint : Boolean := False) is
      Language_Argument : aliased constant System.Address := Godot.Handle (Language);
      Can_Continue_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Can_Continue);
      Is_Error_Breakpoint_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Error_Breakpoint);
   begin
      Runtime.Call (Script_Debug_Bind, "EngineDebugger", "script_debug", 2442343672,
         Runtime.Not_Null (Godot.Handle (Self)), [Language_Argument'Address, Can_Continue_Argument'Address,
         Is_Error_Breakpoint_Argument'Address], System.Null_Address);
   end Script_Debug;

   Set_Lines_Left_Bind : Runtime.Method_Cache;

   procedure Set_Lines_Left (Self : Godot.EngineDebugger.EngineDebugger; Lines : Integer) is
      Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Lines);
   begin
      Runtime.Call (Set_Lines_Left_Bind, "EngineDebugger", "set_lines_left", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Lines_Argument'Address], System.Null_Address);
   end Set_Lines_Left;

   Get_Lines_Left_Bind : Runtime.Method_Cache;

   function Get_Lines_Left (Self : Godot.EngineDebugger.EngineDebugger) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Lines_Left_Bind, "EngineDebugger", "get_lines_left", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Lines_Left;

   Set_Depth_Bind : Runtime.Method_Cache;

   procedure Set_Depth (Self : Godot.EngineDebugger.EngineDebugger; Depth : Integer) is
      Depth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Depth);
   begin
      Runtime.Call (Set_Depth_Bind, "EngineDebugger", "set_depth", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Depth_Argument'Address], System.Null_Address);
   end Set_Depth;

   Get_Depth_Bind : Runtime.Method_Cache;

   function Get_Depth (Self : Godot.EngineDebugger.EngineDebugger) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Depth_Bind, "EngineDebugger", "get_depth", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Depth;

   Is_Breakpoint_Bind : Runtime.Method_Cache;

   function Is_Breakpoint
     (Self   : Godot.EngineDebugger.EngineDebugger;
      Line   : Integer;
      Source : Godot.StringName) return Boolean is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Breakpoint_Bind, "EngineDebugger", "is_breakpoint", 921227809,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Source.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Breakpoint;

   Is_Skipping_Breakpoints_Bind : Runtime.Method_Cache;

   function Is_Skipping_Breakpoints (Self : Godot.EngineDebugger.EngineDebugger) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Skipping_Breakpoints_Bind, "EngineDebugger", "is_skipping_breakpoints", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Skipping_Breakpoints;

   Insert_Breakpoint_Bind : Runtime.Method_Cache;

   procedure Insert_Breakpoint
     (Self   : Godot.EngineDebugger.EngineDebugger;
      Line   : Integer;
      Source : Godot.StringName) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
   begin
      Runtime.Call (Insert_Breakpoint_Bind, "EngineDebugger", "insert_breakpoint", 3780747571,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Source.Value.Native'Address],
         System.Null_Address);
   end Insert_Breakpoint;

   Remove_Breakpoint_Bind : Runtime.Method_Cache;

   procedure Remove_Breakpoint
     (Self   : Godot.EngineDebugger.EngineDebugger;
      Line   : Integer;
      Source : Godot.StringName) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
   begin
      Runtime.Call (Remove_Breakpoint_Bind, "EngineDebugger", "remove_breakpoint", 3780747571,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address, Source.Value.Native'Address],
         System.Null_Address);
   end Remove_Breakpoint;

   Clear_Breakpoints_Bind : Runtime.Method_Cache;

   procedure Clear_Breakpoints (Self : Godot.EngineDebugger.EngineDebugger) is
   begin
      Runtime.Call (Clear_Breakpoints_Bind, "EngineDebugger", "clear_breakpoints", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Breakpoints;

   function Is_Active return Boolean is
   begin
      return Is_Active (Singleton);
   end Is_Active;

   procedure Register_Profiler (Name : Godot.StringName; Profiler : Godot.EngineProfiler.EngineProfiler'Class) is
   begin
      Register_Profiler (Singleton, Name => Name, Profiler => Profiler);
   end Register_Profiler;

   procedure Unregister_Profiler (Name : Godot.StringName) is
   begin
      Unregister_Profiler (Singleton, Name => Name);
   end Unregister_Profiler;

   function Is_Profiling (Name : Godot.StringName) return Boolean is
   begin
      return Is_Profiling (Singleton, Name => Name);
   end Is_Profiling;

   function Has_Profiler (Name : Godot.StringName) return Boolean is
   begin
      return Has_Profiler (Singleton, Name => Name);
   end Has_Profiler;

   procedure Profiler_Add_Frame_Data (Name : Godot.StringName; Data : Godot.GArray) is
   begin
      Profiler_Add_Frame_Data (Singleton, Name => Name, Data => Data);
   end Profiler_Add_Frame_Data;

   procedure Profiler_Enable
     (Name      : Godot.StringName;
      Enable    : Boolean;
      Arguments : Godot.GArray := Godot.Empty) is
   begin
      Profiler_Enable (Singleton, Name => Name, Enable => Enable, Arguments => Arguments);
   end Profiler_Enable;

   procedure Register_Message_Capture (Name : Godot.StringName; Callable_Value : Godot.Callable) is
   begin
      Register_Message_Capture (Singleton, Name => Name, Callable_Value => Callable_Value);
   end Register_Message_Capture;

   procedure Unregister_Message_Capture (Name : Godot.StringName) is
   begin
      Unregister_Message_Capture (Singleton, Name => Name);
   end Unregister_Message_Capture;

   function Has_Capture (Name : Godot.StringName) return Boolean is
   begin
      return Has_Capture (Singleton, Name => Name);
   end Has_Capture;

   procedure Line_Poll is
   begin
      Line_Poll (Singleton);
   end Line_Poll;

   procedure Send_Message (Message : Godot.GString; Data : Godot.GArray) is
   begin
      Send_Message (Singleton, Message => Message, Data => Data);
   end Send_Message;

   procedure Debug (Can_Continue : Boolean := True; Is_Error_Breakpoint : Boolean := False) is
   begin
      Debug (Singleton, Can_Continue => Can_Continue, Is_Error_Breakpoint => Is_Error_Breakpoint);
   end Debug;

   procedure Script_Debug
     (Language            : Godot.ScriptLanguage.ScriptLanguage'Class;
      Can_Continue        : Boolean := True;
      Is_Error_Breakpoint : Boolean := False) is
   begin
      Script_Debug (Singleton, Language => Language, Can_Continue => Can_Continue,
        Is_Error_Breakpoint => Is_Error_Breakpoint);
   end Script_Debug;

   procedure Set_Lines_Left (Lines : Integer) is
   begin
      Set_Lines_Left (Singleton, Lines => Lines);
   end Set_Lines_Left;

   function Get_Lines_Left return Integer is
   begin
      return Get_Lines_Left (Singleton);
   end Get_Lines_Left;

   procedure Set_Depth (Depth : Integer) is
   begin
      Set_Depth (Singleton, Depth => Depth);
   end Set_Depth;

   function Get_Depth return Integer is
   begin
      return Get_Depth (Singleton);
   end Get_Depth;

   function Is_Breakpoint (Line : Integer; Source : Godot.StringName) return Boolean is
   begin
      return Is_Breakpoint (Singleton, Line => Line, Source => Source);
   end Is_Breakpoint;

   function Is_Skipping_Breakpoints return Boolean is
   begin
      return Is_Skipping_Breakpoints (Singleton);
   end Is_Skipping_Breakpoints;

   procedure Insert_Breakpoint (Line : Integer; Source : Godot.StringName) is
   begin
      Insert_Breakpoint (Singleton, Line => Line, Source => Source);
   end Insert_Breakpoint;

   procedure Remove_Breakpoint (Line : Integer; Source : Godot.StringName) is
   begin
      Remove_Breakpoint (Singleton, Line => Line, Source => Source);
   end Remove_Breakpoint;

   procedure Clear_Breakpoints is
   begin
      Clear_Breakpoints (Singleton);
   end Clear_Breakpoints;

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
         Class := Registry.New_Class (Name, "EngineDebugger", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("EngineDebugger", Godot.EngineDebugger.EngineDebugger'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.EngineDebugger;
