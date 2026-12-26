--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.WorkerThreadPool is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WorkerThreadPool.WorkerThreadPool do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return WorkerThreadPool is
   begin
      return WorkerThreadPool (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "WorkerThreadPool"),
        WorkerThreadPool'Tag, Counted => False, Owned => False));
   end Singleton;

   Add_Task_Bind : Runtime.Method_Cache;

   function Add_Task
     (Self          : Godot.WorkerThreadPool.WorkerThreadPool;
      Action        : Godot.Callable;
      High_Priority : Boolean := False;
      Description   : Godot.GString := +"") return Long_Long_Integer is
      High_Priority_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (High_Priority);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Task_Bind, "WorkerThreadPool", "add_task", 3745067146, Godot.Handle (Self),
         [Action.Value.Native'Address, High_Priority_Argument'Address, Description.Value.Native'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Add_Task;

   Is_Task_Completed_Bind : Runtime.Method_Cache;

   function Is_Task_Completed
     (Self    : Godot.WorkerThreadPool.WorkerThreadPool;
      Task_Id : Long_Long_Integer) return Boolean is
      Task_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Task_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Task_Completed_Bind, "WorkerThreadPool", "is_task_completed", 1116898809, Godot.Handle (Self),
         [Task_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Task_Completed;

   Wait_For_Task_Completion_Bind : Runtime.Method_Cache;

   function Wait_For_Task_Completion
     (Self    : Godot.WorkerThreadPool.WorkerThreadPool;
      Task_Id : Long_Long_Integer) return Godot.Global_Scope.Error is
      Task_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Task_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Wait_For_Task_Completion_Bind, "WorkerThreadPool", "wait_for_task_completion", 844576869,
         Godot.Handle (Self), [Task_Id_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Wait_For_Task_Completion;

   Get_Caller_Task_Id_Bind : Runtime.Method_Cache;

   function Get_Caller_Task_Id (Self : Godot.WorkerThreadPool.WorkerThreadPool) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Caller_Task_Id_Bind, "WorkerThreadPool", "get_caller_task_id", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Caller_Task_Id;

   Add_Group_Task_Bind : Runtime.Method_Cache;

   function Add_Group_Task
     (Self          : Godot.WorkerThreadPool.WorkerThreadPool;
      Action        : Godot.Callable;
      Elements      : Integer;
      Tasks_Needed  : Integer := -1;
      High_Priority : Boolean := False;
      Description   : Godot.GString := +"") return Long_Long_Integer is
      Elements_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Elements);
      Tasks_Needed_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tasks_Needed);
      High_Priority_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (High_Priority);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Group_Task_Bind, "WorkerThreadPool", "add_group_task", 1801953219, Godot.Handle (Self),
         [Action.Value.Native'Address, Elements_Argument'Address, Tasks_Needed_Argument'Address,
         High_Priority_Argument'Address, Description.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Add_Group_Task;

   Is_Group_Task_Completed_Bind : Runtime.Method_Cache;

   function Is_Group_Task_Completed
     (Self     : Godot.WorkerThreadPool.WorkerThreadPool;
      Group_Id : Long_Long_Integer) return Boolean is
      Group_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Group_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Group_Task_Completed_Bind, "WorkerThreadPool", "is_group_task_completed", 1116898809,
         Godot.Handle (Self), [Group_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Group_Task_Completed;

   Get_Group_Processed_Element_Count_Bind : Runtime.Method_Cache;

   function Get_Group_Processed_Element_Count
     (Self     : Godot.WorkerThreadPool.WorkerThreadPool;
      Group_Id : Long_Long_Integer) return Interfaces.Unsigned_32 is
      Group_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Group_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Group_Processed_Element_Count_Bind, "WorkerThreadPool", "get_group_processed_element_count",
         923996154, Godot.Handle (Self), [Group_Id_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Group_Processed_Element_Count;

   Wait_For_Group_Task_Completion_Bind : Runtime.Method_Cache;

   procedure Wait_For_Group_Task_Completion
     (Self     : Godot.WorkerThreadPool.WorkerThreadPool;
      Group_Id : Long_Long_Integer) is
      Group_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Group_Id);
   begin
      Runtime.Call (Wait_For_Group_Task_Completion_Bind, "WorkerThreadPool", "wait_for_group_task_completion",
         1286410249, Godot.Handle (Self), [Group_Id_Argument'Address], System.Null_Address);
   end Wait_For_Group_Task_Completion;

   Get_Caller_Group_Id_Bind : Runtime.Method_Cache;

   function Get_Caller_Group_Id (Self : Godot.WorkerThreadPool.WorkerThreadPool) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Caller_Group_Id_Bind, "WorkerThreadPool", "get_caller_group_id", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Caller_Group_Id;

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
         Class := Registry.New_Class (Name, "WorkerThreadPool", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WorkerThreadPool", Godot.WorkerThreadPool.WorkerThreadPool'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.WorkerThreadPool;
