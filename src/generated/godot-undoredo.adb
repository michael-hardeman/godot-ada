--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.UndoRedo is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.UndoRedo.UndoRedo do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return UndoRedo'Class is
   begin
      return UndoRedo'Class (Runtime.Construct_Object ("UndoRedo", UndoRedo'Tag));
   end Create;

   Create_Action_Bind : Runtime.Method_Cache;

   procedure Create_Action
     (Self              : Godot.UndoRedo.UndoRedo;
      Name              : Godot.GString;
      Merge_Mode        : Godot.UndoRedo.MergeMode := Godot.UndoRedo.MERGE_DISABLE;
      Backward_Undo_Ops : Boolean := False) is
      Merge_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.UndoRedo.MergeMode'Enum_Rep (Merge_Mode);
      Backward_Undo_Ops_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Backward_Undo_Ops);
   begin
      Runtime.Call (Create_Action_Bind, "UndoRedo", "create_action", 3171901514,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Merge_Mode_Argument'Address,
         Backward_Undo_Ops_Argument'Address], System.Null_Address);
   end Create_Action;

   Commit_Action_Bind : Runtime.Method_Cache;

   procedure Commit_Action (Self : Godot.UndoRedo.UndoRedo; Execute : Boolean := True) is
      Execute_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Execute);
   begin
      Runtime.Call (Commit_Action_Bind, "UndoRedo", "commit_action", 3216645846,
         Runtime.Not_Null (Godot.Handle (Self)), [Execute_Argument'Address], System.Null_Address);
   end Commit_Action;

   Is_Committing_Action_Bind : Runtime.Method_Cache;

   function Is_Committing_Action (Self : Godot.UndoRedo.UndoRedo) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Committing_Action_Bind, "UndoRedo", "is_committing_action", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Committing_Action;

   Add_Do_Method_Bind : Runtime.Method_Cache;

   procedure Add_Do_Method (Self : Godot.UndoRedo.UndoRedo; Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Add_Do_Method_Bind, "UndoRedo", "add_do_method", 1611583062,
         Runtime.Not_Null (Godot.Handle (Self)), [Callable_Value.Value.Native'Address], System.Null_Address);
   end Add_Do_Method;

   Add_Undo_Method_Bind : Runtime.Method_Cache;

   procedure Add_Undo_Method (Self : Godot.UndoRedo.UndoRedo; Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Add_Undo_Method_Bind, "UndoRedo", "add_undo_method", 1611583062,
         Runtime.Not_Null (Godot.Handle (Self)), [Callable_Value.Value.Native'Address], System.Null_Address);
   end Add_Undo_Method;

   Add_Do_Property_Bind : Runtime.Method_Cache;

   procedure Add_Do_Property
     (Self         : Godot.UndoRedo.UndoRedo;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Add_Do_Property_Bind, "UndoRedo", "add_do_property", 1017172818,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Property.Value.Native'Address,
         Value.Value.Native'Address], System.Null_Address);
   end Add_Do_Property;

   Add_Undo_Property_Bind : Runtime.Method_Cache;

   procedure Add_Undo_Property
     (Self         : Godot.UndoRedo.UndoRedo;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Add_Undo_Property_Bind, "UndoRedo", "add_undo_property", 1017172818,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Property.Value.Native'Address,
         Value.Value.Native'Address], System.Null_Address);
   end Add_Undo_Property;

   Add_Do_Reference_Bind : Runtime.Method_Cache;

   procedure Add_Do_Reference (Self : Godot.UndoRedo.UndoRedo; Object_Value : Godot.Object.Object'Class) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Add_Do_Reference_Bind, "UndoRedo", "add_do_reference", 3975164845,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address], System.Null_Address);
   end Add_Do_Reference;

   Add_Undo_Reference_Bind : Runtime.Method_Cache;

   procedure Add_Undo_Reference (Self : Godot.UndoRedo.UndoRedo; Object_Value : Godot.Object.Object'Class) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Add_Undo_Reference_Bind, "UndoRedo", "add_undo_reference", 3975164845,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address], System.Null_Address);
   end Add_Undo_Reference;

   Start_Force_Keep_In_Merge_Ends_Bind : Runtime.Method_Cache;

   procedure Start_Force_Keep_In_Merge_Ends (Self : Godot.UndoRedo.UndoRedo) is
   begin
      Runtime.Call (Start_Force_Keep_In_Merge_Ends_Bind, "UndoRedo", "start_force_keep_in_merge_ends", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Start_Force_Keep_In_Merge_Ends;

   End_Force_Keep_In_Merge_Ends_Bind : Runtime.Method_Cache;

   procedure End_Force_Keep_In_Merge_Ends (Self : Godot.UndoRedo.UndoRedo) is
   begin
      Runtime.Call (End_Force_Keep_In_Merge_Ends_Bind, "UndoRedo", "end_force_keep_in_merge_ends", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end End_Force_Keep_In_Merge_Ends;

   Get_History_Count_Bind : Runtime.Method_Cache;

   function Get_History_Count (Self : Godot.UndoRedo.UndoRedo) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_History_Count_Bind, "UndoRedo", "get_history_count", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_History_Count;

   Get_Current_Action_Bind : Runtime.Method_Cache;

   function Get_Current_Action (Self : Godot.UndoRedo.UndoRedo) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Current_Action_Bind, "UndoRedo", "get_current_action", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Current_Action;

   Get_Action_Name_Bind : Runtime.Method_Cache;

   function Get_Action_Name (Self : Godot.UndoRedo.UndoRedo; Id : Integer) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Action_Name_Bind, "UndoRedo", "get_action_name", 990163283,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Action_Name;

   Clear_History_Bind : Runtime.Method_Cache;

   procedure Clear_History (Self : Godot.UndoRedo.UndoRedo; Increase_Version : Boolean := True) is
      Increase_Version_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Increase_Version);
   begin
      Runtime.Call (Clear_History_Bind, "UndoRedo", "clear_history", 3216645846,
         Runtime.Not_Null (Godot.Handle (Self)), [Increase_Version_Argument'Address], System.Null_Address);
   end Clear_History;

   Get_Current_Action_Name_Bind : Runtime.Method_Cache;

   function Get_Current_Action_Name (Self : Godot.UndoRedo.UndoRedo) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Action_Name_Bind, "UndoRedo", "get_current_action_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Action_Name;

   Has_Undo_Bind : Runtime.Method_Cache;

   function Has_Undo (Self : Godot.UndoRedo.UndoRedo) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Undo_Bind, "UndoRedo", "has_undo", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Undo;

   Has_Redo_Bind : Runtime.Method_Cache;

   function Has_Redo (Self : Godot.UndoRedo.UndoRedo) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Redo_Bind, "UndoRedo", "has_redo", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Redo;

   Get_Version_Bind : Runtime.Method_Cache;

   function Get_Version (Self : Godot.UndoRedo.UndoRedo) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Version_Bind, "UndoRedo", "get_version", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Version;

   Set_Max_Steps_Bind : Runtime.Method_Cache;

   procedure Set_Max_Steps (Self : Godot.UndoRedo.UndoRedo; Max_Steps : Integer) is
      Max_Steps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Steps);
   begin
      Runtime.Call (Set_Max_Steps_Bind, "UndoRedo", "set_max_steps", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Steps_Argument'Address], System.Null_Address);
   end Set_Max_Steps;

   Get_Max_Steps_Bind : Runtime.Method_Cache;

   function Get_Max_Steps (Self : Godot.UndoRedo.UndoRedo) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Steps_Bind, "UndoRedo", "get_max_steps", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Steps;

   Redo_Bind : Runtime.Method_Cache;

   function Redo (Self : Godot.UndoRedo.UndoRedo) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Redo_Bind, "UndoRedo", "redo", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Redo;

   Undo_Bind : Runtime.Method_Cache;

   function Undo (Self : Godot.UndoRedo.UndoRedo) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Undo_Bind, "UndoRedo", "undo", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Undo;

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
         Class := Registry.New_Class (Name, "UndoRedo", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("UndoRedo", Godot.UndoRedo.UndoRedo'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.UndoRedo;
