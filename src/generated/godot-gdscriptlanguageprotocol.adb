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

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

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
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Typed_Property is

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
         begin
            Add_Property
              (Property, Kind, Get_Thunk'Unrestricted_Access, Set_Thunk'Unrestricted_Access, Hint, Hint_String,
               Usage);
         end Add;

      end Typed_Property;

      package body Function_0 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Call (Self));
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS, Result => Result_Kind);
         end Add;

      end Function_0;

      package body Function_1 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)], Result => Result_Kind);
         end Add;

      end Function_1;

      package body Function_2 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)],
              Result => Result_Kind);
         end Add;

      end Function_2;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add;

      end Procedure_0;

      package body Procedure_1 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)]);
         end Add;

      end Procedure_1;

      package body Procedure_2 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)]);
         end Add;

      end Procedure_2;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GDScriptLanguageProtocol", Godot.GDScriptLanguageProtocol.GDScriptLanguageProtocol'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.GDScriptLanguageProtocol;
