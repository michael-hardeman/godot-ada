--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.EditorDebuggerSession;
limited with Godot.Script;

package Godot.EditorDebuggerPlugin is

   type EditorDebuggerPlugin is new Godot.RefCounted.RefCounted with null record;

   --  A new EditorDebuggerPlugin, like EditorDebuggerPlugin.new () in GDScript.
   function Create return EditorDebuggerPlugin'Class;

   function Get_Session
     (Self : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin;
      Id   : Integer) return Godot.EditorDebuggerSession.EditorDebuggerSession'Class;

   function Get_Sessions (Self : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin) return Godot.GArray;

   --  Make Extended, an Ada type derived from EditorDebuggerPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorDebuggerPlugin.EditorDebuggerPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Session :
        access procedure
          (Self       : in out Extended;
           Session_Id : Integer) := null;
      Has_Capture :
        access function
          (Self    : in out Extended;
           Capture : Godot.GString)
          return Boolean := null;
      Capture :
        access function
          (Self       : in out Extended;
           Message    : Godot.GString;
           Data       : Godot.GArray;
           Session_Id : Integer)
          return Boolean := null;
      Goto_Script_Line :
        access procedure
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Line         : Integer) := null;
      Breakpoints_Cleared_In_Tree :
        access procedure
          (Self : in out Extended) := null;
      Breakpoint_Set_In_Tree :
        access procedure
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Line         : Integer;
           Enabled      : Boolean) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorDebuggerPlugin;
