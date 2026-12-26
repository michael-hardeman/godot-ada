--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PacketPeer;
with Godot.Signals;
with Interfaces;
limited with Godot.StreamPeer;
limited with Godot.TLSOptions;

package Godot.WebSocketPeer is

   type WebSocketPeer is new Godot.PacketPeer.PacketPeer with null record;

   type WriteMode is
     (WRITE_MODE_TEXT,
      WRITE_MODE_BINARY);
   for WriteMode use
     (WRITE_MODE_TEXT => 0,
      WRITE_MODE_BINARY => 1);
   for WriteMode'Size use 64;

   type State is
     (STATE_CONNECTING,
      STATE_OPEN,
      STATE_CLOSING,
      STATE_CLOSED);
   for State use
     (STATE_CONNECTING => 0,
      STATE_OPEN => 1,
      STATE_CLOSING => 2,
      STATE_CLOSED => 3);
   for State'Size use 64;

   --  A new WebSocketPeer, like WebSocketPeer.new () in GDScript.
   function Create return WebSocketPeer'Class;

   function Connect_To_Url
     (Self               : Godot.WebSocketPeer.WebSocketPeer;
      Url                : Godot.GString;
      Tls_Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Connect_To_Url, raising Godot_Error unless the result is OK.
   procedure Connect_To_Url
     (Self               : Godot.WebSocketPeer.WebSocketPeer;
      Url                : Godot.GString;
      Tls_Client_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Connect_To_Url with Tls_Client_Options at its default.
   function Connect_To_Url
     (Self : Godot.WebSocketPeer.WebSocketPeer;
      Url  : Godot.GString) return Godot.Global_Scope.Error;

   --  Connect_To_Url, raising Godot_Error unless the result is OK.
   procedure Connect_To_Url (Self : Godot.WebSocketPeer.WebSocketPeer; Url : Godot.GString);

   function Accept_Stream
     (Self   : Godot.WebSocketPeer.WebSocketPeer;
      Stream : Godot.StreamPeer.StreamPeer'Class) return Godot.Global_Scope.Error;

   --  Accept_Stream, raising Godot_Error unless the result is OK.
   procedure Accept_Stream (Self : Godot.WebSocketPeer.WebSocketPeer; Stream : Godot.StreamPeer.StreamPeer'Class);

   function Send
     (Self       : Godot.WebSocketPeer.WebSocketPeer;
      Message    : Godot.PackedByteArray;
      Write_Mode : Godot.WebSocketPeer.WriteMode := Godot.WebSocketPeer.WRITE_MODE_BINARY)
     return Godot.Global_Scope.Error;

   --  Send, raising Godot_Error unless the result is OK.
   procedure Send
     (Self       : Godot.WebSocketPeer.WebSocketPeer;
      Message    : Godot.PackedByteArray;
      Write_Mode : Godot.WebSocketPeer.WriteMode := Godot.WebSocketPeer.WRITE_MODE_BINARY);

   function Send_Text
     (Self    : Godot.WebSocketPeer.WebSocketPeer;
      Message : Godot.GString) return Godot.Global_Scope.Error;

   --  Send_Text, raising Godot_Error unless the result is OK.
   procedure Send_Text (Self : Godot.WebSocketPeer.WebSocketPeer; Message : Godot.GString);

   function Was_String_Packet (Self : Godot.WebSocketPeer.WebSocketPeer) return Boolean;

   procedure Poll (Self : Godot.WebSocketPeer.WebSocketPeer);

   procedure Close
     (Self   : Godot.WebSocketPeer.WebSocketPeer;
      Code   : Integer := 1000;
      Reason : Godot.GString := "");

   function Get_Connected_Host (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.GString;

   function Get_Connected_Port (Self : Godot.WebSocketPeer.WebSocketPeer) return Interfaces.Unsigned_16;

   function Get_Selected_Protocol (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.GString;

   function Get_Requested_Url (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.GString;

   procedure Set_No_Delay (Self : Godot.WebSocketPeer.WebSocketPeer; Enabled : Boolean);

   function Get_Current_Outbound_Buffered_Amount (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer;

   function Get_Ready_State (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.WebSocketPeer.State;

   function Get_Close_Code (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer;

   function Get_Close_Reason (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.GString;

   function Get_Supported_Protocols (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.PackedStringArray;

   procedure Set_Supported_Protocols (Self : Godot.WebSocketPeer.WebSocketPeer; Protocols : Godot.PackedStringArray);

   function Get_Handshake_Headers (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.PackedStringArray;

   procedure Set_Handshake_Headers (Self : Godot.WebSocketPeer.WebSocketPeer; Protocols : Godot.PackedStringArray);

   function Get_Inbound_Buffer_Size (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer;

   procedure Set_Inbound_Buffer_Size (Self : Godot.WebSocketPeer.WebSocketPeer; Buffer_Size : Integer);

   function Get_Outbound_Buffer_Size (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer;

   procedure Set_Outbound_Buffer_Size (Self : Godot.WebSocketPeer.WebSocketPeer; Buffer_Size : Integer);

   procedure Set_Max_Queued_Packets (Self : Godot.WebSocketPeer.WebSocketPeer; Buffer_Size : Integer);

   function Get_Max_Queued_Packets (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer;

   procedure Set_Heartbeat_Interval (Self : Godot.WebSocketPeer.WebSocketPeer; Interval : Long_Float);

   function Get_Heartbeat_Interval (Self : Godot.WebSocketPeer.WebSocketPeer) return Long_Float;

   --  Make Extended, an Ada type derived from WebSocketPeer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebSocketPeer.WebSocketPeer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "WebSocketPeer", Runs_In_Editor, Notification);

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

end Godot.WebSocketPeer;
