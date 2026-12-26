--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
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
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.UndoRedo.UndoRedo with private;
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

end Godot.UndoRedo;
