--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
with Interfaces;

package Godot.WorkerThreadPool is

   type WorkerThreadPool is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return WorkerThreadPool;

   function Add_Task
     (Self          : Godot.WorkerThreadPool.WorkerThreadPool;
      Action        : Godot.Callable;
      High_Priority : Boolean := False;
      Description   : Godot.GString := "") return Long_Long_Integer;

   function Is_Task_Completed
     (Self    : Godot.WorkerThreadPool.WorkerThreadPool;
      Task_Id : Long_Long_Integer) return Boolean;

   function Wait_For_Task_Completion
     (Self    : Godot.WorkerThreadPool.WorkerThreadPool;
      Task_Id : Long_Long_Integer) return Godot.Global_Scope.Error;

   --  Wait_For_Task_Completion, raising Godot_Error unless the result is OK.
   procedure Wait_For_Task_Completion (Self : Godot.WorkerThreadPool.WorkerThreadPool; Task_Id : Long_Long_Integer);

   function Get_Caller_Task_Id (Self : Godot.WorkerThreadPool.WorkerThreadPool) return Long_Long_Integer;

   function Add_Group_Task
     (Self          : Godot.WorkerThreadPool.WorkerThreadPool;
      Action        : Godot.Callable;
      Elements      : Integer;
      Tasks_Needed  : Integer := -1;
      High_Priority : Boolean := False;
      Description   : Godot.GString := "") return Long_Long_Integer;

   function Is_Group_Task_Completed
     (Self     : Godot.WorkerThreadPool.WorkerThreadPool;
      Group_Id : Long_Long_Integer) return Boolean;

   function Get_Group_Processed_Element_Count
     (Self     : Godot.WorkerThreadPool.WorkerThreadPool;
      Group_Id : Long_Long_Integer) return Interfaces.Unsigned_32;

   procedure Wait_For_Group_Task_Completion
     (Self     : Godot.WorkerThreadPool.WorkerThreadPool;
      Group_Id : Long_Long_Integer);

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
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "WorkerThreadPool", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.WorkerThreadPool;
