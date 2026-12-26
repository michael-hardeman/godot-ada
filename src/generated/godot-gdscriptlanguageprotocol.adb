--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GDScriptTextDocument;
with Godot.GDScriptWorkspace;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
        GDScriptLanguageProtocol'Tag, Counted => False, Owned => False));
   end Singleton;

   function Create return GDScriptLanguageProtocol'Class is
   begin
      return GDScriptLanguageProtocol'Class (Runtime.Construct_Object ("GDScriptLanguageProtocol",
        GDScriptLanguageProtocol'Tag, Counted => False));
   end Create;

   Get_Text_Document_Bind : Runtime.Method_Cache;

   function Get_Text_Document
     (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol)
     return Godot.GDScriptTextDocument.GDScriptTextDocument'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Text_Document_Bind, "GDScriptLanguageProtocol", "get_text_document", 770545799,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GDScriptTextDocument.GDScriptTextDocument'Class (Runtime.Wrap (Result,
         Godot.GDScriptTextDocument.GDScriptTextDocument'Tag, Counted => True, Owned => True));
   end Get_Text_Document;

   Get_Workspace_Bind : Runtime.Method_Cache;

   function Get_Workspace
     (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol)
     return Godot.GDScriptWorkspace.GDScriptWorkspace'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Workspace_Bind, "GDScriptLanguageProtocol", "get_workspace", 969295246, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GDScriptWorkspace.GDScriptWorkspace'Class (Runtime.Wrap (Result,
         Godot.GDScriptWorkspace.GDScriptWorkspace'Tag, Counted => True, Owned => True));
   end Get_Workspace;

   Is_Smart_Resolve_Enabled_Bind : Runtime.Method_Cache;

   function Is_Smart_Resolve_Enabled (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Smart_Resolve_Enabled_Bind, "GDScriptLanguageProtocol", "is_smart_resolve_enabled", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Smart_Resolve_Enabled;

   Is_Initialized_Bind : Runtime.Method_Cache;

   function Is_Initialized (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Initialized_Bind, "GDScriptLanguageProtocol", "is_initialized", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Initialized;

   Initialize_Bind : Runtime.Method_Cache;

   function Initialize
     (Self   : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol;
      Params : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Initialize_Bind, "GDScriptLanguageProtocol", "initialize", 3762224011, Godot.Handle (Self),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Initialize;

   Initialized_Bind : Runtime.Method_Cache;

   procedure Initialized (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol; Params : Godot.Variant) is
   begin
      Runtime.Call (Initialized_Bind, "GDScriptLanguageProtocol", "initialized", 1114965689, Godot.Handle (Self),
         [Params.Value.Native'Address], System.Null_Address);
   end Initialized;

   On_Client_Connected_Bind : Runtime.Method_Cache;

   function On_Client_Connected
     (Self : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (On_Client_Connected_Bind, "GDScriptLanguageProtocol", "on_client_connected", 166280745,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end On_Client_Connected;

   On_Client_Disconnected_Bind : Runtime.Method_Cache;

   procedure On_Client_Disconnected
     (Self      : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol;
      Client_Id : Integer) is
      Client_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Client_Id);
   begin
      Runtime.Call (On_Client_Disconnected_Bind, "GDScriptLanguageProtocol", "on_client_disconnected", 1286410249,
         Godot.Handle (Self), [Client_Id_Argument'Address], System.Null_Address);
   end On_Client_Disconnected;

   Notify_Client_Bind : Runtime.Method_Cache;

   procedure Notify_Client
     (Self      : Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol;
      Method    : Godot.GString;
      Params    : Godot.Variant := Godot.NIL;
      Client_Id : Integer := -1) is
      Client_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Client_Id);
   begin
      Runtime.Call (Notify_Client_Bind, "GDScriptLanguageProtocol", "notify_client", 2511212011, Godot.Handle (Self),
         [Method.Value.Native'Address, Params.Value.Native'Address, Client_Id_Argument'Address], System.Null_Address);
   end Notify_Client;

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
         Class := Registry.New_Class (Name, "GDScriptLanguageProtocol", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GDScriptLanguageProtocol", Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.GDScriptLanguageProtocol;
