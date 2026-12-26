--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;

package Godot.JSONRPC is

   type JSONRPC is new Godot.Object.Object with null record;

   type ErrorCode is
     (PARSE_ERROR,
      INTERNAL_ERROR,
      INVALID_PARAMS,
      METHOD_NOT_FOUND,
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

   procedure Set_Method
     (Self     : Godot.JSONRPC.JSONRPC;
      Name     : Godot.GString;
      Callback : Godot.Callable);

   function Process_Action
     (Self    : Godot.JSONRPC.JSONRPC;
      Action  : Godot.Variant;
      Recurse : Boolean := False) return Godot.Variant;

   function Process_String (Self : Godot.JSONRPC.JSONRPC; Action : Godot.GString) return Godot.GString;

   function Make_Request
     (Self   : Godot.JSONRPC.JSONRPC;
      Method : Godot.GString;
      Params : Godot.Variant;
      Id     : Godot.Variant) return Godot.Dictionary;

   function Make_Response
     (Self         : Godot.JSONRPC.JSONRPC;
      Result_Value : Godot.Variant;
      Id           : Godot.Variant) return Godot.Dictionary;

   function Make_Notification
     (Self   : Godot.JSONRPC.JSONRPC;
      Method : Godot.GString;
      Params : Godot.Variant) return Godot.Dictionary;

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
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.JSONRPC;
