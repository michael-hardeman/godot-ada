--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;

package Godot.WorkerThreadPool is

   --  A singleton that allocates some Threads on startup, used to offload tasks to these threads.
   --
   --  The WorkerThreadPool singleton allocates a set of Threads (called worker threads) on project startup and
   --  provides methods for offloading tasks to them. This can be used for simple multithreading without having
   --  to create Threads.
   --  Tasks hold the Callable to be run by the threads. WorkerThreadPool can be used to create regular tasks,
   --  which will be taken by one worker thread, or group tasks, which can be distributed between multiple worker
   --  threads. Group tasks execute the Callable multiple times, which makes them useful for iterating over a lot
   --  of elements, such as the enemies in an arena.
   --  Here's a sample on how to offload an expensive function to worker threads:
   --
   --    var enemies = [] # An array to be filled with enemies.
   --
   --    func process_enemy_ai(enemy_index):
   --        var processed_enemy = enemies[enemy_index]
   --        # Expensive logic...
   --
   --    func _process(delta):
   --        var task_id = WorkerThreadPool.add_group_task(process_enemy_ai, enemies.size())
   --        # Other code...
   --        WorkerThreadPool.wait_for_group_task_completion(task_id)
   --        # Other code that depends on the enemy AI already being processed.
   --
   --  The above code relies on the number of elements in the enemies array remaining constant during the
   --  multithreaded part.
   --  Note: Using this singleton could affect performance negatively if the task being distributed between
   --  threads is not computationally expensive.
   type WorkerThreadPool is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return WorkerThreadPool;

   --  Adds Action as a task to be executed by a worker thread. High_Priority determines if the task has a high
   --  priority or a low priority (default). You can optionally provide a Description to help with debugging.
   --  Returns a task ID that can be used by other methods.
   --  Warning: Every task must be waited for completion using Wait_For_Task_Completion or
   --  Wait_For_Group_Task_Completion at some point so that any allocated resources inside the task can be
   --  cleaned up.
   function Add_Task
     (Self          : Godot.WorkerThreadPool.WorkerThreadPool;
      Action        : Godot.Callable;
      High_Priority : Boolean := False;
      Description   : Godot.GString := "") return Long_Long_Integer;

   --  Returns true if the task with the given ID is completed.
   --  Note: You should only call this method between adding the task and awaiting its completion.
   function Is_Task_Completed
     (Self    : Godot.WorkerThreadPool.WorkerThreadPool;
      Task_Id : Long_Long_Integer) return Boolean;

   --  Pauses the thread that calls this method until the task with the given ID is completed.
   --  Returns @GlobalScope.OK if the task could be successfully awaited.
   --  Returns @GlobalScope.ERR_INVALID_PARAMETER if a task with the passed ID does not exist (maybe because it
   --  was already awaited and disposed of).
   --  Returns @GlobalScope.ERR_BUSY if the call is made from another running task and, due to task scheduling,
   --  there's potential for deadlocking (e.g., the task to await may be at a lower level in the call stack and
   --  therefore can't progress). This is an advanced situation that should only matter when some tasks depend on
   --  others (in the current implementation, the tricky case is a task trying to wait on an older one).
   function Wait_For_Task_Completion
     (Self    : Godot.WorkerThreadPool.WorkerThreadPool;
      Task_Id : Long_Long_Integer) return Godot.Global_Scope.Error;

   --  Wait_For_Task_Completion, raising Godot_Error unless the result is OK.
   procedure Wait_For_Task_Completion (Self : Godot.WorkerThreadPool.WorkerThreadPool; Task_Id : Long_Long_Integer);

   --  Returns the task ID of the current thread calling this method, or -1 if the task is a group task, invalid
   --  or the current thread is not part of the thread pool (e.g. the main thread).
   --  Can be used by a task to get its own task ID, or to determine whether the current code is running inside
   --  the worker thread pool.
   --  Note: Group tasks have their own IDs, so this method will return -1 for group tasks.
   function Get_Caller_Task_Id (Self : Godot.WorkerThreadPool.WorkerThreadPool) return Long_Long_Integer;

   --  Adds Action as a group task to be executed by the worker threads. The Callable will be called a number of
   --  times based on Elements, with the first thread calling it with the value 0 as a parameter, and each
   --  consecutive execution incrementing this value by 1 until it reaches element - 1.
   --  The number of threads the task is distributed to is defined by Tasks_Needed, where the default value -1
   --  means it is distributed to all worker threads. High_Priority determines if the task has a high priority or
   --  a low priority (default). You can optionally provide a Description to help with debugging.
   --  Returns a group task ID that can be used by other methods.
   --  Warning: Every task must be waited for completion using Wait_For_Task_Completion or
   --  Wait_For_Group_Task_Completion at some point so that any allocated resources inside the task can be
   --  cleaned up.
   function Add_Group_Task
     (Self          : Godot.WorkerThreadPool.WorkerThreadPool;
      Action        : Godot.Callable;
      Elements      : Integer;
      Tasks_Needed  : Integer := -1;
      High_Priority : Boolean := False;
      Description   : Godot.GString := "") return Long_Long_Integer;

   --  Returns true if the group task with the given ID is completed.
   --  Note: You should only call this method between adding the group task and awaiting its completion.
   function Is_Group_Task_Completed
     (Self     : Godot.WorkerThreadPool.WorkerThreadPool;
      Group_Id : Long_Long_Integer) return Boolean;

   --  Returns how many times the Callable of the group task with the given ID has already been executed by the
   --  worker threads.
   --  Note: If a thread has started executing the Callable but is yet to finish, it won't be counted.
   function Get_Group_Processed_Element_Count
     (Self     : Godot.WorkerThreadPool.WorkerThreadPool;
      Group_Id : Long_Long_Integer) return Interfaces.Unsigned_32;

   --  Pauses the thread that calls this method until the group task with the given ID is completed.
   procedure Wait_For_Group_Task_Completion
     (Self     : Godot.WorkerThreadPool.WorkerThreadPool;
      Group_Id : Long_Long_Integer);

   --  Returns the task group ID of the current thread calling this method, or -1 if invalid or the current
   --  thread is not part of a task group.
   function Get_Caller_Group_Id (Self : Godot.WorkerThreadPool.WorkerThreadPool) return Long_Long_Integer;

   --  The methods above, called on the Singleton.
   function Add_Task
     (Action        : Godot.Callable;
      High_Priority : Boolean := False;
      Description   : Godot.GString := "") return Long_Long_Integer;
   function Is_Task_Completed (Task_Id : Long_Long_Integer) return Boolean;
   function Wait_For_Task_Completion (Task_Id : Long_Long_Integer) return Godot.Global_Scope.Error;
   procedure Wait_For_Task_Completion (Task_Id : Long_Long_Integer);
   function Get_Caller_Task_Id return Long_Long_Integer;
   function Add_Group_Task
     (Action        : Godot.Callable;
      Elements      : Integer;
      Tasks_Needed  : Integer := -1;
      High_Priority : Boolean := False;
      Description   : Godot.GString := "") return Long_Long_Integer;
   function Is_Group_Task_Completed (Group_Id : Long_Long_Integer) return Boolean;
   function Get_Group_Processed_Element_Count (Group_Id : Long_Long_Integer) return Interfaces.Unsigned_32;
   procedure Wait_For_Group_Task_Completion (Group_Id : Long_Long_Integer);
   function Get_Caller_Group_Id return Long_Long_Integer;

   --  Make Extended, an Ada type derived from WorkerThreadPool, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WorkerThreadPool.WorkerThreadPool with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "WorkerThreadPool", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.WorkerThreadPool;
