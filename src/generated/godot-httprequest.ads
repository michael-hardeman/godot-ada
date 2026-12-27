--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
with Godot.Signals;
limited with Godot.HTTPClient;
limited with Godot.InputEvent;
limited with Godot.TLSOptions;

package Godot.HTTPRequest is

   --  A node with the ability to send HTTP(S) requests.
   --
   --  A node with the ability to send HTTP requests. Uses HTTPClient internally.
   --  Can be used to make HTTP requests, i.e. download or upload files or web content via HTTP.
   --  Warning: See the notes and warnings on HTTPClient for limitations, especially regarding TLS security.
   --  Note: When exporting to Android, make sure to enable the INTERNET permission in the Android export preset
   --  before exporting the project or using remote deploy. Otherwise, network communication of any kind will be
   --  blocked by Android.
   --  Example: Contact a REST API and print one of its returned fields:
   --
   --    func _ready():
   --        # Create an HTTP request node and connect its completion signal.
   --        var http_request = HTTPRequest.new()
   --        add_child(http_request)
   --        http_request.request_completed.connect(self._http_request_completed)
   --
   --        # Perform a GET request. The URL below returns JSON as of writing.
   --        var error = http_request.request("https://httpbin.org/get")
   --        if error != OK:
   --            push_error("An error occurred in the HTTP request.")
   --
   --        # Perform a POST request. The URL below returns JSON as of writing.
   --        # Note: Don't make simultaneous requests using a single HTTPRequest node.
   --        # The snippet below is provided for reference only.
   --        var body = JSON.stringify({"name": "Godette"})
   --        error = http_request.request("https://httpbin.org/post", [], HTTPClient.METHOD_POST, body)
   --        if error != OK:
   --            push_error("An error occurred in the HTTP request.")
   --
   --    # Called when the HTTP request is completed.
   --    func _http_request_completed(result, response_code, headers, body):
   --        var json = JSON.new()
   --        json.parse(body.get_string_from_utf8())
   --        var response = json.get_data()
   --
   --        # Will print the user agent string used by the HTTPRequest node (as recognized by httpbin.org).
   --        print(response.headers["User-Agent"])
   --
   --  Example: Load an image using HTTPRequest and display it:
   --
   --    func _ready():
   --        # Create an HTTP request node and connect its completion signal.
   --        var http_request = HTTPRequest.new()
   --        add_child(http_request)
   --        http_request.request_completed.connect(self._http_request_completed)
   --
   --        # Perform the HTTP request. The URL below returns a PNG image as of writing.
   --        var error = http_request.request("https://placehold.co/512.png")
   --        if error != OK:
   --            push_error("An error occurred in the HTTP request.")
   --
   --    # Called when the HTTP request is completed.
   --    func _http_request_completed(result, response_code, headers, body):
   --        if result != HTTPRequest.RESULT_SUCCESS:
   --            push_error("Image couldn't be downloaded. Try a different image.")
   --
   --        var image = Image.new()
   --        var error = image.load_png_from_buffer(body)
   --        if error != OK:
   --            push_error("Couldn't load the image.")
   --
   --        var texture = ImageTexture.create_from_image(image)
   --
   --        # Display the image in a TextureRect node.
   --        var texture_rect = TextureRect.new()
   --        add_child(texture_rect)
   --        texture_rect.texture = texture
   --
   --  Note: HTTPRequest nodes will automatically handle decompression of response bodies. An Accept-Encoding
   --  header will be automatically added to each of your requests, unless one is already specified. Any response
   --  with a Content-Encoding: gzip header will automatically be decompressed and delivered to you as
   --  uncompressed bytes.
   type HTTPRequest is new Godot.Node.Node with null record;

   type Result is
      --  Request successful.
     (RESULT_SUCCESS,
      --  Request failed due to a mismatch between the expected and actual chunked body size during transfer.
      --  Possible causes include network errors, server misconfiguration, or issues with chunked encoding.
      RESULT_CHUNKED_BODY_SIZE_MISMATCH,
      --  Request failed while connecting.
      RESULT_CANT_CONNECT,
      --  Request failed while resolving.
      RESULT_CANT_RESOLVE,
      --  Request failed due to connection (read/write) error.
      RESULT_CONNECTION_ERROR,
      --  Request failed on TLS handshake.
      RESULT_TLS_HANDSHAKE_ERROR,
      --  Request does not have a response (yet).
      RESULT_NO_RESPONSE,
      --  Request exceeded its maximum size limit, see body_size_limit.
      RESULT_BODY_SIZE_LIMIT_EXCEEDED,
      --  Request failed due to an error while decompressing the response body. Possible causes include
      --  unsupported or incorrect compression format, corrupted data, or incomplete transfer.
      RESULT_BODY_DECOMPRESS_FAILED,
      --  Request failed (currently unused).
      RESULT_REQUEST_FAILED,
      --  HTTPRequest couldn't open the download file.
      RESULT_DOWNLOAD_FILE_CANT_OPEN,
      --  HTTPRequest couldn't write to the download file.
      RESULT_DOWNLOAD_FILE_WRITE_ERROR,
      --  Request reached its maximum redirect limit, see max_redirects.
      RESULT_REDIRECT_LIMIT_REACHED,
      --  Request failed due to a timeout. If you expect requests to take a long time, try increasing the
      --  value of timeout or setting it to 0.0 to remove the timeout completely.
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

   --  Creates request on the underlying HTTPClient. If there is no configuration errors, it tries to connect
   --  using HTTPClient.Connect_To_Host and passes parameters onto HTTPClient.Request.
   --  Returns OK if request is successfully created. (Does not imply that the server has responded),
   --  ERR_UNCONFIGURED if not in the tree, ERR_BUSY if still processing previous request, ERR_INVALID_PARAMETER
   --  if given string is not a valid URL format, or ERR_CANT_CONNECT if not using thread and the HTTPClient
   --  cannot connect to host.
   --  Note: When Method is HTTPClient.METHOD_GET, the payload sent via Request_Data might be ignored by the
   --  server or even cause the server to reject the request (check RFC 7231 section 4.3.1
   --  (https://datatracker.ietf.org/doc/html/rfc7231#section-4.3.1) for more details). As a workaround, you can
   --  send data as a query string in the URL (see String.Uri_Encode for an example).
   --  Note: It's recommended to use transport encryption (TLS) and to avoid sending sensitive information (such
   --  as login credentials) in HTTP GET URL parameters. Consider using HTTP POST requests or HTTP headers for
   --  such information instead.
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

   --  Creates request on the underlying HTTPClient using a raw array of bytes for the request body. If there is
   --  no configuration errors, it tries to connect using HTTPClient.Connect_To_Host and passes parameters onto
   --  HTTPClient.Request.
   --  Returns OK if request is successfully created. (Does not imply that the server has responded),
   --  ERR_UNCONFIGURED if not in the tree, ERR_BUSY if still processing previous request, ERR_INVALID_PARAMETER
   --  if given string is not a valid URL format, or ERR_CANT_CONNECT if not using thread and the HTTPClient
   --  cannot connect to host.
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

   --  Cancels the current request.
   procedure Cancel_Request (Self : Godot.HTTPRequest.HTTPRequest);

   --  Sets the TLSOptions to be used when connecting to an HTTPS server. See TLSOptions.Client.
   procedure Set_Tls_Options
     (Self           : Godot.HTTPRequest.HTTPRequest;
      Client_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Returns the current status of the underlying HTTPClient.
   function Get_Http_Client_Status (Self : Godot.HTTPRequest.HTTPRequest) return Godot.HTTPClient.Status;

   --  If true, multithreading is used to improve performance.
   procedure Set_Use_Threads (Self : Godot.HTTPRequest.HTTPRequest; Enable : Boolean);

   --  If true, multithreading is used to improve performance.
   function Is_Using_Threads (Self : Godot.HTTPRequest.HTTPRequest) return Boolean;

   --  If true, this header will be added to each request: Accept-Encoding: gzip, deflate telling servers that
   --  it's okay to compress response bodies.
   --  Any Response body declaring a Content-Encoding of either gzip or deflate will then be automatically
   --  decompressed, and the uncompressed bytes will be delivered via request_completed.
   --  If the user has specified their own Accept-Encoding header, then no header will be added regardless of
   --  accept_gzip.
   --  If false no header will be added, and no decompression will be performed on response bodies. The raw bytes
   --  of the response body will be returned via request_completed.
   procedure Set_Accept_Gzip (Self : Godot.HTTPRequest.HTTPRequest; Enable : Boolean);

   --  If true, this header will be added to each request: Accept-Encoding: gzip, deflate telling servers that
   --  it's okay to compress response bodies.
   --  Any Response body declaring a Content-Encoding of either gzip or deflate will then be automatically
   --  decompressed, and the uncompressed bytes will be delivered via request_completed.
   --  If the user has specified their own Accept-Encoding header, then no header will be added regardless of
   --  accept_gzip.
   --  If false no header will be added, and no decompression will be performed on response bodies. The raw bytes
   --  of the response body will be returned via request_completed.
   function Is_Accepting_Gzip (Self : Godot.HTTPRequest.HTTPRequest) return Boolean;

   --  Maximum allowed size for response bodies. If the response body is compressed, this will be used as the
   --  maximum allowed size for the decompressed body.
   procedure Set_Body_Size_Limit (Self : Godot.HTTPRequest.HTTPRequest; Bytes : Integer);

   --  Maximum allowed size for response bodies. If the response body is compressed, this will be used as the
   --  maximum allowed size for the decompressed body.
   function Get_Body_Size_Limit (Self : Godot.HTTPRequest.HTTPRequest) return Integer;

   --  Maximum number of allowed redirects.
   procedure Set_Max_Redirects (Self : Godot.HTTPRequest.HTTPRequest; Amount : Integer);

   --  Maximum number of allowed redirects.
   function Get_Max_Redirects (Self : Godot.HTTPRequest.HTTPRequest) return Integer;

   --  The file to download into. Will output any received file into it.
   procedure Set_Download_File (Self : Godot.HTTPRequest.HTTPRequest; Path : Godot.GString);

   --  The file to download into. Will output any received file into it.
   function Get_Download_File (Self : Godot.HTTPRequest.HTTPRequest) return Godot.GString;

   --  If true, the partially downloaded file set via download_file will not be deleted when the request fails or
   --  is canceled. This allows resuming an interrupted download later by sending a new request with an HTTP
   --  [code skip-lint]Range[/code] header and append_to_download_file set to true.
   --  If false (the default), incomplete download files are automatically deleted on failure or cancellation.
   procedure Set_Keep_Partial_Download (Self : Godot.HTTPRequest.HTTPRequest; Enabled : Boolean);

   --  If true, the partially downloaded file set via download_file will not be deleted when the request fails or
   --  is canceled. This allows resuming an interrupted download later by sending a new request with an HTTP
   --  [code skip-lint]Range[/code] header and append_to_download_file set to true.
   --  If false (the default), incomplete download files are automatically deleted on failure or cancellation.
   function Is_Keeping_Partial_Download (Self : Godot.HTTPRequest.HTTPRequest) return Boolean;

   --  If true and the server responds with HTTP status code 206 Partial Content, the response body will be
   --  appended to the existing download_file instead of overwriting it. If the server responds with 200 OK (e.g.
   --  if it does not support range requests), the file will be overwritten as usual.
   --  This is useful for resuming interrupted downloads when used together with an HTTP [code
   --  skip-lint]Range[/code] header in the request. See also keep_partial_download.
   procedure Set_Append_To_Download_File (Self : Godot.HTTPRequest.HTTPRequest; Enabled : Boolean);

   --  If true and the server responds with HTTP status code 206 Partial Content, the response body will be
   --  appended to the existing download_file instead of overwriting it. If the server responds with 200 OK (e.g.
   --  if it does not support range requests), the file will be overwritten as usual.
   --  This is useful for resuming interrupted downloads when used together with an HTTP [code
   --  skip-lint]Range[/code] header in the request. See also keep_partial_download.
   function Is_Appending_To_Download_File (Self : Godot.HTTPRequest.HTTPRequest) return Boolean;

   --  Returns the number of bytes this HTTPRequest downloaded.
   function Get_Downloaded_Bytes (Self : Godot.HTTPRequest.HTTPRequest) return Integer;

   --  Returns the response body length.
   --  Note: Some Web servers may not send a body length. In this case, the value returned will be -1. If using
   --  chunked transfer encoding, the body length will also be -1.
   function Get_Body_Size (Self : Godot.HTTPRequest.HTTPRequest) return Integer;

   --  The duration to wait before a request times out, in seconds (independent of Engine.time_scale). If timeout
   --  is set to 0.0, the request will never time out.
   --  For simple requests, such as communication with a REST API, it is recommended to set timeout to a value
   --  suitable for the server response time (commonly between 1.0 and 10.0). This will help prevent unwanted
   --  timeouts caused by variation in response times while still allowing the application to detect when a
   --  request has timed out. For larger requests such as file downloads, it is recommended to set timeout to
   --  0.0, disabling the timeout functionality. This will help prevent large transfers from failing due to
   --  exceeding the timeout value.
   procedure Set_Timeout (Self : Godot.HTTPRequest.HTTPRequest; Timeout : Long_Float);

   --  The duration to wait before a request times out, in seconds (independent of Engine.time_scale). If timeout
   --  is set to 0.0, the request will never time out.
   --  For simple requests, such as communication with a REST API, it is recommended to set timeout to a value
   --  suitable for the server response time (commonly between 1.0 and 10.0). This will help prevent unwanted
   --  timeouts caused by variation in response times while still allowing the application to detect when a
   --  request has timed out. For larger requests such as file downloads, it is recommended to set timeout to
   --  0.0, disabling the timeout functionality. This will help prevent large transfers from failing due to
   --  exceeding the timeout value.
   function Get_Timeout (Self : Godot.HTTPRequest.HTTPRequest) return Long_Float;

   --  The size of the buffer used and maximum bytes to read per iteration. See HTTPClient.read_chunk_size.
   --  Set this to a lower value (e.g. 4096 for 4 KiB) when downloading small files to decrease memory usage at
   --  the cost of download speeds.
   procedure Set_Download_Chunk_Size (Self : Godot.HTTPRequest.HTTPRequest; Chunk_Size : Integer);

   --  The size of the buffer used and maximum bytes to read per iteration. See HTTPClient.read_chunk_size.
   --  Set this to a lower value (e.g. 4096 for 4 KiB) when downloading small files to decrease memory usage at
   --  the cost of download speeds.
   function Get_Download_Chunk_Size (Self : Godot.HTTPRequest.HTTPRequest) return Integer;

   --  Sets the proxy server for HTTP requests.
   --  The proxy server is unset if Host is empty or Port is -1.
   procedure Set_Http_Proxy
     (Self : Godot.HTTPRequest.HTTPRequest;
      Host : Godot.GString;
      Port : Integer);

   --  Sets the proxy server for HTTPS requests.
   --  The proxy server is unset if Host is empty or Port is -1.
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
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "HTTPRequest", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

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
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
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
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.HTTPRequest;
