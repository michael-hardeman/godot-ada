--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.UndoRedo;
with Interfaces;
with System;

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


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorUndoRedoManager", Godot.EditorUndoRedoManager.EditorUndoRedoManager'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.EditorUndoRedoManager;
