--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Interfaces;

package Godot.WorkerThreadPool is

   type WorkerThreadPool is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return WorkerThreadPool;

   function Add_Task
     (Self          : Godot.WorkerThreadPool.WorkerThreadPool;
      Action        : Godot.Callable;
      High_Priority : Boolean := False;
      Description   : Godot.GString := +"") return Long_Long_Integer;

   function Is_Task_Completed
     (Self    : Godot.WorkerThreadPool.WorkerThreadPool;
      Task_Id : Long_Long_Integer) return Boolean;

   function Wait_For_Task_Completion
     (Self    : Godot.WorkerThreadPool.WorkerThreadPool;
      Task_Id : Long_Long_Integer) return Godot.Global_Scope.Error;

   function Get_Caller_Task_Id (Self : Godot.WorkerThreadPool.WorkerThreadPool) return Long_Long_Integer;

   function Add_Group_Task
     (Self          : Godot.WorkerThreadPool.WorkerThreadPool;
      Action        : Godot.Callable;
      Elements      : Integer;
      Tasks_Needed  : Integer := -1;
      High_Priority : Boolean := False;
      Description   : Godot.GString := +"") return Long_Long_Integer;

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

   --  Make Extended, an Ada type derived from WorkerThreadPool, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WorkerThreadPool.WorkerThreadPool with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.WorkerThreadPool;
