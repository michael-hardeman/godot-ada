--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.GDScriptTextDocument is

   type GDScriptTextDocument is new Godot.RefCounted.RefCounted with null record;

   --  A new GDScriptTextDocument, like GDScriptTextDocument.new () in GDScript.
   function Create return GDScriptTextDocument'Class;

   procedure Show_Native_Symbol_In_Editor
     (Self      : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Symbol_Id : Godot.GString);

   procedure Did_Open (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant);

   procedure Did_Close (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant);

   procedure Did_Change (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant);

   procedure Will_Save_Wait_Until (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant);

   procedure Did_Save (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant);

   function Native_Symbol
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant;

   function Document_Symbol
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray;

   function Completion
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray;

   function Resolve
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Dictionary;

   function Rename
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Dictionary;

   function Prepare_Rename
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant;

   function References
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray;

   function Document_Link
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray;

   function Hover
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant;

   function Definition
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray;

   function Declaration
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant;

   function Signature_Help
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant;

   --  Make Extended, an Ada type derived from GDScriptTextDocument, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GDScriptTextDocument.GDScriptTextDocument with private;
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

end Godot.GDScriptTextDocument;
