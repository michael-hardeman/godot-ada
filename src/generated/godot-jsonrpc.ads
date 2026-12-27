--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;

package Godot.JSONRPC is

   --  A helper to handle dictionaries which look like JSONRPC documents.
   --
   --  JSON-RPC (https://www.jsonrpc.org/) is a standard which wraps a method call in a JSON object. The object
   --  has a particular structure and identifies which method is called, the parameters to that function, and
   --  carries an ID to keep track of responses. This class implements that standard on top of Dictionary; you
   --  will have to convert between a Dictionary and JSON with other functions.
   type JSONRPC is new Godot.Object.Object with null record;

   type ErrorCode is
      --  The request could not be parsed as it was not valid by JSON standard (JSON.Parse failed).
     (PARSE_ERROR,
      --  An internal error occurred while processing the request. Not used by the built-in JSONRPC.
      INTERNAL_ERROR,
      --  A method call was requested but the given method parameters are not valid. Not used by the built-in
      --  JSONRPC.
      INVALID_PARAMS,
      --  A method call was requested but no function of that name existed in the JSONRPC subclass.
      METHOD_NOT_FOUND,
      --  A method call was requested but the request's format is not valid.
      INVALID_REQUEST);
   for ErrorCode use
     (PARSE_ERROR => -32700,
      INTERNAL_ERROR => -32603,
      INVALID_PARAMS => -32602,
      METHOD_NOT_FOUND => -32601,
      INVALID_REQUEST => -32600);
   for ErrorCode'Size use 64;

   --  A new JSONRPC, like JSONRPC.new () in GDScript.
   function Create return JSONRPC'Class;

   --  Registers a callback for the given method name.
   --  - Name: The name that clients can use to access the callback.
   --  - Callback: The callback which will handle the specified method.
   procedure Set_Method
     (Self     : Godot.JSONRPC.JSONRPC;
      Name     : Godot.GString;
      Callback : Godot.Callable);

   --  Given a Dictionary which takes the form of a JSON-RPC request: unpack the request and run it. Methods are
   --  resolved by looking at the field called "method" and looking for an equivalently named function in the
   --  JSONRPC object. If one is found that method is called.
   --  To add new supported methods extend the JSONRPC class and call Process_Action on your subclass.
   --  Action: The action to be run, as a Dictionary in the form of a JSON-RPC request or notification.
   function Process_Action
     (Self    : Godot.JSONRPC.JSONRPC;
      Action  : Godot.Variant;
      Recurse : Boolean := False) return Godot.Variant;

   function Process_String (Self : Godot.JSONRPC.JSONRPC; Action : Godot.GString) return Godot.GString;

   --  Returns a dictionary in the form of a JSON-RPC request. Requests are sent to a server with the expectation
   --  of a response. The ID field is used for the server to specify which exact request it is responding to.
   --  - Method: Name of the method being called.
   --  - Params: An array or dictionary of parameters being passed to the method.
   --  - Id: Uniquely identifies this request. The server is expected to send a response with the same ID.
   function Make_Request
     (Self   : Godot.JSONRPC.JSONRPC;
      Method : Godot.GString;
      Params : Godot.Variant;
      Id     : Godot.Variant) return Godot.Dictionary;

   --  When a server has received and processed a request, it is expected to send a response. If you did not want
   --  a response then you need to have sent a Notification instead.
   --  - Result_Value: The return value of the function which was called.
   --  - Id: The ID of the request this response is targeted to.
   function Make_Response
     (Self         : Godot.JSONRPC.JSONRPC;
      Result_Value : Godot.Variant;
      Id           : Godot.Variant) return Godot.Dictionary;

   --  Returns a dictionary in the form of a JSON-RPC notification. Notifications are one-shot messages which do
   --  not expect a response.
   --  - Method: Name of the method being called.
   --  - Params: An array or dictionary of parameters being passed to the method.
   function Make_Notification
     (Self   : Godot.JSONRPC.JSONRPC;
      Method : Godot.GString;
      Params : Godot.Variant) return Godot.Dictionary;

   --  Creates a response which indicates a previous reply has failed in some way.
   --  - Code: The error code corresponding to what kind of error this is. See the ErrorCode constants.
   --  - Message: A custom message about this error.
   --  - Id: The request this error is a response to.
   function Make_Response_Error
     (Self    : Godot.JSONRPC.JSONRPC;
      Code    : Integer;
      Message : Godot.GString;
      Id      : Godot.Variant := Godot.NIL) return Godot.Dictionary;

   --  Make Extended, an Ada type derived from JSONRPC, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.JSONRPC.JSONRPC with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "JSONRPC", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.JSONRPC;
