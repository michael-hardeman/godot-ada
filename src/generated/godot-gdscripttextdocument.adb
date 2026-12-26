--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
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
      return GDScriptTextDocument'Class (Runtime.Construct_Object ("GDScriptTextDocument", GDScriptTextDocument'Tag));
   end Create;

   Show_Native_Symbol_In_Editor_Bind : Runtime.Method_Cache;

   procedure Show_Native_Symbol_In_Editor
     (Self      : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Symbol_Id : Godot.GString) is
   begin
      Runtime.Call (Show_Native_Symbol_In_Editor_Bind, "GDScriptTextDocument", "show_native_symbol_in_editor",
         83702148, Runtime.Not_Null (Godot.Handle (Self)), [Symbol_Id.Value.Native'Address], System.Null_Address);
   end Show_Native_Symbol_In_Editor;

   Did_Open_Bind : Runtime.Method_Cache;

   procedure Did_Open (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant) is
   begin
      Runtime.Call (Did_Open_Bind, "GDScriptTextDocument", "didOpen", 1114965689,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], System.Null_Address);
   end Did_Open;

   Did_Close_Bind : Runtime.Method_Cache;

   procedure Did_Close (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant) is
   begin
      Runtime.Call (Did_Close_Bind, "GDScriptTextDocument", "didClose", 1114965689,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], System.Null_Address);
   end Did_Close;

   Did_Change_Bind : Runtime.Method_Cache;

   procedure Did_Change (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant) is
   begin
      Runtime.Call (Did_Change_Bind, "GDScriptTextDocument", "didChange", 1114965689,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], System.Null_Address);
   end Did_Change;

   Will_Save_Wait_Until_Bind : Runtime.Method_Cache;

   procedure Will_Save_Wait_Until (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant) is
   begin
      Runtime.Call (Will_Save_Wait_Until_Bind, "GDScriptTextDocument", "willSaveWaitUntil", 1114965689,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], System.Null_Address);
   end Will_Save_Wait_Until;

   Did_Save_Bind : Runtime.Method_Cache;

   procedure Did_Save (Self : Godot.GDScriptTextDocument.GDScriptTextDocument; Params : Godot.Variant) is
   begin
      Runtime.Call (Did_Save_Bind, "GDScriptTextDocument", "didSave", 1114965689,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], System.Null_Address);
   end Did_Save;

   Native_Symbol_Bind : Runtime.Method_Cache;

   function Native_Symbol
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Native_Symbol_Bind, "GDScriptTextDocument", "nativeSymbol", 3762224011,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Native_Symbol;

   Document_Symbol_Bind : Runtime.Method_Cache;

   function Document_Symbol
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Document_Symbol_Bind, "GDScriptTextDocument", "documentSymbol", 3877611628,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Document_Symbol;

   Completion_Bind : Runtime.Method_Cache;

   function Completion
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Completion_Bind, "GDScriptTextDocument", "completion", 3877611628,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Completion;

   Resolve_Bind : Runtime.Method_Cache;

   function Resolve
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Resolve_Bind, "GDScriptTextDocument", "resolve", 1333564645,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Resolve;

   Rename_Bind : Runtime.Method_Cache;

   function Rename
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Rename_Bind, "GDScriptTextDocument", "rename", 1333564645, Runtime.Not_Null (Godot.Handle (Self)),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Rename;

   Prepare_Rename_Bind : Runtime.Method_Cache;

   function Prepare_Rename
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Prepare_Rename_Bind, "GDScriptTextDocument", "prepareRename", 3762224011,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Prepare_Rename;

   References_Bind : Runtime.Method_Cache;

   function References
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (References_Bind, "GDScriptTextDocument", "references", 3877611628,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end References;

   Document_Link_Bind : Runtime.Method_Cache;

   function Document_Link
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Document_Link_Bind, "GDScriptTextDocument", "documentLink", 3877611628,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Document_Link;

   Hover_Bind : Runtime.Method_Cache;

   function Hover
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Hover_Bind, "GDScriptTextDocument", "hover", 3762224011, Runtime.Not_Null (Godot.Handle (Self)),
         [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Hover;

   Definition_Bind : Runtime.Method_Cache;

   function Definition
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Definition_Bind, "GDScriptTextDocument", "definition", 3877611628,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Definition;

   Declaration_Bind : Runtime.Method_Cache;

   function Declaration
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Declaration_Bind, "GDScriptTextDocument", "declaration", 3762224011,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Declaration;

   Signature_Help_Bind : Runtime.Method_Cache;

   function Signature_Help
     (Self   : Godot.GDScriptTextDocument.GDScriptTextDocument;
      Params : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Signature_Help_Bind, "GDScriptTextDocument", "signatureHelp", 3762224011,
         Runtime.Not_Null (Godot.Handle (Self)), [Params.Value.Native'Address], Result.Value.Native'Address);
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
         Class := Registry.New_Class (Name, "GDScriptTextDocument", New_Instance'Unrestricted_Access,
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
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True, Result => Result);
      end Add_Method;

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

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GDScriptTextDocument", Godot.GDScriptTextDocument.GDScriptTextDocument'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.GDScriptTextDocument;
