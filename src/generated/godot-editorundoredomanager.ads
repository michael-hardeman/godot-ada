--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.UndoRedo;

package Godot.EditorUndoRedoManager is

   --  Manages undo history of scenes opened in the editor.
   --
   --  EditorUndoRedoManager is a manager for UndoRedo objects associated with edited scenes. Each scene has its
   --  own undo history and EditorUndoRedoManager ensures that each action performed in the editor gets
   --  associated with a proper scene. For actions not related to scenes (ProjectSettings edits, external
   --  resources, etc.), a separate global history is used.
   --  The usage is mostly the same as UndoRedo. You create and commit actions and the manager automatically
   --  decides under-the-hood what scenes it belongs to. The scene is deduced based on the first operation in an
   --  action, using the object from the operation. The rules are as follows:
   --  - If the object is a Node, use the currently edited scene;
   --  - If the object is a built-in resource, use the scene from its path;
   --  - If the object is external resource or anything else, use global history.
   --  This guessing can sometimes yield false results, so you can provide a custom context object when creating
   --  an action.
   --  EditorUndoRedoManager is intended to be used by Godot editor plugins. You can obtain it using
   --  EditorPlugin.Get_Undo_Redo. For non-editor uses or plugins that don't need to integrate with the editor's
   --  undo history, use UndoRedo instead.
   --  The manager's API is mostly the same as in UndoRedo, so you can refer to its documentation for more
   --  examples. The main difference is that EditorUndoRedoManager uses object + method name for actions, instead
   --  of Callable.
   type EditorUndoRedoManager is new Godot.Object.Object with null record;

   type SpecialHistory is
      --  Invalid "null" history. It's a special value, not associated with any object.
     (INVALID_HISTORY,
      --  History associated with remote inspector. Used when live editing a running project.
      REMOTE_HISTORY,
      --  Global history not associated with any scene, but with external resources etc.
      GLOBAL_HISTORY);
   for SpecialHistory use
     (INVALID_HISTORY => -99,
      REMOTE_HISTORY => -9,
      GLOBAL_HISTORY => 0);
   for SpecialHistory'Size use 64;

   --  Create a new action. After this is called, do all your calls to Add_Do_Method, Add_Undo_Method,
   --  Add_Do_Property, and Add_Undo_Property, then commit the action with Commit_Action.
   --  The way actions are merged is dictated by the Merge_Mode argument.
   --  If Custom_Context object is provided, it will be used for deducing target history (instead of using the
   --  first operation).
   --  The way undo operation are ordered in actions is dictated by Backward_Undo_Ops. When Backward_Undo_Ops is
   --  false undo option are ordered in the same order they were added. Which means the first operation to be
   --  added will be the first to be undone.
   --  If Mark_Unsaved is false, the action will not mark the history as unsaved. This is useful for example for
   --  actions that change a selection, or a setting that will be saved automatically. Otherwise, this should be
   --  left to true if the action requires saving by the user or if it can cause data loss when left unsaved.
   procedure Create_Action
     (Self              : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Name              : Godot.GString;
      Merge_Mode        : Godot.UndoRedo.MergeMode;
      Custom_Context    : Godot.Object.Object'Class;
      Backward_Undo_Ops : Boolean := False;
      Mark_Unsaved      : Boolean := True);

   --  Create_Action with Custom_Context, Merge_Mode at their defaults.
   procedure Create_Action
     (Self              : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Name              : Godot.GString;
      Backward_Undo_Ops : Boolean := False;
      Mark_Unsaved      : Boolean := True);

   --  Commits the action. If Execute is true (default), all "do" methods/properties are called/set when this
   --  function is called.
   procedure Commit_Action (Self : Godot.EditorUndoRedoManager.EditorUndoRedoManager; Execute : Boolean := True);

   --  Returns true if the EditorUndoRedoManager is currently committing the action, i.e. running its "do" method
   --  or property change (see Commit_Action).
   function Is_Committing_Action (Self : Godot.EditorUndoRedoManager.EditorUndoRedoManager) return Boolean;

   --  Forces the next operation (e.g. Add_Do_Method) to use the action's history rather than guessing it from
   --  the object. This is sometimes needed when a history can't be correctly determined, like for a nested
   --  resource that doesn't have a path yet.
   --  This method should only be used when absolutely necessary, otherwise it might cause invalid history state.
   --  For most of complex cases, the custom_context parameter of Create_Action is sufficient.
   procedure Force_Fixed_History (Self : Godot.EditorUndoRedoManager.EditorUndoRedoManager);

   --  Register a method that will be called when the action is committed (i.e. the "do" action).
   --  If this is the first operation, the Object will be used to deduce target undo history.
   procedure Add_Do_Method
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.Variant_Array := Godot.NO_VARIANTS);

   --  Register a method that will be called when the action is undone (i.e. the "undo" action).
   --  If this is the first operation, the Object will be used to deduce target undo history.
   procedure Add_Undo_Method
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.Variant_Array := Godot.NO_VARIANTS);

   --  Register a property value change for "do".
   --  If this is the first operation, the Object will be used to deduce target undo history.
   procedure Add_Do_Property
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant);

   --  Register a property value change for "undo".
   --  If this is the first operation, the Object will be used to deduce target undo history.
   procedure Add_Undo_Property
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant);

   --  Register a reference for "do" that will be erased if the "do" history is lost. This is useful mostly for
   --  new nodes created for the "do" call. Do not use for resources.
   procedure Add_Do_Reference
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class);

   --  Register a reference for "undo" that will be erased if the "undo" history is lost. This is useful mostly
   --  for nodes removed with the "do" call (not the "undo" call!).
   procedure Add_Undo_Reference
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class);

   --  Returns the history ID deduced from the given Object. It can be used with Get_History_Undo_Redo.
   function Get_Object_History_Id
     (Self         : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Object_Value : Godot.Object.Object'Class) return Integer;

   --  Returns the UndoRedo object associated with the given history Id.
   --  Id above 0 are mapped to the opened scene tabs (but it doesn't match their order). Id of 0 or lower have
   --  special meaning (see SpecialHistory).
   --  Best used with Get_Object_History_Id. This method is only provided in case you need some more advanced
   --  methods of UndoRedo (but keep in mind that directly operating on the UndoRedo object might affect editor's
   --  stability).
   function Get_History_Undo_Redo
     (Self : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Id   : Integer) return Godot.UndoRedo.UndoRedo'Class;

   --  Clears the given undo history. You can clear history for a specific scene, global history, or for all
   --  histories at once (except REMOTE_HISTORY) if Id is INVALID_HISTORY.
   --  If Increase_Version is true, the undo history version will be increased, marking it as unsaved. Useful for
   --  operations that modify the scene, but don't support undo.
   --
   --    var scene_root = EditorInterface.get_edited_scene_root()
   --    var undo_redo = EditorInterface.get_editor_undo_redo()
   --    undo_redo.clear_history(undo_redo.get_object_history_id(scene_root))
   --
   --  Note: If you want to mark an edited scene as unsaved without clearing its history, use
   --  EditorInterface.Mark_Scene_As_Unsaved instead.
   procedure Clear_History
     (Self             : Godot.EditorUndoRedoManager.EditorUndoRedoManager;
      Id               : Integer := -99;
      Increase_Version : Boolean := True);

   --  Make Extended, an Ada type derived from EditorUndoRedoManager, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorUndoRedoManager.EditorUndoRedoManager with private;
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
        (Extended, Name, "EditorUndoRedoManager", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorUndoRedoManager;
