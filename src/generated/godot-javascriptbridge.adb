--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.JavaScriptObject;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.JavaScriptBridge is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.JavaScriptBridge.JavaScriptBridge do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return JavaScriptBridge is
   begin
      return JavaScriptBridge (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "JavaScriptBridge"),
        JavaScriptBridge'Tag, Owned => False));
   end Singleton;

   Eval_Bind : Runtime.Method_Cache;

   function Eval
     (Self                         : Godot.JavaScriptBridge.JavaScriptBridge;
      Code                         : Godot.GString;
      Use_Global_Execution_Context : Boolean := False) return Godot.Variant is
      Use_Global_Execution_Context_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Use_Global_Execution_Context);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Eval_Bind, "JavaScriptBridge", "eval", 218087648, Runtime.Not_Null (Godot.Handle (Self)),
         [Code.Value.Native'Address, Use_Global_Execution_Context_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Eval;

   Get_Interface_Bind : Runtime.Method_Cache;

   function Get_Interface
     (Self            : Godot.JavaScriptBridge.JavaScriptBridge;
      Interface_Value : Godot.GString) return Godot.JavaScriptObject.JavaScriptObject'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Interface_Bind, "JavaScriptBridge", "get_interface", 1355533281,
         Runtime.Not_Null (Godot.Handle (Self)), [Interface_Value.Value.Native'Address], Result'Address);
      return Godot.JavaScriptObject.JavaScriptObject'Class (Runtime.Wrap (Result,
         Godot.JavaScriptObject.JavaScriptObject'Tag, Owned => True));
   end Get_Interface;

   Create_Callback_Bind : Runtime.Method_Cache;

   function Create_Callback
     (Self           : Godot.JavaScriptBridge.JavaScriptBridge;
      Callable_Value : Godot.Callable) return Godot.JavaScriptObject.JavaScriptObject'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Callback_Bind, "JavaScriptBridge", "create_callback", 422818440,
         Runtime.Not_Null (Godot.Handle (Self)), [Callable_Value.Value.Native'Address], Result'Address);
      return Godot.JavaScriptObject.JavaScriptObject'Class (Runtime.Wrap (Result,
         Godot.JavaScriptObject.JavaScriptObject'Tag, Owned => True));
   end Create_Callback;

   Is_Js_Buffer_Bind : Runtime.Method_Cache;

   function Is_Js_Buffer
     (Self              : Godot.JavaScriptBridge.JavaScriptBridge;
      Javascript_Object : Godot.JavaScriptObject.JavaScriptObject'Class) return Boolean is
      Javascript_Object_Argument : aliased constant System.Address := Godot.Handle (Javascript_Object);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Js_Buffer_Bind, "JavaScriptBridge", "is_js_buffer", 821968997,
         Runtime.Not_Null (Godot.Handle (Self)), [Javascript_Object_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Js_Buffer;

   Js_Buffer_To_Packed_Byte_Array_Bind : Runtime.Method_Cache;

   function Js_Buffer_To_Packed_Byte_Array
     (Self              : Godot.JavaScriptBridge.JavaScriptBridge;
      Javascript_Buffer : Godot.JavaScriptObject.JavaScriptObject'Class) return Godot.PackedByteArray is
      Javascript_Buffer_Argument : aliased constant System.Address := Godot.Handle (Javascript_Buffer);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Js_Buffer_To_Packed_Byte_Array_Bind, "JavaScriptBridge", "js_buffer_to_packed_byte_array",
         64409880, Runtime.Not_Null (Godot.Handle (Self)), [Javascript_Buffer_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Js_Buffer_To_Packed_Byte_Array;

   Create_Object_Bind : Runtime.Method_Cache;

   function Create_Object
     (Self      : Godot.JavaScriptBridge.JavaScriptBridge;
      Object    : Godot.GString;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant is
      Variants : constant Godot.Variant_Array := Godot.Variant_Array'[Godot.To_Variant (Object)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Create_Object_Bind, "JavaScriptBridge", "create_object", 3093893586,
         Runtime.Not_Null (Godot.Handle (Self)), Godot.Addresses (Variants), Result.Value.Native'Address);
      return Result;
   end Create_Object;

   Download_Buffer_Bind : Runtime.Method_Cache;

   procedure Download_Buffer
     (Self   : Godot.JavaScriptBridge.JavaScriptBridge;
      Buffer : Godot.PackedByteArray;
      Name   : Godot.GString;
      Mime   : Godot.GString := "application/octet-stream") is
   begin
      Runtime.Call (Download_Buffer_Bind, "JavaScriptBridge", "download_buffer", 3352272093,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer.Value.Native'Address, Name.Value.Native'Address,
         Mime.Value.Native'Address], System.Null_Address);
   end Download_Buffer;

   Pwa_Needs_Update_Bind : Runtime.Method_Cache;

   function Pwa_Needs_Update (Self : Godot.JavaScriptBridge.JavaScriptBridge) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Pwa_Needs_Update_Bind, "JavaScriptBridge", "pwa_needs_update", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Pwa_Needs_Update;

   Pwa_Update_Bind : Runtime.Method_Cache;

   function Pwa_Update (Self : Godot.JavaScriptBridge.JavaScriptBridge) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Pwa_Update_Bind, "JavaScriptBridge", "pwa_update", 166280745,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Pwa_Update;

   procedure Pwa_Update (Self : Godot.JavaScriptBridge.JavaScriptBridge) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Pwa_Update (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "JavaScriptBridge.pwa_update: " & Status_Of_Call'Image;
      end if;
   end Pwa_Update;

   Force_Fs_Sync_Bind : Runtime.Method_Cache;

   procedure Force_Fs_Sync (Self : Godot.JavaScriptBridge.JavaScriptBridge) is
   begin
      Runtime.Call (Force_Fs_Sync_Bind, "JavaScriptBridge", "force_fs_sync", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Force_Fs_Sync;

   function Eval (Code : Godot.GString; Use_Global_Execution_Context : Boolean := False) return Godot.Variant is
   begin
      return Eval (Singleton, Code => Code, Use_Global_Execution_Context => Use_Global_Execution_Context);
   end Eval;

   function Get_Interface (Interface_Value : Godot.GString) return Godot.JavaScriptObject.JavaScriptObject'Class is
   begin
      return Get_Interface (Singleton, Interface_Value => Interface_Value);
   end Get_Interface;

   function Create_Callback (Callable_Value : Godot.Callable) return Godot.JavaScriptObject.JavaScriptObject'Class is
   begin
      return Create_Callback (Singleton, Callable_Value => Callable_Value);
   end Create_Callback;

   function Is_Js_Buffer (Javascript_Object : Godot.JavaScriptObject.JavaScriptObject'Class) return Boolean is
   begin
      return Is_Js_Buffer (Singleton, Javascript_Object => Javascript_Object);
   end Is_Js_Buffer;

   function Js_Buffer_To_Packed_Byte_Array
     (Javascript_Buffer : Godot.JavaScriptObject.JavaScriptObject'Class) return Godot.PackedByteArray is
   begin
      return Js_Buffer_To_Packed_Byte_Array (Singleton, Javascript_Buffer => Javascript_Buffer);
   end Js_Buffer_To_Packed_Byte_Array;

   function Create_Object
     (Object    : Godot.GString;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant is
   begin
      return Create_Object (Singleton, Object => Object, Arguments => Arguments);
   end Create_Object;

   procedure Download_Buffer
     (Buffer : Godot.PackedByteArray;
      Name   : Godot.GString;
      Mime   : Godot.GString := "application/octet-stream") is
   begin
      Download_Buffer (Singleton, Buffer => Buffer, Name => Name, Mime => Mime);
   end Download_Buffer;

   function Pwa_Needs_Update return Boolean is
   begin
      return Pwa_Needs_Update (Singleton);
   end Pwa_Needs_Update;

   function Pwa_Update return Godot.Global_Scope.Error is
   begin
      return Pwa_Update (Singleton);
   end Pwa_Update;

   procedure Pwa_Update is
   begin
      Pwa_Update (Singleton);
   end Pwa_Update;

   procedure Force_Fs_Sync is
   begin
      Force_Fs_Sync (Singleton);
   end Force_Fs_Sync;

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
         Class := Registry.New_Class (Name, "JavaScriptBridge", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("JavaScriptBridge", Godot.JavaScriptBridge.JavaScriptBridge'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.JavaScriptBridge;
