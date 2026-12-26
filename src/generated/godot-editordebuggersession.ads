--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.Control;

package Godot.EditorDebuggerSession is

   type EditorDebuggerSession is new Godot.RefCounted.RefCounted with null record;

   procedure Send_Message
     (Self    : Godot.EditorDebuggerSession.EditorDebuggerSession;
      Message : Godot.GString;
      Data    : Godot.GArray := Godot.Empty);

   procedure Toggle_Profiler
     (Self     : Godot.EditorDebuggerSession.EditorDebuggerSession;
      Profiler : Godot.GString;
      Enable   : Boolean;
      Data     : Godot.GArray := Godot.Empty);

   function Is_Breaked (Self : Godot.EditorDebuggerSession.EditorDebuggerSession) return Boolean;

   function Is_Debuggable (Self : Godot.EditorDebuggerSession.EditorDebuggerSession) return Boolean;

   function Is_Active (Self : Godot.EditorDebuggerSession.EditorDebuggerSession) return Boolean;

   procedure Add_Session_Tab
     (Self          : Godot.EditorDebuggerSession.EditorDebuggerSession;
      Control_Value : Godot.Control.Control'Class);

   procedure Remove_Session_Tab
     (Self          : Godot.EditorDebuggerSession.EditorDebuggerSession;
      Control_Value : Godot.Control.Control'Class);

   procedure Set_Breakpoint
     (Self    : Godot.EditorDebuggerSession.EditorDebuggerSession;
      Path    : Godot.GString;
      Line    : Integer;
      Enabled : Boolean);

   --  Make Extended, an Ada type derived from EditorDebuggerSession, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorDebuggerSession.EditorDebuggerSession with private;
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

end Godot.EditorDebuggerSession;
