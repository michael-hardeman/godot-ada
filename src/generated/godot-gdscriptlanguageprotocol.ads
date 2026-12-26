--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.JSONRPC;
limited with Godot.GDScriptTextDocument;
limited with Godot.GDScriptWorkspace;

package Godot.GDScriptLanguageProtocol is

   type GDScriptLanguageProtocol is new Godot.JSONRPC.JSONRPC with null record;

   --  The engine's one instance of this class.
   function Singleton return GDScriptLanguageProtocol;

   --  A new GDScriptLanguageProtocol, like GDScriptLanguageProtocol.new () in GDScript.
   function Create return GDScriptLanguageProtocol'Class;

   function Get_Text_Document
     (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol)
     return Godot.GDScriptTextDocument.GDScriptTextDocument'Class;

   function Get_Workspace
     (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol)
     return Godot.GDScriptWorkspace.GDScriptWorkspace'Class;

   function Is_Smart_Resolve_Enabled (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol) return Boolean;

   function Is_Initialized (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol) return Boolean;

   function Initialize
     (Self   : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol;
      Params : Godot.Dictionary) return Godot.Variant;

   procedure Initialized (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol; Params : Godot.Variant);

   function On_Client_Connected
     (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol) return Godot.Global_Scope.Error;

   procedure On_Client_Disconnected
     (Self      : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol;
      Client_Id : Integer);

   procedure Notify_Client
     (Self      : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol;
      Method    : Godot.GString;
      Params    : Godot.Variant := Godot.NIL;
      Client_Id : Integer := -1);

   --  Make Extended, an Ada type derived from GDScriptLanguageProtocol, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol with private;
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

end Godot.GDScriptLanguageProtocol;
