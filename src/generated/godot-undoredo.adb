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
      return UndoRedo'Class (Runtime.Construct_Object ("UndoRedo", UndoRedo'Tag, Counted => False));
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
      Runtime.Call (Create_Action_Bind, "UndoRedo", "create_action", 3171901514, Godot.Handle (Self),
         [Name.Value.Native'Address, Merge_Mode_Argument'Address, Backward_Undo_Ops_Argument'Address],
         System.Null_Address);
   end Create_Action;

   Commit_Action_Bind : Runtime.Method_Cache;

   procedure Commit_Action (Self : Godot.UndoRedo.UndoRedo; Execute : Boolean := True) is
      Execute_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Execute);
   begin
      Runtime.Call (Commit_Action_Bind, "UndoRedo", "commit_action", 3216645846, Godot.Handle (Self),
         [Execute_Argument'Address], System.Null_Address);
   end Commit_Action;

   Is_Committing_Action_Bind : Runtime.Method_Cache;

   function Is_Committing_Action (Self : Godot.UndoRedo.UndoRedo) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Committing_Action_Bind, "UndoRedo", "is_committing_action", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Committing_Action;

   Add_Do_Method_Bind : Runtime.Method_Cache;

   procedure Add_Do_Method (Self : Godot.UndoRedo.UndoRedo; Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Add_Do_Method_Bind, "UndoRedo", "add_do_method", 1611583062, Godot.Handle (Self),
         [Callable_Value.Value.Native'Address], System.Null_Address);
   end Add_Do_Method;

   Add_Undo_Method_Bind : Runtime.Method_Cache;

   procedure Add_Undo_Method (Self : Godot.UndoRedo.UndoRedo; Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Add_Undo_Method_Bind, "UndoRedo", "add_undo_method", 1611583062, Godot.Handle (Self),
         [Callable_Value.Value.Native'Address], System.Null_Address);
   end Add_Undo_Method;

   Add_Do_Property_Bind : Runtime.Method_Cache;

   procedure Add_Do_Property
     (Self         : Godot.UndoRedo.UndoRedo;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Add_Do_Property_Bind, "UndoRedo", "add_do_property", 1017172818, Godot.Handle (Self),
         [Object_Value_Argument'Address, Property.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Add_Do_Property;

   Add_Undo_Property_Bind : Runtime.Method_Cache;

   procedure Add_Undo_Property
     (Self         : Godot.UndoRedo.UndoRedo;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Add_Undo_Property_Bind, "UndoRedo", "add_undo_property", 1017172818, Godot.Handle (Self),
         [Object_Value_Argument'Address, Property.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Add_Undo_Property;

   Add_Do_Reference_Bind : Runtime.Method_Cache;

   procedure Add_Do_Reference (Self : Godot.UndoRedo.UndoRedo; Object_Value : Godot.Object.Object'Class) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Add_Do_Reference_Bind, "UndoRedo", "add_do_reference", 3975164845, Godot.Handle (Self),
         [Object_Value_Argument'Address], System.Null_Address);
   end Add_Do_Reference;

   Add_Undo_Reference_Bind : Runtime.Method_Cache;

   procedure Add_Undo_Reference (Self : Godot.UndoRedo.UndoRedo; Object_Value : Godot.Object.Object'Class) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Add_Undo_Reference_Bind, "UndoRedo", "add_undo_reference", 3975164845, Godot.Handle (Self),
         [Object_Value_Argument'Address], System.Null_Address);
   end Add_Undo_Reference;

   Start_Force_Keep_In_Merge_Ends_Bind : Runtime.Method_Cache;

   procedure Start_Force_Keep_In_Merge_Ends (Self : Godot.UndoRedo.UndoRedo) is
   begin
      Runtime.Call (Start_Force_Keep_In_Merge_Ends_Bind, "UndoRedo", "start_force_keep_in_merge_ends", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Start_Force_Keep_In_Merge_Ends;

   End_Force_Keep_In_Merge_Ends_Bind : Runtime.Method_Cache;

   procedure End_Force_Keep_In_Merge_Ends (Self : Godot.UndoRedo.UndoRedo) is
   begin
      Runtime.Call (End_Force_Keep_In_Merge_Ends_Bind, "UndoRedo", "end_force_keep_in_merge_ends", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end End_Force_Keep_In_Merge_Ends;

   Get_History_Count_Bind : Runtime.Method_Cache;

   function Get_History_Count (Self : Godot.UndoRedo.UndoRedo) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_History_Count_Bind, "UndoRedo", "get_history_count", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_History_Count;

   Get_Current_Action_Bind : Runtime.Method_Cache;

   function Get_Current_Action (Self : Godot.UndoRedo.UndoRedo) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Current_Action_Bind, "UndoRedo", "get_current_action", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Current_Action;

   Get_Action_Name_Bind : Runtime.Method_Cache;

   function Get_Action_Name (Self : Godot.UndoRedo.UndoRedo; Id : Integer) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Action_Name_Bind, "UndoRedo", "get_action_name", 990163283, Godot.Handle (Self),
         [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Action_Name;

   Clear_History_Bind : Runtime.Method_Cache;

   procedure Clear_History (Self : Godot.UndoRedo.UndoRedo; Increase_Version : Boolean := True) is
      Increase_Version_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Increase_Version);
   begin
      Runtime.Call (Clear_History_Bind, "UndoRedo", "clear_history", 3216645846, Godot.Handle (Self),
         [Increase_Version_Argument'Address], System.Null_Address);
   end Clear_History;

   Get_Current_Action_Name_Bind : Runtime.Method_Cache;

   function Get_Current_Action_Name (Self : Godot.UndoRedo.UndoRedo) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Action_Name_Bind, "UndoRedo", "get_current_action_name", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Action_Name;

   Has_Undo_Bind : Runtime.Method_Cache;

   function Has_Undo (Self : Godot.UndoRedo.UndoRedo) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Undo_Bind, "UndoRedo", "has_undo", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Has_Undo;

   Has_Redo_Bind : Runtime.Method_Cache;

   function Has_Redo (Self : Godot.UndoRedo.UndoRedo) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Redo_Bind, "UndoRedo", "has_redo", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Has_Redo;

   Get_Version_Bind : Runtime.Method_Cache;

   function Get_Version (Self : Godot.UndoRedo.UndoRedo) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Version_Bind, "UndoRedo", "get_version", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Version;

   Set_Max_Steps_Bind : Runtime.Method_Cache;

   procedure Set_Max_Steps (Self : Godot.UndoRedo.UndoRedo; Max_Steps : Integer) is
      Max_Steps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Steps);
   begin
      Runtime.Call (Set_Max_Steps_Bind, "UndoRedo", "set_max_steps", 1286410249, Godot.Handle (Self),
         [Max_Steps_Argument'Address], System.Null_Address);
   end Set_Max_Steps;

   Get_Max_Steps_Bind : Runtime.Method_Cache;

   function Get_Max_Steps (Self : Godot.UndoRedo.UndoRedo) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Steps_Bind, "UndoRedo", "get_max_steps", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Steps;

   Redo_Bind : Runtime.Method_Cache;

   function Redo (Self : Godot.UndoRedo.UndoRedo) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Redo_Bind, "UndoRedo", "redo", 2240911060, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Redo;

   Undo_Bind : Runtime.Method_Cache;

   function Undo (Self : Godot.UndoRedo.UndoRedo) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Undo_Bind, "UndoRedo", "undo", 2240911060, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("UndoRedo", Godot.UndoRedo.UndoRedo'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.UndoRedo;
