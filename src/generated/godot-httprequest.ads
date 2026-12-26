--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Signals;
limited with Godot.HTTPClient;
limited with Godot.InputEvent;
limited with Godot.TLSOptions;

package Godot.HTTPRequest is

   type HTTPRequest is new Godot.Node.Node with null record;

   type Result is
     (RESULT_SUCCESS,
      RESULT_CHUNKED_BODY_SIZE_MISMATCH,
      RESULT_CANT_CONNECT,
      RESULT_CANT_RESOLVE,
      RESULT_CONNECTION_ERROR,
      RESULT_TLS_HANDSHAKE_ERROR,
      RESULT_NO_RESPONSE,
      RESULT_BODY_SIZE_LIMIT_EXCEEDED,
      RESULT_BODY_DECOMPRESS_FAILED,
      RESULT_REQUEST_FAILED,
      RESULT_DOWNLOAD_FILE_CANT_OPEN,
      RESULT_DOWNLOAD_FILE_WRITE_ERROR,
      RESULT_REDIRECT_LIMIT_REACHED,
      RESULT_TIMEOUT);
   for Result use
     (RESULT_SUCCESS => 0,
      RESULT_CHUNKED_BODY_SIZE_MISMATCH => 1,
      RESULT_CANT_CONNECT => 2,
      RESULT_CANT_RESOLVE => 3,
      RESULT_CONNECTION_ERROR => 4,
      RESULT_TLS_HANDSHAKE_ERROR => 5,
      RESULT_NO_RESPONSE => 6,
      RESULT_BODY_SIZE_LIMIT_EXCEEDED => 7,
      RESULT_BODY_DECOMPRESS_FAILED => 8,
      RESULT_REQUEST_FAILED => 9,
      RESULT_DOWNLOAD_FILE_CANT_OPEN => 10,
      RESULT_DOWNLOAD_FILE_WRITE_ERROR => 11,
      RESULT_REDIRECT_LIMIT_REACHED => 12,
      RESULT_TIMEOUT => 13);
   for Result'Size use 64;

   --  A new HTTPRequest, like HTTPRequest.new () in GDScript.
   function Create return HTTPRequest'Class;

   function Request
     (Self           : Godot.HTTPRequest.HTTPRequest;
      Url            : Godot.GString;
      Custom_Headers : Godot.PackedStringArray := Godot.Empty;
      Method_Value   : Godot.HTTPClient.Method;
      Request_Data   : Godot.GString := "") return Godot.Global_Scope.Error;

   --  Request, raising Godot_Error unless the result is OK.
   procedure Request
     (Self           : Godot.HTTPRequest.HTTPRequest;
      Url            : Godot.GString;
      Custom_Headers : Godot.PackedStringArray := Godot.Empty;
      Method_Value   : Godot.HTTPClient.Method;
      Request_Data   : Godot.GString := "");

   --  Request with Method_Value at its default.
   function Request
     (Self           : Godot.HTTPRequest.HTTPRequest;
      Url            : Godot.GString;
      Custom_Headers : Godot.PackedStringArray := Godot.Empty;
      Request_Data   : Godot.GString := "") return Godot.Global_Scope.Error;

   --  Request, raising Godot_Error unless the result is OK.
   procedure Request
     (Self           : Godot.HTTPRequest.HTTPRequest;
      Url            : Godot.GString;
      Custom_Headers : Godot.PackedStringArray := Godot.Empty;
      Request_Data   : Godot.GString := "");

   function Request_Raw
     (Self             : Godot.HTTPRequest.HTTPRequest;
      Url              : Godot.GString;
      Custom_Headers   : Godot.PackedStringArray := Godot.Empty;
      Method_Value     : Godot.HTTPClient.Method;
      Request_Data_Raw : Godot.PackedByteArray := Godot.Empty) return Godot.Global_Scope.Error;

   --  Request_Raw, raising Godot_Error unless the result is OK.
   procedure Request_Raw
     (Self             : Godot.HTTPRequest.HTTPRequest;
      Url              : Godot.GString;
      Custom_Headers   : Godot.PackedStringArray := Godot.Empty;
      Method_Value     : Godot.HTTPClient.Method;
      Request_Data_Raw : Godot.PackedByteArray := Godot.Empty);

   --  Request_Raw with Method_Value at its default.
   function Request_Raw
     (Self             : Godot.HTTPRequest.HTTPRequest;
      Url              : Godot.GString;
      Custom_Headers   : Godot.PackedStringArray := Godot.Empty;
      Request_Data_Raw : Godot.PackedByteArray := Godot.Empty) return Godot.Global_Scope.Error;

   --  Request_Raw, raising Godot_Error unless the result is OK.
   procedure Request_Raw
     (Self             : Godot.HTTPRequest.HTTPRequest;
      Url              : Godot.GString;
      Custom_Headers   : Godot.PackedStringArray := Godot.Empty;
      Request_Data_Raw : Godot.PackedByteArray := Godot.Empty);

   procedure Cancel_Request (Self : Godot.HTTPRequest.HTTPRequest);

   procedure Set_Tls_Options
     (Self           : Godot.HTTPRequest.HTTPRequest;
      Client_Options : Godot.TLSOptions.TLSOptions'Class);

   function Get_Http_Client_Status (Self : Godot.HTTPRequest.HTTPRequest) return Godot.HTTPClient.Status;

   procedure Set_Use_Threads (Self : Godot.HTTPRequest.HTTPRequest; Enable : Boolean);

   function Is_Using_Threads (Self : Godot.HTTPRequest.HTTPRequest) return Boolean;

   procedure Set_Accept_Gzip (Self : Godot.HTTPRequest.HTTPRequest; Enable : Boolean);

   function Is_Accepting_Gzip (Self : Godot.HTTPRequest.HTTPRequest) return Boolean;

   procedure Set_Body_Size_Limit (Self : Godot.HTTPRequest.HTTPRequest; Bytes : Integer);

   function Get_Body_Size_Limit (Self : Godot.HTTPRequest.HTTPRequest) return Integer;

   procedure Set_Max_Redirects (Self : Godot.HTTPRequest.HTTPRequest; Amount : Integer);

   function Get_Max_Redirects (Self : Godot.HTTPRequest.HTTPRequest) return Integer;

   procedure Set_Download_File (Self : Godot.HTTPRequest.HTTPRequest; Path : Godot.GString);

   function Get_Download_File (Self : Godot.HTTPRequest.HTTPRequest) return Godot.GString;

   procedure Set_Keep_Partial_Download (Self : Godot.HTTPRequest.HTTPRequest; Enabled : Boolean);

   function Is_Keeping_Partial_Download (Self : Godot.HTTPRequest.HTTPRequest) return Boolean;

   procedure Set_Append_To_Download_File (Self : Godot.HTTPRequest.HTTPRequest; Enabled : Boolean);

   function Is_Appending_To_Download_File (Self : Godot.HTTPRequest.HTTPRequest) return Boolean;

   function Get_Downloaded_Bytes (Self : Godot.HTTPRequest.HTTPRequest) return Integer;

   function Get_Body_Size (Self : Godot.HTTPRequest.HTTPRequest) return Integer;

   procedure Set_Timeout (Self : Godot.HTTPRequest.HTTPRequest; Timeout : Long_Float);

   function Get_Timeout (Self : Godot.HTTPRequest.HTTPRequest) return Long_Float;

   procedure Set_Download_Chunk_Size (Self : Godot.HTTPRequest.HTTPRequest; Chunk_Size : Integer);

   function Get_Download_Chunk_Size (Self : Godot.HTTPRequest.HTTPRequest) return Integer;

   procedure Set_Http_Proxy
     (Self : Godot.HTTPRequest.HTTPRequest;
      Host : Godot.GString;
      Port : Integer);

   procedure Set_Https_Proxy
     (Self : Godot.HTTPRequest.HTTPRequest;
      Host : Godot.GString;
      Port : Integer);

   --  Make Extended, an Ada type derived from HTTPRequest, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.HTTPRequest.HTTPRequest with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "HTTPRequest", Runs_In_Editor, Notification);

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

end Godot.HTTPRequest;
