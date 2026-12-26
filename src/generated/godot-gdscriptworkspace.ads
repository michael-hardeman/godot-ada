--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.RefCounted;

package Godot.GDScriptWorkspace is

   type GDScriptWorkspace is new Godot.RefCounted.RefCounted with null record;

   --  A new GDScriptWorkspace, like GDScriptWorkspace.new () in GDScript.
   function Create return GDScriptWorkspace'Class;

   procedure Apply_New_Signal
     (Self           : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Obj            : Godot.Object.Object'Class;
      Function_Value : Godot.GString;
      Args           : Godot.PackedStringArray);

   function Get_File_Path
     (Self : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Uri  : Godot.GString) return Godot.GString;

   function Get_File_Uri
     (Self : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path : Godot.GString) return Godot.GString;

   function Generate_Script_Api
     (Self : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path : Godot.GString) return Godot.Dictionary;

   procedure Did_Delete_Files (Self : Godot.GDScriptWorkspace.GDScriptWorkspace; Params : Godot.Dictionary);

   function Parse_Script
     (Self    : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path    : Godot.GString;
      Content : Godot.GString) return Godot.Global_Scope.Error;

   function Parse_Local_Script
     (Self : Godot.GDScriptWorkspace.GDScriptWorkspace;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   procedure Publish_Diagnostics (Self : Godot.GDScriptWorkspace.GDScriptWorkspace; Path : Godot.GString);

   --  Make Extended, an Ada type derived from GDScriptWorkspace, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GDScriptWorkspace.GDScriptWorkspace with private;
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

end Godot.GDScriptWorkspace;
