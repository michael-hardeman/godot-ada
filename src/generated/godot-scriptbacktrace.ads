--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.ScriptBacktrace is

   type ScriptBacktrace is new Godot.RefCounted.RefCounted with null record;

   --  A new ScriptBacktrace, like ScriptBacktrace.new () in GDScript.
   function Create return ScriptBacktrace'Class;

   function Get_Language_Name (Self : Godot.ScriptBacktrace.ScriptBacktrace) return Godot.GString;

   function Is_Empty (Self : Godot.ScriptBacktrace.ScriptBacktrace) return Boolean;

   function Get_Frame_Count (Self : Godot.ScriptBacktrace.ScriptBacktrace) return Integer;

   function Get_Frame_Function (Self : Godot.ScriptBacktrace.ScriptBacktrace; Index : Integer) return Godot.GString;

   function Get_Frame_File (Self : Godot.ScriptBacktrace.ScriptBacktrace; Index : Integer) return Godot.GString;

   function Get_Frame_Line (Self : Godot.ScriptBacktrace.ScriptBacktrace; Index : Integer) return Integer;

   function Get_Global_Variable_Count (Self : Godot.ScriptBacktrace.ScriptBacktrace) return Integer;

   function Get_Global_Variable_Name
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Variable_Index : Integer) return Godot.GString;

   function Get_Global_Variable_Value
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Variable_Index : Integer) return Godot.Variant;

   function Get_Local_Variable_Count
     (Self        : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index : Integer) return Integer;

   function Get_Local_Variable_Name
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index    : Integer;
      Variable_Index : Integer) return Godot.GString;

   function Get_Local_Variable_Value
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index    : Integer;
      Variable_Index : Integer) return Godot.Variant;

   function Get_Member_Variable_Count
     (Self        : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index : Integer) return Integer;

   function Get_Member_Variable_Name
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index    : Integer;
      Variable_Index : Integer) return Godot.GString;

   function Get_Member_Variable_Value
     (Self           : Godot.ScriptBacktrace.ScriptBacktrace;
      Frame_Index    : Integer;
      Variable_Index : Integer) return Godot.Variant;

   function Format
     (Self          : Godot.ScriptBacktrace.ScriptBacktrace;
      Indent_All    : Integer := 0;
      Indent_Frames : Integer := 4) return Godot.GString;

   --  Make Extended, an Ada type derived from ScriptBacktrace, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ScriptBacktrace.ScriptBacktrace with private;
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

end Godot.ScriptBacktrace;
