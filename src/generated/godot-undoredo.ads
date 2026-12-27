--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;

package Godot.UndoRedo is

   --  Provides a high-level interface for implementing undo and redo operations.
   --
   --  UndoRedo works by registering methods and property changes inside "actions". You can create an action,
   --  then provide ways to do and undo this action using function calls and property changes, then commit the
   --  action.
   --  When an action is committed, all of the do_* methods will run. If the Undo method is used, the undo_*
   --  methods will run. If the Redo method is used, once again, all of the do_* methods will run.
   --  Here's an example on how to add an action:
   --
   --    var undo_redo = UndoRedo.new()
   --
   --    func do_something():
   --        pass # Put your code here.
   --
   --    func undo_something():
   --        pass # Put here the code that reverts what's done by "do_something()".
   --
   --    func _on_my_button_pressed():
   --        var node = get_node("MyNode2D")
   --        undo_redo.create_action("Move the node")
   --        undo_redo.add_do_method(do_something)
   --        undo_redo.add_undo_method(undo_something)
   --        undo_redo.add_do_property(node, "position", Vector2(100, 100))
   --        undo_redo.add_undo_property(node, "position", node.position)
   --        undo_redo.commit_action()
   --
   --  Before calling any of the add_(un)do_* methods, you need to first call Create_Action. Afterwards you need
   --  to call Commit_Action.
   --  If you don't need to register a method, you can leave Add_Do_Method and Add_Undo_Method out; the same goes
   --  for properties. You can also register more than one method/property.
   --  If you are making an EditorPlugin and want to integrate into the editor's undo history, use
   --  EditorUndoRedoManager instead.
   --  If you are registering multiple properties/method which depend on one another, be aware that by default
   --  undo operation are called in the same order they have been added. Therefore instead of grouping do
   --  operation with their undo operations it is better to group do on one side and undo on the other as shown
   --  below.
   --
   --    undo_redo.create_action("Add object")
   --
   --    # DO
   --    undo_redo.add_do_method(_create_object)
   --    undo_redo.add_do_method(_add_object_to_singleton)
   --
   --    # UNDO
   --    undo_redo.add_undo_method(_remove_object_from_singleton)
   --    undo_redo.add_undo_method(_destroy_that_object)
   --
   --    undo_redo.commit_action()
   type UndoRedo is new Godot.Object.Object with null record;

   type MergeMode is
      --  Makes "do"/"undo" operations stay in separate actions.
     (MERGE_DISABLE,
      --  Merges this action with the previous one if they have the same name. Keeps only the first action's
      --  "undo" operations and the last action's "do" operations. Useful for sequential changes to a single
      --  value.
      MERGE_ENDS,
      --  Merges this action with the previous one if they have the same name.
      MERGE_ALL);
   for MergeMode use
     (MERGE_DISABLE => 0,
      MERGE_ENDS => 1,
      MERGE_ALL => 2);
   for MergeMode'Size use 64;

   --  A new UndoRedo, like UndoRedo.new () in GDScript.
   function Create return UndoRedo'Class;

   --  Create a new action. After this is called, do all your calls to Add_Do_Method, Add_Undo_Method,
   --  Add_Do_Property, and Add_Undo_Property, then commit the action with Commit_Action.
   --  The way actions are merged is dictated by Merge_Mode.
   --  The way undo operation are ordered in actions is dictated by Backward_Undo_Ops. When Backward_Undo_Ops is
   --  false undo option are ordered in the same order they were added. Which means the first operation to be
   --  added will be the first to be undone.
   procedure Create_Action
     (Self              : Godot.UndoRedo.UndoRedo;
      Name              : Godot.GString;
      Merge_Mode        : Godot.UndoRedo.MergeMode := Godot.UndoRedo.MERGE_DISABLE;
      Backward_Undo_Ops : Boolean := False);

   --  Commit the action. If Execute is true (which it is by default), all "do" methods/properties are called/set
   --  when this function is called.
   procedure Commit_Action (Self : Godot.UndoRedo.UndoRedo; Execute : Boolean := True);

   --  Returns true if the UndoRedo is currently committing the action, i.e. running its "do" method or property
   --  change (see Commit_Action).
   function Is_Committing_Action (Self : Godot.UndoRedo.UndoRedo) return Boolean;

   --  Register a Callable that will be called when the action is committed.
   procedure Add_Do_Method (Self : Godot.UndoRedo.UndoRedo; Callable_Value : Godot.Callable);

   --  Register a Callable that will be called when the action is undone.
   procedure Add_Undo_Method (Self : Godot.UndoRedo.UndoRedo; Callable_Value : Godot.Callable);

   --  Register a Property that would change its value to Value when the action is committed.
   procedure Add_Do_Property
     (Self         : Godot.UndoRedo.UndoRedo;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant);

   --  Register a Property that would change its value to Value when the action is undone.
   procedure Add_Undo_Property
     (Self         : Godot.UndoRedo.UndoRedo;
      Object_Value : Godot.Object.Object'Class;
      Property     : Godot.StringName;
      Value        : Godot.Variant);

   --  Register a reference to an object that will be erased if the "do" history is deleted. This is useful for
   --  objects added by the "do" action and removed by the "undo" action.
   --  When the "do" history is deleted, if the object is a RefCounted, it will be unreferenced. Otherwise, it
   --  will be freed. Do not use for resources.
   --
   --    var node = Node2D.new()
   --    undo_redo.create_action("Add node")
   --    undo_redo.add_do_method(add_child.bind(node))
   --    undo_redo.add_do_reference(node)
   --    undo_redo.add_undo_method(remove_child.bind(node))
   --    undo_redo.commit_action()
   procedure Add_Do_Reference (Self : Godot.UndoRedo.UndoRedo; Object_Value : Godot.Object.Object'Class);

   --  Register a reference to an object that will be erased if the "undo" history is deleted. This is useful for
   --  objects added by the "undo" action and removed by the "do" action.
   --  When the "undo" history is deleted, if the object is a RefCounted, it will be unreferenced. Otherwise, it
   --  will be freed. Do not use for resources.
   --
   --    var node = $Node2D
   --    undo_redo.create_action("Remove node")
   --    undo_redo.add_do_method(remove_child.bind(node))
   --    undo_redo.add_undo_method(add_child.bind(node))
   --    undo_redo.add_undo_reference(node)
   --    undo_redo.commit_action()
   procedure Add_Undo_Reference (Self : Godot.UndoRedo.UndoRedo; Object_Value : Godot.Object.Object'Class);

   --  Marks the next "do" and "undo" operations to be processed even if the action gets merged with another in
   --  the MERGE_ENDS mode. Return to normal operation using End_Force_Keep_In_Merge_Ends.
   procedure Start_Force_Keep_In_Merge_Ends (Self : Godot.UndoRedo.UndoRedo);

   --  Stops marking operations as to be processed even if the action gets merged with another in the MERGE_ENDS
   --  mode. See Start_Force_Keep_In_Merge_Ends.
   procedure End_Force_Keep_In_Merge_Ends (Self : Godot.UndoRedo.UndoRedo);

   --  Returns how many elements are in the history.
   function Get_History_Count (Self : Godot.UndoRedo.UndoRedo) return Integer;

   --  Gets the index of the current action.
   function Get_Current_Action (Self : Godot.UndoRedo.UndoRedo) return Integer;

   --  Gets the action name from its index.
   function Get_Action_Name (Self : Godot.UndoRedo.UndoRedo; Id : Integer) return Godot.GString;

   --  Clear the undo/redo history and associated references.
   --  Passing false to Increase_Version will prevent the version number from increasing when the history is
   --  cleared.
   procedure Clear_History (Self : Godot.UndoRedo.UndoRedo; Increase_Version : Boolean := True);

   --  Gets the name of the current action, equivalent to get_action_name(get_current_action()).
   function Get_Current_Action_Name (Self : Godot.UndoRedo.UndoRedo) return Godot.GString;

   --  Returns true if an "undo" action is available.
   function Has_Undo (Self : Godot.UndoRedo.UndoRedo) return Boolean;

   --  Returns true if a "redo" action is available.
   function Has_Redo (Self : Godot.UndoRedo.UndoRedo) return Boolean;

   --  Gets the version. Every time a new action is committed, the UndoRedo's version number is increased
   --  automatically.
   --  This is useful mostly to check if something changed from a saved version. The initial version is 1.
   function Get_Version (Self : Godot.UndoRedo.UndoRedo) return Interfaces.Unsigned_64;

   --  The maximum number of steps that can be stored in the undo/redo history. If the number of stored steps
   --  exceeds this limit, older steps are removed from history and can no longer be reached by calling Undo. A
   --  value of 0 or lower means no limit.
   procedure Set_Max_Steps (Self : Godot.UndoRedo.UndoRedo; Max_Steps : Integer);

   --  The maximum number of steps that can be stored in the undo/redo history. If the number of stored steps
   --  exceeds this limit, older steps are removed from history and can no longer be reached by calling Undo. A
   --  value of 0 or lower means no limit.
   function Get_Max_Steps (Self : Godot.UndoRedo.UndoRedo) return Integer;

   --  Redo the last action. Returns false if there was no action to redo.
   function Redo (Self : Godot.UndoRedo.UndoRedo) return Boolean;

   --  Undo the last action. Returns false if there was no action to undo.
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
        (Extended, Name, "UndoRedo", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.UndoRedo;
