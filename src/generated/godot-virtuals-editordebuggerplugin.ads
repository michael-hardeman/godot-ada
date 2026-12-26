--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorDebuggerPlugin;
with Godot.Script;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorDebuggerPlugin.
package Godot.Virtuals.EditorDebuggerPlugin is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorDebuggerPlugin.EditorDebuggerPlugin with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Session_Id : Integer);
   procedure Setup_Session (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorDebuggerPlugin.EditorDebuggerPlugin with private;
      Callback :
        access function
          (Self    : in out Extended;
           Capture : Godot.GString)
          return Boolean;
   procedure Has_Capture (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorDebuggerPlugin.EditorDebuggerPlugin with private;
      Callback :
        access function
          (Self       : in out Extended;
           Message    : Godot.GString;
           Data       : Godot.GArray;
           Session_Id : Integer)
          return Boolean;
   procedure Capture (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorDebuggerPlugin.EditorDebuggerPlugin with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Line         : Integer);
   procedure Goto_Script_Line (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorDebuggerPlugin.EditorDebuggerPlugin with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Breakpoints_Cleared_In_Tree (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorDebuggerPlugin.EditorDebuggerPlugin with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Line         : Integer;
           Enabled      : Boolean);
   procedure Breakpoint_Set_In_Tree (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorDebuggerPlugin;
