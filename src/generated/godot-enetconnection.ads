--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.ENetPacketPeer;
limited with Godot.TLSOptions;

package Godot.ENetConnection is

   type ENetConnection is new Godot.RefCounted.RefCounted with null record;

   type CompressionMode is
     (COMPRESS_NONE,
      COMPRESS_RANGE_CODER,
      COMPRESS_FASTLZ,
      COMPRESS_ZLIB,
      COMPRESS_ZSTD);
   for CompressionMode use
     (COMPRESS_NONE => 0,
      COMPRESS_RANGE_CODER => 1,
      COMPRESS_FASTLZ => 2,
      COMPRESS_ZLIB => 3,
      COMPRESS_ZSTD => 4);
   for CompressionMode'Size use 64;

   type EventType is
     (EVENT_ERROR,
      EVENT_NONE,
      EVENT_CONNECT,
      EVENT_DISCONNECT,
      EVENT_RECEIVE);
   for EventType use
     (EVENT_ERROR => -1,
      EVENT_NONE => 0,
      EVENT_CONNECT => 1,
      EVENT_DISCONNECT => 2,
      EVENT_RECEIVE => 3);
   for EventType'Size use 64;

   type HostStatistic is
     (HOST_TOTAL_SENT_DATA,
      HOST_TOTAL_SENT_PACKETS,
      HOST_TOTAL_RECEIVED_DATA,
      HOST_TOTAL_RECEIVED_PACKETS);
   for HostStatistic use
     (HOST_TOTAL_SENT_DATA => 0,
      HOST_TOTAL_SENT_PACKETS => 1,
      HOST_TOTAL_RECEIVED_DATA => 2,
      HOST_TOTAL_RECEIVED_PACKETS => 3);
   for HostStatistic'Size use 64;

   --  A new ENetConnection, like ENetConnection.new () in GDScript.
   function Create return ENetConnection'Class;

   function Create_Host_Bound
     (Self          : Godot.ENetConnection.ENetConnection;
      Bind_Address  : Godot.GString;
      Bind_Port     : Integer;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error;

   --  Create_Host_Bound, raising Godot_Error unless the result is OK.
   procedure Create_Host_Bound
     (Self          : Godot.ENetConnection.ENetConnection;
      Bind_Address  : Godot.GString;
      Bind_Port     : Integer;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0);

   function Create_Host
     (Self          : Godot.ENetConnection.ENetConnection;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error;

   --  Create_Host, raising Godot_Error unless the result is OK.
   procedure Create_Host
     (Self          : Godot.ENetConnection.ENetConnection;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0);

   procedure Destroy (Self : Godot.ENetConnection.ENetConnection);

   function Connect_To_Host
     (Self     : Godot.ENetConnection.ENetConnection;
      Address  : Godot.GString;
      Port     : Integer;
      Channels : Integer := 0;
      Data     : Integer := 0) return Godot.ENetPacketPeer.ENetPacketPeer'Class;

   function Service (Self : Godot.ENetConnection.ENetConnection; Timeout : Integer := 0) return Godot.GArray;

   procedure Flush (Self : Godot.ENetConnection.ENetConnection);

   procedure Bandwidth_Limit
     (Self          : Godot.ENetConnection.ENetConnection;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0);

   procedure Channel_Limit (Self : Godot.ENetConnection.ENetConnection; Limit : Integer);

   procedure Broadcast
     (Self    : Godot.ENetConnection.ENetConnection;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer);

   procedure Compress (Self : Godot.ENetConnection.ENetConnection; Mode : Godot.ENetConnection.CompressionMode);

   function Dtls_Server_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Dtls_Server_Setup, raising Godot_Error unless the result is OK.
   procedure Dtls_Server_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Server_Options : Godot.TLSOptions.TLSOptions'Class);

   function Dtls_Client_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   --  Dtls_Client_Setup, raising Godot_Error unless the result is OK.
   procedure Dtls_Client_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class);

   --  Dtls_Client_Setup with Client_Options at its default.
   function Dtls_Client_Setup
     (Self     : Godot.ENetConnection.ENetConnection;
      Hostname : Godot.GString) return Godot.Global_Scope.Error;

   --  Dtls_Client_Setup, raising Godot_Error unless the result is OK.
   procedure Dtls_Client_Setup (Self : Godot.ENetConnection.ENetConnection; Hostname : Godot.GString);

   procedure Refuse_New_Connections (Self : Godot.ENetConnection.ENetConnection; Refuse : Boolean);

   function Pop_Statistic
     (Self      : Godot.ENetConnection.ENetConnection;
      Statistic : Godot.ENetConnection.HostStatistic) return Long_Float;

   function Get_Max_Channels (Self : Godot.ENetConnection.ENetConnection) return Integer;

   function Get_Local_Port (Self : Godot.ENetConnection.ENetConnection) return Integer;

   --  Godot types: the result is Array[ENetPacketPeer].
   function Get_Peers (Self : Godot.ENetConnection.ENetConnection) return Godot.GArray;

   procedure Socket_Send
     (Self                : Godot.ENetConnection.ENetConnection;
      Destination_Address : Godot.GString;
      Destination_Port    : Integer;
      Packet              : Godot.PackedByteArray);

   --  Make Extended, an Ada type derived from ENetConnection, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ENetConnection.ENetConnection with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "ENetConnection", Runs_In_Editor, Notification);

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

end Godot.ENetConnection;
