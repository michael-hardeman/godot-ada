--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.UndoRedo;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.EditorUndoRedoManager is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorUndoRedoManager.EditorUndoRedoManager do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Create_Action_Bind : Runtime.Method_Cache;

   procedure Create_Action
     (Self              : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Name              : Godot.GString;
      Merge_Mode        : Godot.UndoRedo.MergeMode;
      Custom_Context    : Godot.Object.Object'Class;
      Backward_Undo_Ops : Boolean := False;
      Mark_Unsaved      : Boolean := True) is
      Merge_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.UndoRedo.MergeMode'Enum_Rep (Merge_Mode);
      Custom_Context_Argument : aliased constant System.Address := Godot.Handle (Custom_Context);
      Backward_Undo_Ops_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Backward_Undo_Ops);
      Mark_Unsaved_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Mark_Unsaved);
   begin
      Runtime.Call (Create_Action_Bind, "EditorUndoRedoManager", "create_action", 796197507,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Merge_Mode_Argument'Address,
         Custom_Context_Argument'Address, Backward_Undo_Ops_Argument'Address, Mark_Unsaved_Argument'Address],
         System.Null_Address);
   end Create_Action;

   procedure Create_Action
     (Self              : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Name              : Godot.GString;
      Backward_Undo_Ops : Boolean := False;
      Mark_Unsaved      : Boolean := True) is
      Merge_Mode_Argument : aliased constant Interfaces.Integer_64 := 0;
      Custom_Context_Argument : aliased constant System.Address := System.Null_Address;
      Backward_Undo_Ops_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Backward_Undo_Ops);
      Mark_Unsaved_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Mark_Unsaved);
   begin
      Runtime.Call (Create_Action_Bind, "EditorUndoRedoManager", "create_action", 796197507,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Merge_Mode_Argument'Address,
         Custom_Context_Argument'Address, Backward_Undo_Ops_Argument'Address, Mark_Unsaved_Argument'Address],
         System.Null_Address);
   end Create_Action;

   Commit_Action_Bind : Runtime.Method_Cache;

   procedure Commit_Action (Self : Godot.EditorUndoRedoManager.EditorUndoRedoManager; Execute : Boolean := True) is
      Execute_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Execute);
   begin
      Runtime.Call (Commit_Action_Bind, "EditorUndoRedoManager", "commit_action", 3216645846,
         Runtime.Not_Null (Godot.Handle (Self)), [Execute_Argument'Address], System.Null_Address);
   end Commit_Action;

   Is_Committing_Action_Bind : Runtime.Method_Cache;

   function Is_Committing_Action (Self : Godot.EditorUndoRedoManager.EditorUndoRedoManager) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Committing_Action_Bind, "EditorUndoRedoManager", "is_committing_action", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Committing_Action;

   Force_Fixed_History_Bind : Runtime.Method_Cache;

   procedure Force_Fixed_History (Self : Godot.EditorUndoRedoManager.EditorUndoRedoManager) is
   begin
      Runtime.Call (Force_Fixed_History_Bind, "EditorUndoRedoManager", "force_fixed_history", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Force_Fixed_History;

   Add_Do_Method_Bind : Runtime.Method_Cache;

   procedure Add_Do_Method
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      Variants : constant Godot.Variant_Array := Godot.Variant_Array'[Godot.To_Variant (Object_Value),
         Godot.To_Variant (Method)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Add_Do_Method_Bind, "EditorUndoRedoManager", "add_do_method", 1517810467,
         Runtime.Not_Null (Godot.Handle (Self)), Godot.Addresses (Variants), Result.Value.Native'Address);
   end Add_Do_Method;

   Add_Undo_Method_Bind : Runtime.Method_Cache;

   procedure Add_Undo_Method
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      Variants : constant Godot.Variant_Array := Godot.Variant_Array'[Godot.To_Variant (Object_Value),
         Godot.To_Variant (Method)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Add_Undo_Method_Bind, "EditorUndoRedoManager", "add_undo_method", 1517810467,
         Runtime.Not_Null (Godot.Handle (Self)), Godot.Addresses (Variants), Result.Value.Native'Address);
   end Add_Undo_Method;

   Add_Do_Property_Bind : Runtime.Method_Cache;

   procedure Add_Do_Property
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Add_Do_Property_Bind, "EditorUndoRedoManager", "add_do_property", 1017172818,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Property.Value.Native'Address,
         Value.Value.Native'Address], System.Null_Address);
   end Add_Do_Property;

   Add_Undo_Property_Bind : Runtime.Method_Cache;

   procedure Add_Undo_Property
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Add_Undo_Property_Bind, "EditorUndoRedoManager", "add_undo_property", 1017172818,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Property.Value.Native'Address,
         Value.Value.Native'Address], System.Null_Address);
   end Add_Undo_Property;

   Add_Do_Reference_Bind : Runtime.Method_Cache;

   procedure Add_Do_Reference
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Add_Do_Reference_Bind, "EditorUndoRedoManager", "add_do_reference", 3975164845,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address], System.Null_Address);
   end Add_Do_Reference;

   Add_Undo_Reference_Bind : Runtime.Method_Cache;

   procedure Add_Undo_Reference
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Add_Undo_Reference_Bind, "EditorUndoRedoManager", "add_undo_reference", 3975164845,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address], System.Null_Address);
   end Add_Undo_Reference;

   Get_Object_History_Id_Bind : Runtime.Method_Cache;

   function Get_Object_History_Id
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class) return Integer is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Object_History_Id_Bind, "EditorUndoRedoManager", "get_object_history_id", 1107568780,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Object_History_Id;

   Get_History_Undo_Redo_Bind : Runtime.Method_Cache;

   function Get_History_Undo_Redo
     (Self : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Id   : Integer) return Godot.UndoRedo.UndoRedo'Class is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_History_Undo_Redo_Bind, "EditorUndoRedoManager", "get_history_undo_redo", 2417974513,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Godot.UndoRedo.UndoRedo'Class (Runtime.Wrap (Result, Godot.UndoRedo.UndoRedo'Tag, Owned => False));
   end Get_History_Undo_Redo;

   Clear_History_Bind : Runtime.Method_Cache;

   procedure Clear_History
     (Self             : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Id               : Integer := -99;
      Increase_Version : Boolean := True) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Increase_Version_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Increase_Version);
   begin
      Runtime.Call (Clear_History_Bind, "EditorUndoRedoManager", "clear_history", 2020603371,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Increase_Version_Argument'Address],
         System.Null_Address);
   end Clear_History;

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
         Class := Registry.New_Class (Name, "EditorUndoRedoManager", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("EditorUndoRedoManager", Godot.EditorUndoRedoManager.EditorUndoRedoManager'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.EditorUndoRedoManager;
