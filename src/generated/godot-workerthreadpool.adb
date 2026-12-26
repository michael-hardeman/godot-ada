--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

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
        WorkerThreadPool'Tag, Owned => False));
   end Singleton;

   Add_Task_Bind : Runtime.Method_Cache;

   function Add_Task
     (Self          : Godot.WorkerThreadPool.WorkerThreadPool;
      Action        : Godot.Callable;
      High_Priority : Boolean := False;
      Description   : Godot.GString := "") return Long_Long_Integer is
      High_Priority_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (High_Priority);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Task_Bind, "WorkerThreadPool", "add_task", 3745067146, Runtime.Not_Null (Godot.Handle (Self)),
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
      Runtime.Call (Is_Task_Completed_Bind, "WorkerThreadPool", "is_task_completed", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Task_Id_Argument'Address], Result'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Task_Id_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Wait_For_Task_Completion;

   procedure Wait_For_Task_Completion (Self : Godot.WorkerThreadPool.WorkerThreadPool; Task_Id : Long_Long_Integer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Wait_For_Task_Completion (Self => Self, Task_Id => Task_Id);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WorkerThreadPool.wait_for_task_completion: " & Status_Of_Call'Image;
      end if;
   end Wait_For_Task_Completion;

   Get_Caller_Task_Id_Bind : Runtime.Method_Cache;

   function Get_Caller_Task_Id (Self : Godot.WorkerThreadPool.WorkerThreadPool) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Caller_Task_Id_Bind, "WorkerThreadPool", "get_caller_task_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Caller_Task_Id;

   Add_Group_Task_Bind : Runtime.Method_Cache;

   function Add_Group_Task
     (Self          : Godot.WorkerThreadPool.WorkerThreadPool;
      Action        : Godot.Callable;
      Elements      : Integer;
      Tasks_Needed  : Integer := -1;
      High_Priority : Boolean := False;
      Description   : Godot.GString := "") return Long_Long_Integer is
      Elements_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Elements);
      Tasks_Needed_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tasks_Needed);
      High_Priority_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (High_Priority);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Group_Task_Bind, "WorkerThreadPool", "add_group_task", 1801953219,
         Runtime.Not_Null (Godot.Handle (Self)), [Action.Value.Native'Address, Elements_Argument'Address,
         Tasks_Needed_Argument'Address, High_Priority_Argument'Address, Description.Value.Native'Address],
         Result'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Group_Id_Argument'Address], Result'Address);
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
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Group_Id_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Group_Processed_Element_Count;

   Wait_For_Group_Task_Completion_Bind : Runtime.Method_Cache;

   procedure Wait_For_Group_Task_Completion
     (Self     : Godot.WorkerThreadPool.WorkerThreadPool;
      Group_Id : Long_Long_Integer) is
      Group_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Group_Id);
   begin
      Runtime.Call (Wait_For_Group_Task_Completion_Bind, "WorkerThreadPool", "wait_for_group_task_completion",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Group_Id_Argument'Address], System.Null_Address);
   end Wait_For_Group_Task_Completion;

   Get_Caller_Group_Id_Bind : Runtime.Method_Cache;

   function Get_Caller_Group_Id (Self : Godot.WorkerThreadPool.WorkerThreadPool) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Caller_Group_Id_Bind, "WorkerThreadPool", "get_caller_group_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Caller_Group_Id;

   function Add_Task
     (Action        : Godot.Callable;
      High_Priority : Boolean := False;
      Description   : Godot.GString := "") return Long_Long_Integer is
   begin
      return Add_Task (Singleton, Action => Action, High_Priority => High_Priority, Description => Description);
   end Add_Task;

   function Is_Task_Completed (Task_Id : Long_Long_Integer) return Boolean is
   begin
      return Is_Task_Completed (Singleton, Task_Id => Task_Id);
   end Is_Task_Completed;

   function Wait_For_Task_Completion (Task_Id : Long_Long_Integer) return Godot.Global_Scope.Error is
   begin
      return Wait_For_Task_Completion (Singleton, Task_Id => Task_Id);
   end Wait_For_Task_Completion;

   procedure Wait_For_Task_Completion (Task_Id : Long_Long_Integer) is
   begin
      Wait_For_Task_Completion (Singleton, Task_Id => Task_Id);
   end Wait_For_Task_Completion;

   function Get_Caller_Task_Id return Long_Long_Integer is
   begin
      return Get_Caller_Task_Id (Singleton);
   end Get_Caller_Task_Id;

   function Add_Group_Task
     (Action        : Godot.Callable;
      Elements      : Integer;
      Tasks_Needed  : Integer := -1;
      High_Priority : Boolean := False;
      Description   : Godot.GString := "") return Long_Long_Integer is
   begin
      return Add_Group_Task (Singleton, Action => Action, Elements => Elements, Tasks_Needed => Tasks_Needed,
        High_Priority => High_Priority, Description => Description);
   end Add_Group_Task;

   function Is_Group_Task_Completed (Group_Id : Long_Long_Integer) return Boolean is
   begin
      return Is_Group_Task_Completed (Singleton, Group_Id => Group_Id);
   end Is_Group_Task_Completed;

   function Get_Group_Processed_Element_Count (Group_Id : Long_Long_Integer) return Interfaces.Unsigned_32 is
   begin
      return Get_Group_Processed_Element_Count (Singleton, Group_Id => Group_Id);
   end Get_Group_Processed_Element_Count;

   procedure Wait_For_Group_Task_Completion (Group_Id : Long_Long_Integer) is
   begin
      Wait_For_Group_Task_Completion (Singleton, Group_Id => Group_Id);
   end Wait_For_Group_Task_Completion;

   function Get_Caller_Group_Id return Long_Long_Integer is
   begin
      return Get_Caller_Group_Id (Singleton);
   end Get_Caller_Group_Id;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WorkerThreadPool", Godot.WorkerThreadPool.WorkerThreadPool'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.WorkerThreadPool;
