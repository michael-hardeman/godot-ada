--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
with Interfaces;

package Godot.UndoRedo is

   type UndoRedo is new Godot.Object.Object with null record;

   type MergeMode is
     (MERGE_DISABLE,
      MERGE_ENDS,
      MERGE_ALL);
   for MergeMode use
     (MERGE_DISABLE => 0,
      MERGE_ENDS => 1,
      MERGE_ALL => 2);
   for MergeMode'Size use 64;

   --  A new UndoRedo, like UndoRedo.new () in GDScript.
   function Create return UndoRedo'Class;

   procedure Create_Action
     (Self              : Godot.UndoRedo.UndoRedo;
      Name              : Godot.GString;
      Merge_Mode        : Godot.UndoRedo.MergeMode := Godot.UndoRedo.MERGE_DISABLE;
      Backward_Undo_Ops : Boolean := False);

   procedure Commit_Action (Self : Godot.UndoRedo.UndoRedo; Execute : Boolean := True);

   function Is_Committing_Action (Self : Godot.UndoRedo.UndoRedo) return Boolean;

   procedure Add_Do_Method (Self : Godot.UndoRedo.UndoRedo; Callable_Value : Godot.Callable);

   procedure Add_Undo_Method (Self : Godot.UndoRedo.UndoRedo; Callable_Value : Godot.Callable);

   procedure Add_Do_Property
     (Self         : Godot.UndoRedo.UndoRedo;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant);

   procedure Add_Undo_Property
     (Self         : Godot.UndoRedo.UndoRedo;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant);

   procedure Add_Do_Reference (Self : Godot.UndoRedo.UndoRedo; Object_Value : Godot.Object.Object'Class);

   procedure Add_Undo_Reference (Self : Godot.UndoRedo.UndoRedo; Object_Value : Godot.Object.Object'Class);

   procedure Start_Force_Keep_In_Merge_Ends (Self : Godot.UndoRedo.UndoRedo);

   procedure End_Force_Keep_In_Merge_Ends (Self : Godot.UndoRedo.UndoRedo);

   function Get_History_Count (Self : Godot.UndoRedo.UndoRedo) return Integer;

   function Get_Current_Action (Self : Godot.UndoRedo.UndoRedo) return Integer;

   function Get_Action_Name (Self : Godot.UndoRedo.UndoRedo; Id : Integer) return Godot.GString;

   procedure Clear_History (Self : Godot.UndoRedo.UndoRedo; Increase_Version : Boolean := True);

   function Get_Current_Action_Name (Self : Godot.UndoRedo.UndoRedo) return Godot.GString;

   function Has_Undo (Self : Godot.UndoRedo.UndoRedo) return Boolean;

   function Has_Redo (Self : Godot.UndoRedo.UndoRedo) return Boolean;

   function Get_Version (Self : Godot.UndoRedo.UndoRedo) return Interfaces.Unsigned_64;

   procedure Set_Max_Steps (Self : Godot.UndoRedo.UndoRedo; Max_Steps : Integer);

   function Get_Max_Steps (Self : Godot.UndoRedo.UndoRedo) return Integer;

   function Redo (Self : Godot.UndoRedo.UndoRedo) return Boolean;

   function Undo (Self : Godot.UndoRedo.UndoRedo) return Boolean;

   --  Make Extended, an Ada type derived from UndoRedo, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.UndoRedo.UndoRedo with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "UndoRedo", Runs_In_Editor, Notification);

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

end Godot.UndoRedo;
