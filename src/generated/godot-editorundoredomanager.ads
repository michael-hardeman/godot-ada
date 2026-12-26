--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
limited with Godot.UndoRedo;

package Godot.EditorUndoRedoManager is

   type EditorUndoRedoManager is new Godot.Object.Object with null record;

   type SpecialHistory is
     (INVALID_HISTORY,
      REMOTE_HISTORY,
      GLOBAL_HISTORY);
   for SpecialHistory use
     (INVALID_HISTORY => -99,
      REMOTE_HISTORY => -9,
      GLOBAL_HISTORY => 0);
   for SpecialHistory'Size use 64;

   procedure Create_Action
     (Self              : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Name              : Godot.GString;
      Merge_Mode        : Godot.UndoRedo.MergeMode;
      Custom_Context    : Godot.Object.Object'Class;
      Backward_Undo_Ops : Boolean := False;
      Mark_Unsaved      : Boolean := True);

   procedure Commit_Action (Self : Godot.EditorUndoRedoManager.EditorUndoRedoManager; Execute : Boolean := True);

   function Is_Committing_Action (Self : Godot.EditorUndoRedoManager.EditorUndoRedoManager) return Boolean;

   procedure Force_Fixed_History (Self : Godot.EditorUndoRedoManager.EditorUndoRedoManager);

   procedure Add_Do_Method
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.Variant_Array := Godot.NO_VARIANTS);

   procedure Add_Undo_Method
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.Variant_Array := Godot.NO_VARIANTS);

   procedure Add_Do_Property
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant);

   procedure Add_Undo_Property
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant);

   procedure Add_Do_Reference
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class);

   procedure Add_Undo_Reference
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class);

   function Get_Object_History_Id
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class) return Integer;

   function Get_History_Undo_Redo
     (Self : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Id   : Integer) return Godot.UndoRedo.UndoRedo'Class;

   procedure Clear_History
     (Self             : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Id               : Integer := -99;
      Increase_Version : Boolean := True);

   --  Make Extended, an Ada type derived from EditorUndoRedoManager, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorUndoRedoManager.EditorUndoRedoManager with private;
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

end Godot.EditorUndoRedoManager;
