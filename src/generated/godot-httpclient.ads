--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.StreamPeer;
limited with Godot.TLSOptions;

package Godot.HTTPClient is

   type HTTPClient is new Godot.RefCounted.RefCounted with null record;

   type Method is
     (METHOD_GET,
      METHOD_HEAD,
      METHOD_POST,
      METHOD_PUT,
      METHOD_DELETE,
      METHOD_OPTIONS,
      METHOD_TRACE,
      METHOD_CONNECT,
      METHOD_PATCH,
      METHOD_MAX);
   for Method use
     (METHOD_GET => 0,
      METHOD_HEAD => 1,
      METHOD_POST => 2,
      METHOD_PUT => 3,
      METHOD_DELETE => 4,
      METHOD_OPTIONS => 5,
      METHOD_TRACE => 6,
      METHOD_CONNECT => 7,
      METHOD_PATCH => 8,
      METHOD_MAX => 9);
   for Method'Size use 64;

   type Status is
     (STATUS_DISCONNECTED,
      STATUS_RESOLVING,
      STATUS_CANT_RESOLVE,
      STATUS_CONNECTING,
      STATUS_CANT_CONNECT,
      STATUS_CONNECTED,
      STATUS_REQUESTING,
      STATUS_BODY,
      STATUS_CONNECTION_ERROR,
      STATUS_TLS_HANDSHAKE_ERROR);
   for Status use
     (STATUS_DISCONNECTED => 0,
      STATUS_RESOLVING => 1,
      STATUS_CANT_RESOLVE => 2,
      STATUS_CONNECTING => 3,
      STATUS_CANT_CONNECT => 4,
      STATUS_CONNECTED => 5,
      STATUS_REQUESTING => 6,
      STATUS_BODY => 7,
      STATUS_CONNECTION_ERROR => 8,
      STATUS_TLS_HANDSHAKE_ERROR => 9);
   for Status'Size use 64;

   type ResponseCode is
     (RESPONSE_CONTINUE,
      RESPONSE_SWITCHING_PROTOCOLS,
      RESPONSE_PROCESSING,
      RESPONSE_OK,
      RESPONSE_CREATED,
      RESPONSE_ACCEPTED,
      RESPONSE_NON_AUTHORITATIVE_INFORMATION,
      RESPONSE_NO_CONTENT,
      RESPONSE_RESET_CONTENT,
      RESPONSE_PARTIAL_CONTENT,
      RESPONSE_MULTI_STATUS,
      RESPONSE_ALREADY_REPORTED,
      RESPONSE_IM_USED,
      RESPONSE_MULTIPLE_CHOICES,
      RESPONSE_MOVED_PERMANENTLY,
      RESPONSE_FOUND,
      RESPONSE_SEE_OTHER,
      RESPONSE_NOT_MODIFIED,
      RESPONSE_USE_PROXY,
      RESPONSE_SWITCH_PROXY,
      RESPONSE_TEMPORARY_REDIRECT,
      RESPONSE_PERMANENT_REDIRECT,
      RESPONSE_BAD_REQUEST,
      RESPONSE_UNAUTHORIZED,
      RESPONSE_PAYMENT_REQUIRED,
      RESPONSE_FORBIDDEN,
      RESPONSE_NOT_FOUND,
      RESPONSE_METHOD_NOT_ALLOWED,
      RESPONSE_NOT_ACCEPTABLE,
      RESPONSE_PROXY_AUTHENTICATION_REQUIRED,
      RESPONSE_REQUEST_TIMEOUT,
      RESPONSE_CONFLICT,
      RESPONSE_GONE,
      RESPONSE_LENGTH_REQUIRED,
      RESPONSE_PRECONDITION_FAILED,
      RESPONSE_REQUEST_ENTITY_TOO_LARGE,
      RESPONSE_REQUEST_URI_TOO_LONG,
      RESPONSE_UNSUPPORTED_MEDIA_TYPE,
      RESPONSE_REQUESTED_RANGE_NOT_SATISFIABLE,
      RESPONSE_EXPECTATION_FAILED,
      RESPONSE_IM_A_TEAPOT,
      RESPONSE_MISDIRECTED_REQUEST,
      RESPONSE_UNPROCESSABLE_ENTITY,
      RESPONSE_LOCKED,
      RESPONSE_FAILED_DEPENDENCY,
      RESPONSE_UPGRADE_REQUIRED,
      RESPONSE_PRECONDITION_REQUIRED,
      RESPONSE_TOO_MANY_REQUESTS,
      RESPONSE_REQUEST_HEADER_FIELDS_TOO_LARGE,
      RESPONSE_UNAVAILABLE_FOR_LEGAL_REASONS,
      RESPONSE_INTERNAL_SERVER_ERROR,
      RESPONSE_NOT_IMPLEMENTED,
      RESPONSE_BAD_GATEWAY,
      RESPONSE_SERVICE_UNAVAILABLE,
      RESPONSE_GATEWAY_TIMEOUT,
      RESPONSE_HTTP_VERSION_NOT_SUPPORTED,
      RESPONSE_VARIANT_ALSO_NEGOTIATES,
      RESPONSE_INSUFFICIENT_STORAGE,
      RESPONSE_LOOP_DETECTED,
      RESPONSE_NOT_EXTENDED,
      RESPONSE_NETWORK_AUTH_REQUIRED);
   for ResponseCode use
     (RESPONSE_CONTINUE => 100,
      RESPONSE_SWITCHING_PROTOCOLS => 101,
      RESPONSE_PROCESSING => 102,
      RESPONSE_OK => 200,
      RESPONSE_CREATED => 201,
      RESPONSE_ACCEPTED => 202,
      RESPONSE_NON_AUTHORITATIVE_INFORMATION => 203,
      RESPONSE_NO_CONTENT => 204,
      RESPONSE_RESET_CONTENT => 205,
      RESPONSE_PARTIAL_CONTENT => 206,
      RESPONSE_MULTI_STATUS => 207,
      RESPONSE_ALREADY_REPORTED => 208,
      RESPONSE_IM_USED => 226,
      RESPONSE_MULTIPLE_CHOICES => 300,
      RESPONSE_MOVED_PERMANENTLY => 301,
      RESPONSE_FOUND => 302,
      RESPONSE_SEE_OTHER => 303,
      RESPONSE_NOT_MODIFIED => 304,
      RESPONSE_USE_PROXY => 305,
      RESPONSE_SWITCH_PROXY => 306,
      RESPONSE_TEMPORARY_REDIRECT => 307,
      RESPONSE_PERMANENT_REDIRECT => 308,
      RESPONSE_BAD_REQUEST => 400,
      RESPONSE_UNAUTHORIZED => 401,
      RESPONSE_PAYMENT_REQUIRED => 402,
      RESPONSE_FORBIDDEN => 403,
      RESPONSE_NOT_FOUND => 404,
      RESPONSE_METHOD_NOT_ALLOWED => 405,
      RESPONSE_NOT_ACCEPTABLE => 406,
      RESPONSE_PROXY_AUTHENTICATION_REQUIRED => 407,
      RESPONSE_REQUEST_TIMEOUT => 408,
      RESPONSE_CONFLICT => 409,
      RESPONSE_GONE => 410,
      RESPONSE_LENGTH_REQUIRED => 411,
      RESPONSE_PRECONDITION_FAILED => 412,
      RESPONSE_REQUEST_ENTITY_TOO_LARGE => 413,
      RESPONSE_REQUEST_URI_TOO_LONG => 414,
      RESPONSE_UNSUPPORTED_MEDIA_TYPE => 415,
      RESPONSE_REQUESTED_RANGE_NOT_SATISFIABLE => 416,
      RESPONSE_EXPECTATION_FAILED => 417,
      RESPONSE_IM_A_TEAPOT => 418,
      RESPONSE_MISDIRECTED_REQUEST => 421,
      RESPONSE_UNPROCESSABLE_ENTITY => 422,
      RESPONSE_LOCKED => 423,
      RESPONSE_FAILED_DEPENDENCY => 424,
      RESPONSE_UPGRADE_REQUIRED => 426,
      RESPONSE_PRECONDITION_REQUIRED => 428,
      RESPONSE_TOO_MANY_REQUESTS => 429,
      RESPONSE_REQUEST_HEADER_FIELDS_TOO_LARGE => 431,
      RESPONSE_UNAVAILABLE_FOR_LEGAL_REASONS => 451,
      RESPONSE_INTERNAL_SERVER_ERROR => 500,
      RESPONSE_NOT_IMPLEMENTED => 501,
      RESPONSE_BAD_GATEWAY => 502,
      RESPONSE_SERVICE_UNAVAILABLE => 503,
      RESPONSE_GATEWAY_TIMEOUT => 504,
      RESPONSE_HTTP_VERSION_NOT_SUPPORTED => 505,
      RESPONSE_VARIANT_ALSO_NEGOTIATES => 506,
      RESPONSE_INSUFFICIENT_STORAGE => 507,
      RESPONSE_LOOP_DETECTED => 508,
      RESPONSE_NOT_EXTENDED => 510,
      RESPONSE_NETWORK_AUTH_REQUIRED => 511);
   for ResponseCode'Size use 64;

   --  A new HTTPClient, like HTTPClient.new () in GDScript.
   function Create return HTTPClient'Class;

   function Connect_To_Host
     (Self        : Godot.HTTPClient.HTTPClient;
      Host        : Godot.GString;
      Port        : Integer := -1;
      Tls_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Connect_To_Host, raising Godot_Error unless the result is OK.
   procedure Connect_To_Host
     (Self        : Godot.HTTPClient.HTTPClient;
      Host        : Godot.GString;
      Port        : Integer := -1;
      Tls_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Connect_To_Host with Tls_Options at its default.
   function Connect_To_Host
     (Self : Godot.HTTPClient.HTTPClient;
      Host : Godot.GString;
      Port : Integer := -1) return Godot.Global_Scope.Error;

   --  Connect_To_Host, raising Godot_Error unless the result is OK.
   procedure Connect_To_Host
     (Self : Godot.HTTPClient.HTTPClient;
      Host : Godot.GString;
      Port : Integer := -1);

   procedure Set_Connection (Self : Godot.HTTPClient.HTTPClient; Connection : Godot.StreamPeer.StreamPeer'Class);

   function Get_Connection (Self : Godot.HTTPClient.HTTPClient) return Godot.StreamPeer.StreamPeer'Class;

   function Request_Raw
     (Self         : Godot.HTTPClient.HTTPClient;
      Method_Value : Godot.HTTPClient.Method;
      Url          : Godot.GString;
      Headers      : Godot.PackedStringArray;
      Body_Value   : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Request_Raw, raising Godot_Error unless the result is OK.
   procedure Request_Raw
     (Self         : Godot.HTTPClient.HTTPClient;
      Method_Value : Godot.HTTPClient.Method;
      Url          : Godot.GString;
      Headers      : Godot.PackedStringArray;
      Body_Value   : Godot.PackedByteArray);

   function Request
     (Self         : Godot.HTTPClient.HTTPClient;
      Method_Value : Godot.HTTPClient.Method;
      Url          : Godot.GString;
      Headers      : Godot.PackedStringArray;
      Body_Value   : Godot.GString := "") return Godot.Global_Scope.Error;

   --  Request, raising Godot_Error unless the result is OK.
   procedure Request
     (Self         : Godot.HTTPClient.HTTPClient;
      Method_Value : Godot.HTTPClient.Method;
      Url          : Godot.GString;
      Headers      : Godot.PackedStringArray;
      Body_Value   : Godot.GString := "");

   procedure Close (Self : Godot.HTTPClient.HTTPClient);

   function Has_Response (Self : Godot.HTTPClient.HTTPClient) return Boolean;

   function Is_Response_Chunked (Self : Godot.HTTPClient.HTTPClient) return Boolean;

   function Get_Response_Code (Self : Godot.HTTPClient.HTTPClient) return Integer;

   function Get_Response_Headers (Self : Godot.HTTPClient.HTTPClient) return Godot.PackedStringArray;

   function Get_Response_Headers_As_Dictionary (Self : Godot.HTTPClient.HTTPClient) return Godot.Dictionary;

   function Get_Response_Body_Length (Self : Godot.HTTPClient.HTTPClient) return Long_Long_Integer;

   function Read_Response_Body_Chunk (Self : Godot.HTTPClient.HTTPClient) return Godot.PackedByteArray;

   procedure Set_Read_Chunk_Size (Self : Godot.HTTPClient.HTTPClient; Bytes : Integer);

   function Get_Read_Chunk_Size (Self : Godot.HTTPClient.HTTPClient) return Integer;

   procedure Set_Blocking_Mode (Self : Godot.HTTPClient.HTTPClient; Enabled : Boolean);

   function Is_Blocking_Mode_Enabled (Self : Godot.HTTPClient.HTTPClient) return Boolean;

   function Get_Status (Self : Godot.HTTPClient.HTTPClient) return Godot.HTTPClient.Status;

   function Poll (Self : Godot.HTTPClient.HTTPClient) return Godot.Global_Scope.Error;

   --  Poll, raising Godot_Error unless the result is OK.
   procedure Poll (Self : Godot.HTTPClient.HTTPClient);

   procedure Set_Http_Proxy
     (Self : Godot.HTTPClient.HTTPClient;
      Host : Godot.GString;
      Port : Integer);

   procedure Set_Https_Proxy
     (Self : Godot.HTTPClient.HTTPClient;
      Host : Godot.GString;
      Port : Integer);

   function Query_String_From_Dict
     (Self   : Godot.HTTPClient.HTTPClient;
      Fields : Godot.Dictionary) return Godot.GString;

   --  Make Extended, an Ada type derived from HTTPClient, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.HTTPClient.HTTPClient with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "HTTPClient", Runs_In_Editor, Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.HTTPClient;
