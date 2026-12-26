--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GDScriptTextDocument;
with Godot.GDScriptWorkspace;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.GDScriptLanguageProtocol is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return GDScriptLanguageProtocol is
   begin
      return GDScriptLanguageProtocol (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "GDScriptLanguageProtocol"),
        GDScriptLanguageProtocol'Tag, Owned => False));
   end Singleton;

   function Create return GDScriptLanguageProtocol'Class is
   begin
      return GDScriptLanguageProtocol'Class (Runtime.Construct_Object ("GDScriptLanguageProtocol",
        GDScriptLanguageProtocol'Tag));
   end Create;

   Get_Text_Document_Bind : Runtime.Method_Cache;

   function Get_Text_Document
     (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol)
     return Godot.GDScriptTextDocument.GDScriptTextDocument'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Text_Document_Bind, "GDScriptLanguageProtocol", "get_text_document", 770545799,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GDScriptTextDocument.GDScriptTextDocument'Class (Runtime.Wrap (Result,
         Godot.GDScriptTextDocument.GDScriptTextDocument'Tag, Owned => True));
   end Get_Text_Document;

   Get_Workspace_Bind : Runtime.Method_Cache;

   function Get_Workspace
     (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol)
     return Godot.GDScriptWorkspace.GDScriptWorkspace'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Workspace_Bind, "GDScriptLanguageProtocol", "get_workspace", 969295246,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GDScriptWorkspace.GDScriptWorkspace'Class (Runtime.Wrap (Result,
         Godot.GDScriptWorkspace.GDScriptWorkspace'Tag, Owned => True));
   end Get_Workspace;

   Is_Smart_Resolve_Enabled_Bind : Runtime.Method_Cache;

   function Is_Smart_Resolve_Enabled (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Smart_Resolve_Enabled_Bind, "GDScriptLanguageProtocol", "is_smart_resolve_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Smart_Resolve_Enabled;

   Is_Initialized_Bind : Runtime.Method_Cache;

   function Is_Initialized (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Initialized_Bind, "GDScriptLanguageProtocol", "is_initialized", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Initialized;

   Initialize_Bind : Runtime.Method_Cache;

   function Initialize
     (Self   : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol;
      Params : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Initialize_Bind, "GDScriptLanguageProtocol", "initialize", 3762224011,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Initialize;

   Initialized_Bind : Runtime.Method_Cache;

   procedure Initialized (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol; Params : Godot.Variant) is
   begin
      Runtime.Call (Initialized_Bind, "GDScriptLanguageProtocol", "initialized", 1114965689,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], System.Null_Address);
   end Initialized;

   On_Client_Connected_Bind : Runtime.Method_Cache;

   function On_Client_Connected
     (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (On_Client_Connected_Bind, "GDScriptLanguageProtocol", "on_client_connected", 166280745,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end On_Client_Connected;

   procedure On_Client_Connected (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol) is
      Status_Of_Call : constant Godot.Global_Scope.Error := On_Client_Connected (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "GDScriptLanguageProtocol.on_client_connected: " & Status_Of_Call'Image;
      end if;
   end On_Client_Connected;

   On_Client_Disconnected_Bind : Runtime.Method_Cache;

   procedure On_Client_Disconnected
     (Self      : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol;
      Client_Id : Integer) is
      Client_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Client_Id);
   begin
      Runtime.Call (On_Client_Disconnected_Bind, "GDScriptLanguageProtocol", "on_client_disconnected", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Client_Id_Argument'Address], System.Null_Address);
   end On_Client_Disconnected;

   Notify_Client_Bind : Runtime.Method_Cache;

   procedure Notify_Client
     (Self      : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol;
      Method    : Godot.GString;
      Params    : Godot.Variant := Godot.NIL;
      Client_Id : Integer := -1) is
      Client_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Client_Id);
   begin
      Runtime.Call (Notify_Client_Bind, "GDScriptLanguageProtocol", "notify_client", 2511212011,
         Runtime.Not_Null (Godot.Handle (Self)), [Method.Value.Native'Address, Params.Value.Native'Address,
         Client_Id_Argument'Address], System.Null_Address);
   end Notify_Client;

   function Get_Text_Document return Godot.GDScriptTextDocument.GDScriptTextDocument'Class is
   begin
      return Get_Text_Document (Singleton);
   end Get_Text_Document;

   function Get_Workspace return Godot.GDScriptWorkspace.GDScriptWorkspace'Class is
   begin
      return Get_Workspace (Singleton);
   end Get_Workspace;

   function Is_Smart_Resolve_Enabled return Boolean is
   begin
      return Is_Smart_Resolve_Enabled (Singleton);
   end Is_Smart_Resolve_Enabled;

   function Is_Initialized return Boolean is
   begin
      return Is_Initialized (Singleton);
   end Is_Initialized;

   function Initialize (Params : Godot.Dictionary) return Godot.Variant is
   begin
      return Initialize (Singleton, Params => Params);
   end Initialize;

   procedure Initialized (Params : Godot.Variant) is
   begin
      Initialized (Singleton, Params => Params);
   end Initialized;

   function On_Client_Connected return Godot.Global_Scope.Error is
   begin
      return On_Client_Connected (Singleton);
   end On_Client_Connected;

   procedure On_Client_Connected is
   begin
      On_Client_Connected (Singleton);
   end On_Client_Connected;

   procedure On_Client_Disconnected (Client_Id : Integer) is
   begin
      On_Client_Disconnected (Singleton, Client_Id => Client_Id);
   end On_Client_Disconnected;

   procedure Notify_Client
     (Method    : Godot.GString;
      Params    : Godot.Variant := Godot.NIL;
      Client_Id : Integer := -1) is
   begin
      Notify_Client (Singleton, Method => Method, Params => Params, Client_Id => Client_Id);
   end Notify_Client;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GDScriptLanguageProtocol", Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.GDScriptLanguageProtocol;
