--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.EditorDebuggerSession;
limited with Godot.Script;

package Godot.EditorDebuggerPlugin is

   --  A base class to implement debugger plugins.
   --
   --  EditorDebuggerPlugin provides functions related to the editor side of the debugger.
   --  To interact with the debugger, an instance of this class must be added to the editor via
   --  EditorPlugin.Add_Debugger_Plugin.
   --  Once added, the Setup_Session callback will be called for every EditorDebuggerSession available to the
   --  plugin, and when new ones are created (the sessions may be inactive during this stage).
   --  You can retrieve the available EditorDebuggerSessions via Get_Sessions or get a specific one via
   --  Get_Session.
   --
   --    @tool
   --    extends EditorPlugin
   --
   --    class ExampleEditorDebugger extends EditorDebuggerPlugin:
   --
   --        func _has_capture(capture):
   --            # Return true if you wish to handle messages with the prefix "my_plugin:".
   --            return capture == "my_plugin"
   --
   --        func _capture(message, data, session_id):
   --            if message == "my_plugin:ping":
   --                get_session(session_id).send_message("my_plugin:echo", data)
   --                return true
   --            return false
   --
   --        func _setup_session(session_id):
   --            # Add a new tab in the debugger session UI containing a label.
   --            var label = Label.new()
   --            label.name = "Example plugin" # Will be used as the tab title.
   --            label.text = "Example plugin"
   --            var session = get_session(session_id)
   --            # Listens to the session started and stopped signals.
   --            session.started.connect(func (): print("Session started"))
   --            session.stopped.connect(func (): print("Session stopped"))
   --            session.add_session_tab(label)
   --
   --    var debugger = ExampleEditorDebugger.new()
   --
   --    func _enter_tree():
   --        add_debugger_plugin(debugger)
   --
   --    func _exit_tree():
   --        remove_debugger_plugin(debugger)
   --
   --  To connect on the running game side, use the EngineDebugger singleton:
   --
   --    extends Node
   --
   --    func _ready():
   --        EngineDebugger.register_message_capture("my_plugin", _capture)
   --        EngineDebugger.send_message("my_plugin:ping", ["test"])
   --
   --    func _capture(message, data):
   --        # Note that the "my_plugin:" prefix is not used here.
   --        if message == "echo":
   --            prints("Echo received:", data)
   --            return true
   --        return false
   --
   --  Note: While the game is running, @GlobalScope.Print and similar functions called in the editor do not
   --  print anything, the Output Log prints only game messages.
   type EditorDebuggerPlugin is new Godot.RefCounted.RefCounted with null record;

   --  A new EditorDebuggerPlugin, like EditorDebuggerPlugin.new () in GDScript.
   function Create return EditorDebuggerPlugin'Class;

   --  Returns the EditorDebuggerSession with the given Id.
   function Get_Session
     (Self : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin;
      Id   : Integer) return Godot.EditorDebuggerSession.EditorDebuggerSession'Class;

   --  Returns an array of EditorDebuggerSession currently available to this debugger plugin.
   --  Note: Sessions in the array may be inactive, check their state via EditorDebuggerSession.Is_Active.
   function Get_Sessions (Self : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin) return Godot.GArray;

   --  Make Extended, an Ada type derived from EditorDebuggerPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorDebuggerPlugin.EditorDebuggerPlugin with private;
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
      --  Override this method to be notified whenever a new EditorDebuggerSession is created. Note that the
      --  session may be inactive during this stage.
      Setup_Session :
        access procedure
          (Self       : in out Extended;
           Session_Id : Integer) := null;
      --  Override this method to enable receiving messages from the debugger. If Capture is "my_message" then
      --  messages starting with "my_message:" will be passed to the Capture method.
      Has_Capture :
        access function
          (Self    : in out Extended;
           Capture : Godot.GString)
          return Boolean := null;
      --  Override this method to process incoming messages. The Session_Id is the ID of the
      --  EditorDebuggerSession that received the Message. Use Get_Session to retrieve the session. This
      --  method should return true if the message is recognized.
      Capture :
        access function
          (Self       : in out Extended;
           Message    : Godot.GString;
           Data       : Godot.GArray;
           Session_Id : Integer)
          return Boolean := null;
      --  Override this method to be notified when a breakpoint line has been clicked in the debugger
      --  breakpoint panel.
      Goto_Script_Line :
        access procedure
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Line         : Integer) := null;
      --  Override this method to be notified when all breakpoints are cleared in the editor.
      Breakpoints_Cleared_In_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to be notified when a breakpoint is set in the editor.
      Breakpoint_Set_In_Tree :
        access procedure
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Line         : Integer;
           Enabled      : Boolean) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "EditorDebuggerPlugin", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorDebuggerPlugin;
