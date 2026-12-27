--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.Thread is

   --  A unit of execution in a process.
   --
   --  A unit of execution in a process. Can run methods on Objects simultaneously. The use of synchronization
   --  via Mutex or Semaphore is advised if working with shared objects.
   --  Warning: To ensure proper cleanup without crashes or deadlocks, when a Thread's reference count reaches
   --  zero and it is therefore destroyed, the following conditions must be met:
   --  - It must not have any Mutex objects locked.
   --  - It must not be waiting on any Semaphore objects.
   --  - Wait_To_Finish should have been called on it.
   type Thread is new Godot.RefCounted.RefCounted with null record;

   type Priority is
      --  A thread running with lower priority than normally.
     (PRIORITY_LOW,
      --  A thread with a standard priority.
      PRIORITY_NORMAL,
      --  A thread running with higher priority than normally.
      PRIORITY_HIGH);
   for Priority use
     (PRIORITY_LOW => 0,
      PRIORITY_NORMAL => 1,
      PRIORITY_HIGH => 2);
   for Priority'Size use 64;

   --  A new Thread, like Thread.new () in GDScript.
   function Create return Thread'Class;

   --  Starts a new Thread that calls Callable.
   --  If the method takes some arguments, you can pass them using Callable.Bind.
   --  The Priority of the Thread can be changed by passing a value from the Priority enum.
   --  Returns OK on success, or ERR_CANT_CREATE on failure.
   function Start
     (Self           : Godot.Thread.Thread;
      Callable_Value : Godot.Callable;
      Priority_Value : Godot.Thread.Priority := Godot.Thread.PRIORITY_NORMAL) return Godot.Global_Scope.Error;

   --  Start, raising Godot_Error unless the result is OK.
   procedure Start
     (Self           : Godot.Thread.Thread;
      Callable_Value : Godot.Callable;
      Priority_Value : Godot.Thread.Priority := Godot.Thread.PRIORITY_NORMAL);

   --  Returns the current Thread's ID, uniquely identifying it among all threads. If the Thread has not started
   --  running or if Wait_To_Finish has been called, this returns an empty string.
   function Get_Id (Self : Godot.Thread.Thread) return Godot.GString;

   --  Returns true if this Thread has been started. Once started, this will return true until it is joined using
   --  Wait_To_Finish. For checking if a Thread is still executing its task, use Is_Alive.
   function Is_Started (Self : Godot.Thread.Thread) return Boolean;

   --  Returns true if this Thread is currently running the provided function. This is useful for determining if
   --  Wait_To_Finish can be called without blocking the calling thread.
   --  To check if a Thread is joinable, use Is_Started.
   function Is_Alive (Self : Godot.Thread.Thread) return Boolean;

   --  Joins the Thread and waits for it to finish. Returns the output of the Callable passed to Start.
   --  Should either be used when you want to retrieve the value returned from the method called by the Thread or
   --  before freeing the instance that contains the Thread.
   --  To determine if this can be called without blocking the calling thread, check if Is_Alive is false.
   function Wait_To_Finish (Self : Godot.Thread.Thread) return Godot.Variant;

   --  Sets whether the thread safety checks the engine normally performs in methods of certain classes (e.g.,
   --  Node) should happen on the current thread.
   --  The default, for every thread, is that they are enabled (as if called with Enabled being true).
   --  Those checks are conservative. That means that they will only succeed in considering a call thread-safe
   --  (and therefore allow it to happen) if the engine can guarantee such safety.
   --  Because of that, there may be cases where the user may want to disable them (Enabled being false) to make
   --  certain operations allowed again. By doing so, it becomes the user's responsibility to ensure thread
   --  safety (e.g., by using Mutex) for those objects that are otherwise protected by the engine.
   --  Note: This is an advanced usage of the engine. You are advised to use it only if you know what you are
   --  doing and there is no safer way.
   --  Note: This is useful for scripts running on either arbitrary Thread objects or tasks submitted to the
   --  WorkerThreadPool. It doesn't apply to code running during Node group processing, where the checks will be
   --  always performed.
   --  Note: Even in the case of having disabled the checks in a WorkerThreadPool task, there's no need to
   --  re-enable them at the end. The engine will do so.
   procedure Set_Thread_Safety_Checks_Enabled (Enabled : Boolean);

   --  Returns true if the thread this method was called from is the main thread.
   --  Note: This is a static method and isn't associated with a specific Thread object.
   function Is_Main_Thread return Boolean;

   --  Make Extended, an Ada type derived from Thread, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Thread.Thread with private;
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
        (Extended, Name, "Thread", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Thread;
