--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.InputMap is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.InputMap.InputMap do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return InputMap is
   begin
      return InputMap (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "InputMap"), InputMap'Tag, Owned => False));
   end Singleton;

   function Create return InputMap'Class is
   begin
      return InputMap'Class (Runtime.Construct_Object ("InputMap", InputMap'Tag));
   end Create;

   Has_Action_Bind : Runtime.Method_Cache;

   function Has_Action (Self : Godot.InputMap.InputMap; Action : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Action_Bind, "InputMap", "has_action", 2619796661, Runtime.Not_Null (Godot.Handle (Self)),
         [Action.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Action;

   Get_Actions_Bind : Runtime.Method_Cache;

   function Get_Actions (Self : Godot.InputMap.InputMap) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Actions_Bind, "InputMap", "get_actions", 2915620761, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Actions;

   Add_Action_Bind : Runtime.Method_Cache;

   procedure Add_Action
     (Self     : Godot.InputMap.InputMap;
      Action   : Godot.StringName;
      Deadzone : Float := 0.2) is
      Deadzone_Argument : aliased constant Long_Float := Long_Float (Deadzone);
   begin
      Runtime.Call (Add_Action_Bind, "InputMap", "add_action", 1195233573, Runtime.Not_Null (Godot.Handle (Self)),
         [Action.Value.Native'Address, Deadzone_Argument'Address], System.Null_Address);
   end Add_Action;

   Erase_Action_Bind : Runtime.Method_Cache;

   procedure Erase_Action (Self : Godot.InputMap.InputMap; Action : Godot.StringName) is
   begin
      Runtime.Call (Erase_Action_Bind, "InputMap", "erase_action", 3304788590, Runtime.Not_Null (Godot.Handle (Self)),
         [Action.Value.Native'Address], System.Null_Address);
   end Erase_Action;

   Get_Action_Description_Bind : Runtime.Method_Cache;

   function Get_Action_Description (Self : Godot.InputMap.InputMap; Action : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Action_Description_Bind, "InputMap", "get_action_description", 957595536,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Action_Description;

   Action_Set_Deadzone_Bind : Runtime.Method_Cache;

   procedure Action_Set_Deadzone
     (Self     : Godot.InputMap.InputMap;
      Action   : Godot.StringName;
      Deadzone : Float) is
      Deadzone_Argument : aliased constant Long_Float := Long_Float (Deadzone);
   begin
      Runtime.Call (Action_Set_Deadzone_Bind, "InputMap", "action_set_deadzone", 4135858297,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address, Deadzone_Argument'Address],
         System.Null_Address);
   end Action_Set_Deadzone;

   Action_Get_Deadzone_Bind : Runtime.Method_Cache;

   function Action_Get_Deadzone (Self : Godot.InputMap.InputMap; Action : Godot.StringName) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Action_Get_Deadzone_Bind, "InputMap", "action_get_deadzone", 1391627649,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address], Result'Address);
      return Float (Result);
   end Action_Get_Deadzone;

   Action_Add_Event_Bind : Runtime.Method_Cache;

   procedure Action_Add_Event
     (Self   : Godot.InputMap.InputMap;
      Action : Godot.StringName;
      Event  : Godot.InputEvent.InputEvent'Class) is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
   begin
      Runtime.Call (Action_Add_Event_Bind, "InputMap", "action_add_event", 518302593,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address, Event_Argument'Address],
         System.Null_Address);
   end Action_Add_Event;

   Action_Has_Event_Bind : Runtime.Method_Cache;

   function Action_Has_Event
     (Self   : Godot.InputMap.InputMap;
      Action : Godot.StringName;
      Event  : Godot.InputEvent.InputEvent'Class) return Boolean is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Action_Has_Event_Bind, "InputMap", "action_has_event", 1185871985,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address, Event_Argument'Address], Result'Address);
      return Result /= 0;
   end Action_Has_Event;

   Action_Erase_Event_Bind : Runtime.Method_Cache;

   procedure Action_Erase_Event
     (Self   : Godot.InputMap.InputMap;
      Action : Godot.StringName;
      Event  : Godot.InputEvent.InputEvent'Class) is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
   begin
      Runtime.Call (Action_Erase_Event_Bind, "InputMap", "action_erase_event", 518302593,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address, Event_Argument'Address],
         System.Null_Address);
   end Action_Erase_Event;

   Action_Erase_Events_Bind : Runtime.Method_Cache;

   procedure Action_Erase_Events (Self : Godot.InputMap.InputMap; Action : Godot.StringName) is
   begin
      Runtime.Call (Action_Erase_Events_Bind, "InputMap", "action_erase_events", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address], System.Null_Address);
   end Action_Erase_Events;

   Action_Get_Events_Bind : Runtime.Method_Cache;

   function Action_Get_Events (Self : Godot.InputMap.InputMap; Action : Godot.StringName) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Action_Get_Events_Bind, "InputMap", "action_get_events", 689397652,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Action_Get_Events;

   Event_Is_Action_Bind : Runtime.Method_Cache;

   function Event_Is_Action
     (Self        : Godot.InputMap.InputMap;
      Event       : Godot.InputEvent.InputEvent'Class;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Event_Is_Action_Bind, "InputMap", "event_is_action", 3193353650,
         Runtime.Not_Null (Godot.Handle (Self)), [Event_Argument'Address, Action.Value.Native'Address,
         Exact_Match_Argument'Address], Result'Address);
      return Result /= 0;
   end Event_Is_Action;

   Load_From_Project_Settings_Bind : Runtime.Method_Cache;

   procedure Load_From_Project_Settings (Self : Godot.InputMap.InputMap) is
   begin
      Runtime.Call (Load_From_Project_Settings_Bind, "InputMap", "load_from_project_settings", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Load_From_Project_Settings;

   function Has_Action (Action : Godot.StringName) return Boolean is
   begin
      return Has_Action (Singleton, Action => Action);
   end Has_Action;

   function Get_Actions return Godot.GArray is
   begin
      return Get_Actions (Singleton);
   end Get_Actions;

   procedure Add_Action (Action : Godot.StringName; Deadzone : Float := 0.2) is
   begin
      Add_Action (Singleton, Action => Action, Deadzone => Deadzone);
   end Add_Action;

   procedure Erase_Action (Action : Godot.StringName) is
   begin
      Erase_Action (Singleton, Action => Action);
   end Erase_Action;

   function Get_Action_Description (Action : Godot.StringName) return Godot.GString is
   begin
      return Get_Action_Description (Singleton, Action => Action);
   end Get_Action_Description;

   procedure Action_Set_Deadzone (Action : Godot.StringName; Deadzone : Float) is
   begin
      Action_Set_Deadzone (Singleton, Action => Action, Deadzone => Deadzone);
   end Action_Set_Deadzone;

   function Action_Get_Deadzone (Action : Godot.StringName) return Float is
   begin
      return Action_Get_Deadzone (Singleton, Action => Action);
   end Action_Get_Deadzone;

   procedure Action_Add_Event (Action : Godot.StringName; Event : Godot.InputEvent.InputEvent'Class) is
   begin
      Action_Add_Event (Singleton, Action => Action, Event => Event);
   end Action_Add_Event;

   function Action_Has_Event (Action : Godot.StringName; Event : Godot.InputEvent.InputEvent'Class) return Boolean is
   begin
      return Action_Has_Event (Singleton, Action => Action, Event => Event);
   end Action_Has_Event;

   procedure Action_Erase_Event (Action : Godot.StringName; Event : Godot.InputEvent.InputEvent'Class) is
   begin
      Action_Erase_Event (Singleton, Action => Action, Event => Event);
   end Action_Erase_Event;

   procedure Action_Erase_Events (Action : Godot.StringName) is
   begin
      Action_Erase_Events (Singleton, Action => Action);
   end Action_Erase_Events;

   function Action_Get_Events (Action : Godot.StringName) return Godot.GArray is
   begin
      return Action_Get_Events (Singleton, Action => Action);
   end Action_Get_Events;

   function Event_Is_Action
     (Event       : Godot.InputEvent.InputEvent'Class;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean is
   begin
      return Event_Is_Action (Singleton, Event => Event, Action => Action, Exact_Match => Exact_Match);
   end Event_Is_Action;

   procedure Load_From_Project_Settings is
   begin
      Load_From_Project_Settings (Singleton);
   end Load_From_Project_Settings;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "InputMap", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("InputMap", Godot.InputMap.InputMap'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.InputMap;
