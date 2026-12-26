--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.StreamPeer;
with Godot.TLSOptions;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.HTTPClient is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.HTTPClient.HTTPClient do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return HTTPClient'Class is
   begin
      return HTTPClient'Class (Runtime.Construct_Object ("HTTPClient", HTTPClient'Tag));
   end Create;

   Connect_To_Host_Bind : Runtime.Method_Cache;

   function Connect_To_Host
     (Self        : Godot.HTTPClient.HTTPClient;
      Host        : Godot.GString;
      Port        : Integer := -1;
      Tls_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Tls_Options_Argument : aliased constant System.Address := Godot.Handle (Tls_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_To_Host_Bind, "HTTPClient", "connect_to_host", 504540374,
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Port_Argument'Address,
         Tls_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Host;

   procedure Connect_To_Host
     (Self        : Godot.HTTPClient.HTTPClient;
      Host        : Godot.GString;
      Port        : Integer := -1;
      Tls_Options : Godot.TLSOptions.TLSOptions'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Connect_To_Host (Self => Self, Host => Host, Port => Port,
        Tls_Options => Tls_Options);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "HTTPClient.connect_to_host: " & Status_Of_Call'Image;
      end if;
   end Connect_To_Host;

   function Connect_To_Host
     (Self : Godot.HTTPClient.HTTPClient;
      Host : Godot.GString;
      Port : Integer := -1) return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Tls_Options_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_To_Host_Bind, "HTTPClient", "connect_to_host", 504540374,
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Port_Argument'Address,
         Tls_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Host;

   procedure Connect_To_Host
     (Self : Godot.HTTPClient.HTTPClient;
      Host : Godot.GString;
      Port : Integer := -1) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Connect_To_Host (Self => Self, Host => Host, Port => Port);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "HTTPClient.connect_to_host: " & Status_Of_Call'Image;
      end if;
   end Connect_To_Host;

   Set_Connection_Bind : Runtime.Method_Cache;

   procedure Set_Connection (Self : Godot.HTTPClient.HTTPClient; Connection : Godot.StreamPeer.StreamPeer'Class) is
      Connection_Argument : aliased constant System.Address := Godot.Handle (Connection);
   begin
      Runtime.Call (Set_Connection_Bind, "HTTPClient", "set_connection", 3281897016,
         Runtime.Not_Null (Godot.Handle (Self)), [Connection_Argument'Address], System.Null_Address);
   end Set_Connection;

   Get_Connection_Bind : Runtime.Method_Cache;

   function Get_Connection (Self : Godot.HTTPClient.HTTPClient) return Godot.StreamPeer.StreamPeer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Connection_Bind, "HTTPClient", "get_connection", 2741655269,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StreamPeer.StreamPeer'Class (Runtime.Wrap (Result, Godot.StreamPeer.StreamPeer'Tag, Owned => True));
   end Get_Connection;

   Request_Raw_Bind : Runtime.Method_Cache;

   function Request_Raw
     (Self         : Godot.HTTPClient.HTTPClient;
      Method_Value : Godot.HTTPClient.Method;
      Url          : Godot.GString;
      Headers      : Godot.PackedStringArray;
      Body_Value   : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Method_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.HTTPClient.Method'Enum_Rep (Method_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Request_Raw_Bind, "HTTPClient", "request_raw", 540161961, Runtime.Not_Null (Godot.Handle (Self)),
         [Method_Value_Argument'Address, Url.Value.Native'Address, Headers.Value.Native'Address,
         Body_Value.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Request_Raw;

   procedure Request_Raw
     (Self         : Godot.HTTPClient.HTTPClient;
      Method_Value : Godot.HTTPClient.Method;
      Url          : Godot.GString;
      Headers      : Godot.PackedStringArray;
      Body_Value   : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Request_Raw (Self => Self, Method_Value => Method_Value,
        Url => Url, Headers => Headers, Body_Value => Body_Value);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "HTTPClient.request_raw: " & Status_Of_Call'Image;
      end if;
   end Request_Raw;

   Request_Bind : Runtime.Method_Cache;

   function Request
     (Self         : Godot.HTTPClient.HTTPClient;
      Method_Value : Godot.HTTPClient.Method;
      Url          : Godot.GString;
      Headers      : Godot.PackedStringArray;
      Body_Value   : Godot.GString := "") return Godot.Global_Scope.Error is
      Method_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.HTTPClient.Method'Enum_Rep (Method_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Request_Bind, "HTTPClient", "request", 3778990155, Runtime.Not_Null (Godot.Handle (Self)),
         [Method_Value_Argument'Address, Url.Value.Native'Address, Headers.Value.Native'Address,
         Body_Value.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Request;

   procedure Request
     (Self         : Godot.HTTPClient.HTTPClient;
      Method_Value : Godot.HTTPClient.Method;
      Url          : Godot.GString;
      Headers      : Godot.PackedStringArray;
      Body_Value   : Godot.GString := "") is
      Status_Of_Call : constant Godot.Global_Scope.Error := Request (Self => Self, Method_Value => Method_Value,
        Url => Url, Headers => Headers, Body_Value => Body_Value);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "HTTPClient.request: " & Status_Of_Call'Image;
      end if;
   end Request;

   Close_Bind : Runtime.Method_Cache;

   procedure Close (Self : Godot.HTTPClient.HTTPClient) is
   begin
      Runtime.Call (Close_Bind, "HTTPClient", "close", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Close;

   Has_Response_Bind : Runtime.Method_Cache;

   function Has_Response (Self : Godot.HTTPClient.HTTPClient) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Response_Bind, "HTTPClient", "has_response", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Response;

   Is_Response_Chunked_Bind : Runtime.Method_Cache;

   function Is_Response_Chunked (Self : Godot.HTTPClient.HTTPClient) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Response_Chunked_Bind, "HTTPClient", "is_response_chunked", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Response_Chunked;

   Get_Response_Code_Bind : Runtime.Method_Cache;

   function Get_Response_Code (Self : Godot.HTTPClient.HTTPClient) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Response_Code_Bind, "HTTPClient", "get_response_code", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Response_Code;

   Get_Response_Headers_Bind : Runtime.Method_Cache;

   function Get_Response_Headers (Self : Godot.HTTPClient.HTTPClient) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Response_Headers_Bind, "HTTPClient", "get_response_headers", 2981934095,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Response_Headers;

   Get_Response_Headers_As_Dictionary_Bind : Runtime.Method_Cache;

   function Get_Response_Headers_As_Dictionary (Self : Godot.HTTPClient.HTTPClient) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Response_Headers_As_Dictionary_Bind, "HTTPClient", "get_response_headers_as_dictionary",
         2382534195, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Response_Headers_As_Dictionary;

   Get_Response_Body_Length_Bind : Runtime.Method_Cache;

   function Get_Response_Body_Length (Self : Godot.HTTPClient.HTTPClient) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Response_Body_Length_Bind, "HTTPClient", "get_response_body_length", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Response_Body_Length;

   Read_Response_Body_Chunk_Bind : Runtime.Method_Cache;

   function Read_Response_Body_Chunk (Self : Godot.HTTPClient.HTTPClient) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Read_Response_Body_Chunk_Bind, "HTTPClient", "read_response_body_chunk", 2115431945,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Read_Response_Body_Chunk;

   Set_Read_Chunk_Size_Bind : Runtime.Method_Cache;

   procedure Set_Read_Chunk_Size (Self : Godot.HTTPClient.HTTPClient; Bytes : Integer) is
      Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bytes);
   begin
      Runtime.Call (Set_Read_Chunk_Size_Bind, "HTTPClient", "set_read_chunk_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Bytes_Argument'Address], System.Null_Address);
   end Set_Read_Chunk_Size;

   Get_Read_Chunk_Size_Bind : Runtime.Method_Cache;

   function Get_Read_Chunk_Size (Self : Godot.HTTPClient.HTTPClient) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Read_Chunk_Size_Bind, "HTTPClient", "get_read_chunk_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Read_Chunk_Size;

   Set_Blocking_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Blocking_Mode (Self : Godot.HTTPClient.HTTPClient; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Blocking_Mode_Bind, "HTTPClient", "set_blocking_mode", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Blocking_Mode;

   Is_Blocking_Mode_Enabled_Bind : Runtime.Method_Cache;

   function Is_Blocking_Mode_Enabled (Self : Godot.HTTPClient.HTTPClient) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Blocking_Mode_Enabled_Bind, "HTTPClient", "is_blocking_mode_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Blocking_Mode_Enabled;

   Get_Status_Bind : Runtime.Method_Cache;

   function Get_Status (Self : Godot.HTTPClient.HTTPClient) return Godot.HTTPClient.Status is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Status_Bind, "HTTPClient", "get_status", 1426656811, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.HTTPClient.Status'Enum_Val (Result);
   end Get_Status;

   Poll_Bind : Runtime.Method_Cache;

   function Poll (Self : Godot.HTTPClient.HTTPClient) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Poll_Bind, "HTTPClient", "poll", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Poll;

   procedure Poll (Self : Godot.HTTPClient.HTTPClient) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Poll (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "HTTPClient.poll: " & Status_Of_Call'Image;
      end if;
   end Poll;

   Set_Http_Proxy_Bind : Runtime.Method_Cache;

   procedure Set_Http_Proxy
     (Self : Godot.HTTPClient.HTTPClient;
      Host : Godot.GString;
      Port : Integer) is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
   begin
      Runtime.Call (Set_Http_Proxy_Bind, "HTTPClient", "set_http_proxy", 2956805083,
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Port_Argument'Address],
         System.Null_Address);
   end Set_Http_Proxy;

   Set_Https_Proxy_Bind : Runtime.Method_Cache;

   procedure Set_Https_Proxy
     (Self : Godot.HTTPClient.HTTPClient;
      Host : Godot.GString;
      Port : Integer) is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
   begin
      Runtime.Call (Set_Https_Proxy_Bind, "HTTPClient", "set_https_proxy", 2956805083,
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Port_Argument'Address],
         System.Null_Address);
   end Set_Https_Proxy;

   Query_String_From_Dict_Bind : Runtime.Method_Cache;

   function Query_String_From_Dict
     (Self   : Godot.HTTPClient.HTTPClient;
      Fields : Godot.Dictionary) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Query_String_From_Dict_Bind, "HTTPClient", "query_string_from_dict", 2538086567,
         Runtime.Not_Null (Godot.Handle (Self)), [Fields.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Query_String_From_Dict;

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
         Class := Registry.New_Class (Name, "HTTPClient", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("HTTPClient", Godot.HTTPClient.HTTPClient'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.HTTPClient;
