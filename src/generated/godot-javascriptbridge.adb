--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.JavaScriptObject;
with Godot.Runtime;
with Interfaces;
with System;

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


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("JavaScriptBridge", Godot.JavaScriptBridge.JavaScriptBridge'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.JavaScriptBridge;
