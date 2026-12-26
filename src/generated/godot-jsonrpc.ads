--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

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
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.JSONRPC.JSONRPC with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.JSONRPC;
