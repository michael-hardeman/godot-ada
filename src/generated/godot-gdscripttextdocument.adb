--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.GDScriptTextDocument is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GDScriptTextDocument.GDScriptTextDocument do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GDScriptTextDocument'Class is
   begin
      return GDScriptTextDocument'Class (Runtime.Construct_Object ("GDScriptTextDocument", GDScriptTextDocument'Tag,
        Counted => True));
   end Create;

   Show_Native_Symbol_In_Editor_Bind : Runtime.Method_Cache;

   procedure Show_Native_Symbol_In_Editor
     (Self      : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Symbol_Id : Godot.GString) is
   begin
      Runtime.Call (Show_Native_Symbol_In_Editor_Bind, "GDScriptTextDocument", "show_native_symbol_in_editor",
         83702148, Godot.Handle (Self), [Symbol_Id.Value.Native'Address], System.Null_Address);
   end Show_Native_Symbol_In_Editor;

   Did_Open_Bind : Runtime.Method_Cache;

   procedure Did_Open (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant) is
   begin
      Runtime.Call (Did_Open_Bind, "GDScriptTextDocument", "didOpen", 1114965689, Godot.Handle (Self),
         [Params.Value.Native'Address], System.Null_Address);
   end Did_Open;

   Did_Close_Bind : Runtime.Method_Cache;

   procedure Did_Close (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant) is
   begin
      Runtime.Call (Did_Close_Bind, "GDScriptTextDocument", "didClose", 1114965689, Godot.Handle (Self),
         [Params.Value.Native'Address], System.Null_Address);
   end Did_Close;

   Did_Change_Bind : Runtime.Method_Cache;

   procedure Did_Change (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant) is
   begin
      Runtime.Call (Did_Change_Bind, "GDScriptTextDocument", "didChange", 1114965689, Godot.Handle (Self),
         [Params.Value.Native'Address], System.Null_Address);
   end Did_Change;

   Will_Save_Wait_Until_Bind : Runtime.Method_Cache;

   procedure Will_Save_Wait_Until (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant) is
   begin
      Runtime.Call (Will_Save_Wait_Until_Bind, "GDScriptTextDocument", "willSaveWaitUntil", 1114965689,
         Godot.Handle (Self), [Params.Value.Native'Address], System.Null_Address);
   end Will_Save_Wait_Until;

   Did_Save_Bind : Runtime.Method_Cache;

   procedure Did_Save (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant) is
   begin
      Runtime.Call (Did_Save_Bind, "GDScriptTextDocument", "didSave", 1114965689, Godot.Handle (Self),
         [Params.Value.Native'Address], System.Null_Address);
   end Did_Save;

   Native_Symbol_Bind : Runtime.Method_Cache;

   function Native_Symbol
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Native_Symbol_Bind, "GDScriptTextDocument", "nativeSymbol", 3762224011, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Native_Symbol;

   Document_Symbol_Bind : Runtime.Method_Cache;

   function Document_Symbol
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Document_Symbol_Bind, "GDScriptTextDocument", "documentSymbol", 3877611628, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Document_Symbol;

   Completion_Bind : Runtime.Method_Cache;

   function Completion
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Completion_Bind, "GDScriptTextDocument", "completion", 3877611628, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Completion;

   Resolve_Bind : Runtime.Method_Cache;

   function Resolve
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Resolve_Bind, "GDScriptTextDocument", "resolve", 1333564645, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Resolve;

   Rename_Bind : Runtime.Method_Cache;

   function Rename
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Rename_Bind, "GDScriptTextDocument", "rename", 1333564645, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Rename;

   Prepare_Rename_Bind : Runtime.Method_Cache;

   function Prepare_Rename
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Prepare_Rename_Bind, "GDScriptTextDocument", "prepareRename", 3762224011, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Prepare_Rename;

   References_Bind : Runtime.Method_Cache;

   function References
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (References_Bind, "GDScriptTextDocument", "references", 3877611628, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end References;

   Document_Link_Bind : Runtime.Method_Cache;

   function Document_Link
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Document_Link_Bind, "GDScriptTextDocument", "documentLink", 3877611628, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Document_Link;

   Hover_Bind : Runtime.Method_Cache;

   function Hover
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Hover_Bind, "GDScriptTextDocument", "hover", 3762224011, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Hover;

   Definition_Bind : Runtime.Method_Cache;

   function Definition
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Definition_Bind, "GDScriptTextDocument", "definition", 3877611628, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Definition;

   Declaration_Bind : Runtime.Method_Cache;

   function Declaration
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Declaration_Bind, "GDScriptTextDocument", "declaration", 3762224011, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Declaration;

   Signature_Help_Bind : Runtime.Method_Cache;

   function Signature_Help
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Signature_Help_Bind, "GDScriptTextDocument", "signatureHelp", 3762224011, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Signature_Help;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "GDScriptTextDocument", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GDScriptTextDocument", Godot.GDScriptTextDocument.GDScriptTextDocument'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.GDScriptTextDocument;
