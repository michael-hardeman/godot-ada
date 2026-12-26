--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorDebuggerSession;
with Godot.Runtime;
with Godot.Script;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorDebuggerPlugin;

package body Godot.EditorDebuggerPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorDebuggerPlugin'Class is
   begin
      return EditorDebuggerPlugin'Class (Runtime.Construct_Object ("EditorDebuggerPlugin", EditorDebuggerPlugin'Tag,
        Counted => True));
   end Create;

   Get_Session_Bind : Runtime.Method_Cache;

   function Get_Session
     (Self : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin;
      Id   : Integer) return Godot.EditorDebuggerSession.EditorDebuggerSession'Class is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Session_Bind, "EditorDebuggerPlugin", "get_session", 3061968499, Godot.Handle (Self),
         [Id_Argument'Address], Result'Address);
      return Godot.EditorDebuggerSession.EditorDebuggerSession'Class (Runtime.Wrap (Result,
         Godot.EditorDebuggerSession.EditorDebuggerSession'Tag, Counted => True, Owned => True));
   end Get_Session;

   Get_Sessions_Bind : Runtime.Method_Cache;

   function Get_Sessions (Self : Godot.EditorDebuggerPlugin.EditorDebuggerPlugin) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Sessions_Bind, "EditorDebuggerPlugin", "get_sessions", 2915620761, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Sessions;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Setup_Session_Callback :
        access procedure
          (Self       : in out Extended;
           Session_Id : Integer) := Setup_Session;
      procedure Setup_Session_Thunk
        is new Godot.Virtuals.EditorDebuggerPlugin.Setup_Session
          (Extended, Setup_Session_Callback);
      Has_Capture_Callback :
        access function
          (Self    : in out Extended;
           Capture : Godot.GString)
          return Boolean := Has_Capture;
      procedure Has_Capture_Thunk
        is new Godot.Virtuals.EditorDebuggerPlugin.Has_Capture
          (Extended, Has_Capture_Callback);
      Capture_Callback :
        access function
          (Self       : in out Extended;
           Message    : Godot.GString;
           Data       : Godot.GArray;
           Session_Id : Integer)
          return Boolean := Capture;
      procedure Capture_Thunk
        is new Godot.Virtuals.EditorDebuggerPlugin.Capture
          (Extended, Capture_Callback);
      Goto_Script_Line_Callback :
        access procedure
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Line         : Integer) := Goto_Script_Line;
      procedure Goto_Script_Line_Thunk
        is new Godot.Virtuals.EditorDebuggerPlugin.Goto_Script_Line
          (Extended, Goto_Script_Line_Callback);
      Breakpoints_Cleared_In_Tree_Callback :
        access procedure
          (Self : in out Extended) := Breakpoints_Cleared_In_Tree;
      procedure Breakpoints_Cleared_In_Tree_Thunk
        is new Godot.Virtuals.EditorDebuggerPlugin.Breakpoints_Cleared_In_Tree
          (Extended, Breakpoints_Cleared_In_Tree_Callback);
      Breakpoint_Set_In_Tree_Callback :
        access procedure
          (Self         : in out Extended;
           Script_Value : Godot.Script.Script'Class;
           Line         : Integer;
           Enabled      : Boolean) := Breakpoint_Set_In_Tree;
      procedure Breakpoint_Set_In_Tree_Thunk
        is new Godot.Virtuals.EditorDebuggerPlugin.Breakpoint_Set_In_Tree
          (Extended, Breakpoint_Set_In_Tree_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorDebuggerPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Session /= null then
            Registry.Add_Virtual (Class, "_setup_session", Setup_Session_Thunk'Unrestricted_Access);
         end if;
         if Has_Capture /= null then
            Registry.Add_Virtual (Class, "_has_capture", Has_Capture_Thunk'Unrestricted_Access);
         end if;
         if Capture /= null then
            Registry.Add_Virtual (Class, "_capture", Capture_Thunk'Unrestricted_Access);
         end if;
         if Goto_Script_Line /= null then
            Registry.Add_Virtual (Class, "_goto_script_line", Goto_Script_Line_Thunk'Unrestricted_Access);
         end if;
         if Breakpoints_Cleared_In_Tree /= null then
            Registry.Add_Virtual (Class, "_breakpoints_cleared_in_tree",
              Breakpoints_Cleared_In_Tree_Thunk'Unrestricted_Access);
         end if;
         if Breakpoint_Set_In_Tree /= null then
            Registry.Add_Virtual (Class, "_breakpoint_set_in_tree", Breakpoint_Set_In_Tree_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorDebuggerPlugin", Godot.EditorDebuggerPlugin.EditorDebuggerPlugin'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorDebuggerPlugin;
